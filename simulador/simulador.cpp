#include "simulador.h"

#include <algorithm>
#include <cmath>
#include <limits>

Simulador::Simulador(QObject *parent)
    : QObject(parent), m_rng(QRandomGenerator::securelySeeded()), m_ahora(QDateTime::currentDateTime())
{
    // id, nombre, grupo, unidad, rango de medida, ruido (σ), periodo (ms), decimales
    m_sensores.append(Sensor(idTempExterior(), "Temperatura exterior", "Exterior", "°C", -15, 50, 0.1, 2000, 1));
    m_sensores.append(Sensor(idHumExterior(), "Humedad exterior", "Exterior", "% HR", 0, 100, 0.5, 2000, 0));
    m_sensores.append(Sensor(idRadiacion(), "Radiación solar", "Exterior", "W/m²", 0, 1200, 5, 2000, 0));
    for (int n = 0; n < NumNaves; ++n) {
        const QString grupo = QString("INV %1").arg(n + 1);
        m_sensores.append(Sensor(idTempInterior(n), "Temperatura interior", grupo, "°C", -10, 50, 0.1, 1000, 1));
        m_sensores.append(Sensor(idHumInterior(n), "Humedad interior", grupo, "% HR", 0, 100, 0.5, 1000, 0));
        for (int s = 0; s < NumSectores; ++s)
            m_sensores.append(Sensor(idHumSuelo(n, s), QString("Humedad suelo · sector %1").arg(QChar('A' + s)),
                                     grupo, "%", 0, 100, 0.3, 1000, 0));
    }
    Q_ASSERT(m_sensores.size() == ModeloInvernadero::NumVariables);
    for (int i = 0; i < m_sensores.size(); ++i) m_indice.insert(m_sensores[i].id, i);

    // Primera lectura ya en el constructor: la aplicación nunca arranca "sin datos".
    m_modelo.equilibrar(m_ahora);
    for (int i = 0; i < m_sensores.size(); ++i)
        m_sensores[i].medir(m_modelo.valor(i), m_rng, m_ahora);

    m_timer.setInterval(TickMs);
    connect(&m_timer, &QTimer::timeout, this, [this]() {
        // Se mide el tiempo real transcurrido: un retraso del bucle de eventos no frena la simulación.
        avanzar(std::min(m_reloj.restart() / 1000.0, 1.0));
    });
    setEnMarcha(true);
}

QStringList Simulador::idsNave(int nave)
{
    QStringList ids{idTempInterior(nave), idHumInterior(nave)};
    for (int s = 0; s < NumSectores; ++s) ids << idHumSuelo(nave, s);
    return ids;
}

void Simulador::setEnMarcha(bool enMarcha)
{
    if (m_enMarcha == enMarcha) return;
    m_enMarcha = enMarcha;
    if (enMarcha) {
        m_reloj.start();
        m_timer.start();
    } else {
        m_timer.stop();
    }
    emit enMarchaChanged();
}

void Simulador::avanzar(double segundos)
{
    if (!(segundos > 0)) return;
    bool publicado = false;
    bool calentandoAntes[NumNaves];
    for (int n = 0; n < NumNaves; ++n) calentandoAntes[n] = m_modelo.naves[n].calentando;

    // Pasos de como mucho un tick para que la física y las frecuencias de muestreo sean estables.
    double restante = segundos;
    while (restante > 1e-9) {
        const double paso = std::min(TickMs / 1000.0, restante);
        restante -= paso;
        const int ms = int(std::lround(paso * 1000));
        m_ahora = m_ahora.addMSecs(ms);
        m_modelo.avanzar(paso, m_ahora);
        for (int i = 0; i < m_sensores.size(); ++i) {
            Sensor &s = m_sensores[i];
            if (!s.avanzar(ms)) continue;
            publicado = true;
            if (s.medir(m_modelo.valor(i), m_rng, m_ahora))
                emit estadoSensorCambiado(s.id, Sensor::codigoEstado(s.estado()));
        }
    }

    if (publicado) emit lecturasActualizadas();
    for (int n = 0; n < NumNaves; ++n) {
        if (calentandoAntes[n] != m_modelo.naves[n].calentando) {
            emit estadoNavesChanged();
            break;
        }
    }
}

void Simulador::republicar(int i)
{
    Sensor &s = m_sensores[i];
    if (s.medir(m_modelo.valor(i), m_rng, m_ahora))
        emit estadoSensorCambiado(s.id, Sensor::codigoEstado(s.estado()));
    emit lecturasActualizadas();
}

// --- Lecturas ---

double Simulador::lectura(const QString &id) const
{
    const int i = indice(id);
    return i < 0 ? std::numeric_limits<double>::quiet_NaN() : m_sensores[i].valor();
}

bool Simulador::disponible(const QString &id) const
{
    const int i = indice(id);
    return i >= 0 && m_sensores[i].disponible();
}

QString Simulador::estadoSensor(const QString &id) const
{
    const int i = indice(id);
    return i < 0 ? QString() : Sensor::codigoEstado(m_sensores[i].estado());
}

QVariantMap Simulador::sensor(const QString &id) const
{
    const int i = indice(id);
    return i < 0 ? QVariantMap() : mapaSensor(i);
}

QVariantMap Simulador::mapaSensor(int i) const
{
    const Sensor &s = m_sensores[i];
    QVariantMap m;
    m["id"] = s.id;
    m["nombre"] = s.nombre;
    m["grupo"] = s.grupo;
    m["unidad"] = s.unidad;
    m["decimales"] = s.decimales;
    m["valor"] = s.valor();
    m["valorTexto"] = s.textoValor();
    m["estado"] = Sensor::codigoEstado(s.estado());
    m["estadoTexto"] = Sensor::textoEstado(s.estado());
    m["real"] = m_modelo.valor(i);
    m["ultimaValida"] = s.ultimaValida();
    m["horaUltimaValida"] = s.horaUltimaValida().toString("hh:mm");
    m["min"] = s.min();
    m["max"] = s.max();
    m["ruido"] = s.ruido();
    m["periodoMs"] = s.periodoMs();
    m["activo"] = s.activo();
    m["desconectado"] = s.desconectado();
    m["anomalia"] = s.anomalia();
    m["manual"] = s.manual();
    m["valorManual"] = s.valorManual();
    m["rampaActiva"] = m_modelo.rampaActiva(i);
    m["rampaObjetivo"] = m_modelo.rampaObjetivo(i);
    m["rampaRestante"] = m_modelo.rampaRestante(i);
    return m;
}

QVariantList Simulador::sensores() const
{
    QVariantList lista;
    for (int i = 0; i < m_sensores.size(); ++i) lista.append(mapaSensor(i));
    return lista;
}

QVariantList Simulador::naves() const
{
    QVariantList lista;
    for (int n = 0; n < NumNaves; ++n) {
        const ModeloInvernadero::Nave &nv = m_modelo.naves[n];
        QVariantList valvulas, riego;
        for (int s = 0; s < NumSectores; ++s) {
            valvulas.append(nv.valvula[s]);
            riego.append(m_modelo.regando(n, s));
        }
        lista.append(QVariantMap{
            {"nombre", QString("INV %1").arg(n + 1)},
            {"ventanas", nv.ventanas}, {"calefaccion", nv.calefaccion},
            {"calentando", nv.calentando}, {"mallas", nv.mallas},
            {"consigna", nv.consigna}, {"bombaAveriada", nv.bombaAveriada},
            {"valvulas", valvulas}, {"regando", riego}});
    }
    return lista;
}

// --- Configuración de sensores ---

void Simulador::setActivo(const QString &id, bool activo)
{
    const int i = indice(id);
    if (i < 0) return;
    m_sensores[i].setActivo(activo);
    republicar(i);
}

void Simulador::setDesconectado(const QString &id, bool desconectado)
{
    const int i = indice(id);
    if (i < 0) return;
    m_sensores[i].setDesconectado(desconectado);
    republicar(i);
}

void Simulador::setAnomalia(const QString &id, bool anomalia)
{
    const int i = indice(id);
    if (i < 0) return;
    m_sensores[i].setAnomalia(anomalia);
    republicar(i);
}

void Simulador::setModoManual(const QString &id, bool manual)
{
    const int i = indice(id);
    if (i < 0) return;
    // Al pasar a manual se parte del valor actual para no provocar un salto involuntario.
    if (manual && !m_sensores[i].manual()) m_sensores[i].setValorManual(m_modelo.valor(i));
    m_sensores[i].setManual(manual);
    republicar(i);
}

void Simulador::setValorManual(const QString &id, double valor)
{
    const int i = indice(id);
    if (i < 0 || !std::isfinite(valor)) return;
    m_sensores[i].setValorManual(valor);
    republicar(i);
}

bool Simulador::setRango(const QString &id, double min, double max)
{
    const int i = indice(id);
    if (i < 0 || !m_sensores[i].setRango(min, max)) return false;
    republicar(i);
    return true;
}

void Simulador::setPeriodo(const QString &id, int ms)
{
    const int i = indice(id);
    if (i < 0) return;
    m_sensores[i].setPeriodoMs(ms);
    republicar(i);
}

void Simulador::setRuido(const QString &id, double sigma)
{
    const int i = indice(id);
    if (i < 0) return;
    m_sensores[i].setRuido(sigma);
    republicar(i);
}

void Simulador::cambioBrusco(const QString &id, double delta)
{
    const int i = indice(id);
    if (i < 0) return;
    m_modelo.cambioBrusco(i, delta, m_ahora);
    republicar(i);
}

void Simulador::cambioProgresivo(const QString &id, double objetivo, double segundos)
{
    const int i = indice(id);
    if (i < 0) return;
    m_modelo.cambioProgresivo(i, objetivo, segundos);
    emit lecturasActualizadas();
}

void Simulador::cancelarCambio(const QString &id)
{
    const int i = indice(id);
    if (i < 0) return;
    m_modelo.cancelarRampa(i);
    emit lecturasActualizadas();
}

// --- Actuadores ---

void Simulador::setVentanas(int nave, int porcentaje)
{
    if (!naveValida(nave)) return;
    m_modelo.naves[nave].ventanas = std::clamp(porcentaje, 0, 100);
    emit estadoNavesChanged();
}

void Simulador::setCalefaccion(int nave, bool encendida)
{
    if (!naveValida(nave)) return;
    m_modelo.naves[nave].calefaccion = encendida;
    emit estadoNavesChanged();
}

void Simulador::setMallas(int nave, int porcentaje)
{
    if (!naveValida(nave)) return;
    m_modelo.naves[nave].mallas = std::clamp(porcentaje, 0, 100);
    emit estadoNavesChanged();
}

void Simulador::setConsigna(int nave, double grados)
{
    if (!naveValida(nave) || !std::isfinite(grados)) return;
    m_modelo.naves[nave].consigna = std::clamp(grados, 0.0, 40.0);
    emit estadoNavesChanged();
}

void Simulador::setValvula(int nave, int sector, bool abierta)
{
    if (!naveValida(nave) || sector < 0 || sector >= NumSectores) return;
    m_modelo.naves[nave].valvula[sector] = abierta;
    emit estadoNavesChanged();
}

// --- Fallos y escenarios ---

void Simulador::setBombaAveriada(int nave, bool averiada)
{
    if (!naveValida(nave) || m_modelo.naves[nave].bombaAveriada == averiada) return;
    m_modelo.naves[nave].bombaAveriada = averiada;
    emit estadoNavesChanged();
}

bool Simulador::bombaAveriada(int nave) const
{
    return naveValida(nave) && m_modelo.naves[nave].bombaAveriada;
}

bool Simulador::regando(int nave, int sector) const
{
    return naveValida(nave) && sector >= 0 && sector < NumSectores && m_modelo.regando(nave, sector);
}

void Simulador::setCorteAgua(bool corte)
{
    if (m_modelo.corteAgua == corte) return;
    m_modelo.corteAgua = corte;
    emit estadoNavesChanged();
}

void Simulador::provocarHelada()
{
    m_modelo.cambioProgresivo(ModeloInvernadero::TempExt, -4.0, 45.0);
    m_modelo.cambioProgresivo(ModeloInvernadero::Radiacion, 0.0, 45.0);
    emit lecturasActualizadas();
}

void Simulador::restablecerClima()
{
    m_modelo.restablecerExterior();
    m_modelo.avanzar(0, m_ahora);
    for (int i = ModeloInvernadero::TempExt; i <= ModeloInvernadero::Radiacion; ++i) republicar(i);
}
