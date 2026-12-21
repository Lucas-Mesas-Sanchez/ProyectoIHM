#include "sensor.h"

#include <algorithm>
#include <cmath>
#include <limits>
#include <random>

static const double NaN = std::numeric_limits<double>::quiet_NaN();

Sensor::Sensor(const QString &id_, const QString &nombre_, const QString &grupo_,
               const QString &unidad_, double min, double max,
               double ruido, int periodoMs, int decimales_)
    : id(id_), nombre(nombre_), grupo(grupo_), unidad(unidad_), decimales(decimales_),
      m_min(min), m_max(max), m_ruido(ruido),
      m_periodoMs(std::clamp(periodoMs, PeriodoMinMs, PeriodoMaxMs)),
      m_acumMs(m_periodoMs), m_valor(NaN), m_ultimaValida(NaN)
{
}

bool Sensor::avanzar(int ms)
{
    m_acumMs += ms;
    if (m_acumMs < m_periodoMs) return false;
    m_acumMs = 0;
    return true;
}

bool Sensor::medir(double valorReal, QRandomGenerator &rng, const QDateTime &ahora)
{
    const Estado anterior = m_estado;

    if (!m_activo) {
        m_estado = Estado::Desactivado;
        m_valor = NaN;
    } else if (m_desconectado) {
        m_estado = Estado::SinDatos;
        m_valor = NaN;
    } else {
        double v;
        if (m_anomalia) {
            // Sonda rota: devuelve valores imposibles por encima del rango de medida.
            v = m_max + (m_max - m_min) * (0.5 + 0.5 * rng.generateDouble());
        } else if (m_manual) {
            v = m_valorManual; // sin recortar: así se pueden forzar lecturas fuera de rango
        } else {
            std::normal_distribution<double> gauss(0.0, m_ruido);
            v = valorReal + (m_ruido > 0 ? gauss(rng) : 0.0);
            v = std::clamp(v, m_min, m_max); // un sensor real satura en los extremos de su rango
        }
        const double f = std::pow(10.0, decimales);
        m_valor = std::round(v * f) / f;

        if (m_valor < m_min || m_valor > m_max) {
            m_estado = Estado::Anomalo;
        } else {
            m_estado = Estado::Ok;
            m_ultimaValida = m_valor;
            m_horaUltimaValida = ahora;
        }
    }
    return m_estado != anterior;
}

bool Sensor::setRango(double min, double max)
{
    if (!std::isfinite(min) || !std::isfinite(max) || min >= max) return false;
    m_min = min;
    m_max = max;
    m_ruido = std::min(m_ruido, (m_max - m_min) / 2);
    publicarYa();
    return true;
}

void Sensor::setPeriodoMs(int ms)
{
    m_periodoMs = std::clamp(ms, PeriodoMinMs, PeriodoMaxMs);
    publicarYa();
}

void Sensor::setRuido(double sigma)
{
    if (!std::isfinite(sigma)) return;
    m_ruido = std::clamp(sigma, 0.0, (m_max - m_min) / 2);
    publicarYa();
}

QString Sensor::textoValor() const
{
    if (std::isnan(m_valor)) return textoEstado(m_estado);
    return QString::number(m_valor, 'f', decimales) + " " + unidad;
}

QString Sensor::codigoEstado(Estado e)
{
    switch (e) {
    case Estado::Ok: return "OK";
    case Estado::SinDatos: return "SIN_DATOS";
    case Estado::Anomalo: return "ANOMALO";
    case Estado::Desactivado: return "DESACTIVADO";
    }
    return {};
}

QString Sensor::textoEstado(Estado e)
{
    switch (e) {
    case Estado::Ok: return "Correcto";
    case Estado::SinDatos: return "Sin datos";
    case Estado::Anomalo: return "Lectura anómala";
    case Estado::Desactivado: return "Desactivado";
    }
    return {};
}
