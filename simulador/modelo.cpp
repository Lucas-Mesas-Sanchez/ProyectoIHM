#include "modelo.h"

#include <algorithm>
#include <cmath>

namespace {
constexpr double Pi = 3.14159265358979323846;
constexpr double TauTemp = 60.0;     // s, constante térmica interior (acelerada)
constexpr double TauHum = 90.0;      // s, humedad ambiente interior
constexpr double RiegoPorSeg = 0.1;  // % de humedad de suelo que sube por segundo regando

struct Limites { double min, max; };
Limites limites(int var)
{
    if (var == ModeloInvernadero::TempExt) return {-30, 60};
    if (var == ModeloInvernadero::Radiacion) return {0, 1300};
    if (var >= ModeloInvernadero::PrimeraNave
        && (var - ModeloInvernadero::PrimeraNave) % ModeloInvernadero::PorNave == 0)
        return {-30, 60}; // temperatura interior
    return {0, 100};      // humedades (%)
}
double recortar(int var, double v)
{
    const Limites l = limites(var);
    return std::clamp(v, l.min, l.max);
}
double horaDecimal(const QDateTime &t)
{
    const QTime h = t.time();
    return h.hour() + h.minute() / 60.0 + h.second() / 3600.0;
}
} // namespace

ModeloInvernadero::ModeloInvernadero()
{
    // Estado inicial coherente con los datos que ya mostraba el panel.
    naves[0].ventanas = 20; naves[0].calefaccion = true;  naves[0].consigna = 18;
    naves[1].ventanas = 35; naves[1].calefaccion = false; naves[1].consigna = 14;
    naves[1].valvula[1] = true;
    naves[2].ventanas = 10; naves[2].calefaccion = true;  naves[2].consigna = 19;

    const double suelo[NumNaves][NumSectores] = {{50, 46, 55}, {40, 44, 52}, {60, 58, 63}};
    for (int n = 0; n < NumNaves; ++n)
        for (int s = 0; s < NumSectores; ++s)
            m_real[humSuelo(n, s)] = suelo[n][s];
}

double ModeloInvernadero::curvaTempExt(const QDateTime &t) const
{
    // Mínimo hacia las 3:00 (6 °C) y máximo hacia las 15:00 (18 °C).
    return 12.0 + 6.0 * std::sin(2 * Pi * (horaDecimal(t) - 9.0) / 24.0);
}

double ModeloInvernadero::curvaRadiacion(const QDateTime &t) const
{
    const double h = horaDecimal(t);
    if (h <= 7.0 || h >= 19.0) return 0.0;
    return 850.0 * std::sin(Pi * (h - 7.0) / 12.0);
}

double ModeloInvernadero::humExtDesdeTemp(double tempExt) const
{
    return std::clamp(80.0 - 2.0 * (tempExt - 10.0), 30.0, 98.0);
}

double ModeloInvernadero::tempEquilibrio(int n) const
{
    const Nave &nv = naves[n];
    const double sol = 0.008 * m_real[Radiacion] * (1.0 - 0.7 * nv.mallas / 100.0);
    const double ganancia = 2.0 + (nv.calentando ? 10.0 : 0.0) + sol; // efecto invernadero
    return m_real[TempExt] + ganancia * (1.0 - 0.6 * nv.ventanas / 100.0);
}

double ModeloInvernadero::humEquilibrio(int n) const
{
    const double tin = m_real[tempInt(n)];
    const double hr = m_real[HumExt] + 10.0 - 1.5 * (tin - m_real[TempExt])
                      - 15.0 * naves[n].ventanas / 100.0;
    return std::clamp(hr, 20.0, 100.0);
}

bool ModeloInvernadero::regando(int nave, int sector) const
{
    const Nave &nv = naves[nave];
    return nv.valvula[sector] && !nv.bombaAveriada && !corteAgua;
}

bool ModeloInvernadero::avanzarRampa(int var, double dt, const QDateTime &)
{
    Rampa &r = m_rampa[var];
    if (!r.activa) return false;
    if (dt <= 0) return true;
    const double actual = m_real[var];
    m_real[var] = (r.restante <= dt) ? r.objetivo
                                     : actual + (r.objetivo - actual) * dt / r.restante;
    r.restante -= dt;
    if (r.restante <= 0) r.activa = false;
    return true;
}

void ModeloInvernadero::calcularExterior(const QDateTime &ahora, double dt)
{
    for (int var = TempExt; var <= Radiacion; ++var) {
        const double base = (var == TempExt) ? curvaTempExt(ahora)
                          : (var == HumExt)  ? humExtDesdeTemp(m_real[TempExt])
                                             : curvaRadiacion(ahora);
        m_real[var] = base + m_offset[var];
        // La rampa mueve el valor; el desplazamiento se recalcula para mantenerlo.
        if (avanzarRampa(var, dt, ahora)) m_offset[var] = m_real[var] - base;
        m_real[var] = recortar(var, m_real[var]);
    }
}

void ModeloInvernadero::equilibrar(const QDateTime &ahora)
{
    calcularExterior(ahora);
    for (int n = 0; n < NumNaves; ++n) {
        Nave &nv = naves[n];
        nv.calentando = false;
        const double sinCalor = tempEquilibrio(n);
        nv.calentando = nv.calefaccion && sinCalor < nv.consigna;
        // Con el calefactor encendido el termostato la mantiene en torno a la consigna.
        m_real[tempInt(n)] = nv.calentando ? std::min(tempEquilibrio(n), nv.consigna) : sinCalor;
        m_real[humInt(n)] = humEquilibrio(n);
    }
}

void ModeloInvernadero::avanzar(double dt, const QDateTime &ahora)
{
    calcularExterior(ahora, dt);
    const double rad = m_real[Radiacion];

    for (int n = 0; n < NumNaves; ++n) {
        Nave &nv = naves[n];
        double &tin = m_real[tempInt(n)];

        // Termostato del calefactor con histéresis de ±0,5 °C sobre la consigna.
        if (!nv.calefaccion) nv.calentando = false;
        else if (tin < nv.consigna - 0.5) nv.calentando = true;
        else if (tin > nv.consigna + 0.5) nv.calentando = false;

        if (!avanzarRampa(tempInt(n), dt, ahora))
            tin += (tempEquilibrio(n) - tin) * std::min(1.0, dt / TauTemp);
        tin = recortar(tempInt(n), tin);

        double &hr = m_real[humInt(n)];
        if (!avanzarRampa(humInt(n), dt, ahora))
            hr += (humEquilibrio(n) - hr) * std::min(1.0, dt / TauHum);
        hr = recortar(humInt(n), hr);

        for (int s = 0; s < NumSectores; ++s) {
            double &suelo = m_real[humSuelo(n, s)];
            if (!avanzarRampa(humSuelo(n, s), dt, ahora)) {
                if (regando(n, s)) suelo += RiegoPorSeg * dt;
                else suelo -= (0.01 + 0.00003 * rad + 0.0005 * std::max(0.0, tin - 15.0)) * dt;
            }
            suelo = recortar(humSuelo(n, s), suelo);
        }
    }
}

void ModeloInvernadero::cambioBrusco(int var, double delta, const QDateTime &ahora)
{
    if (var < 0 || var >= NumVariables || !std::isfinite(delta)) return;
    m_rampa[var].activa = false;
    if (esExterior(var)) {
        m_offset[var] += delta;
        calcularExterior(ahora);
    } else {
        m_real[var] = recortar(var, m_real[var] + delta);
    }
}

void ModeloInvernadero::cambioProgresivo(int var, double objetivo, double segundos)
{
    if (var < 0 || var >= NumVariables || !std::isfinite(objetivo) || !std::isfinite(segundos)) return;
    Rampa &r = m_rampa[var];
    r.activa = true;
    r.objetivo = recortar(var, objetivo);
    r.restante = std::max(segundos, 0.1);
}

void ModeloInvernadero::restablecerExterior()
{
    for (int var = TempExt; var <= Radiacion; ++var) {
        m_offset[var] = 0;
        m_rampa[var].activa = false;
    }
}
