#include "officecontroller.h"
#include <QVariantMap>
#include <QLocale>
#include <QSet>
#include <algorithm>

OfficeController::OfficeController(Simulador *simulador, QObject *parent)
    : QObject(parent), m_sim(simulador)
{
    m_toastTimer.setSingleShot(true);
    m_toastTimer.setInterval(2500);
    connect(&m_toastTimer, &QTimer::timeout, this, [this]() {
        m_toastMsg.clear();
        emit toastMsgChanged();
    });

    // Datos de DashboardView
    m_naves = {
        QVariantMap{
            {"nombre", "Invernadero 1"}, {"cultivo", "Tomate"}, {"estado", "● Correcto"}, {"aviso", false},
            {"temp", "18,4°C"}, {"hum", "68%"}, {"vent", "Cerradas · Auto"}, {"calef", "Apagada · Auto"},
            {"manual", false}, {"mallas", "Recogidas · Auto"},
            {"sec", QVariantList{
                        QVariantMap{{"s", "A"}, {"v", "34%"}, {"al", false}},
                        QVariantMap{{"s", "B"}, {"v", "31%"}, {"al", false}},
                        QVariantMap{{"s", "C"}, {"v", "33%"}, {"al", false}}
                    }}
        },
        QVariantMap{
            {"nombre", "Invernadero 2"}, {"cultivo", "Pimiento"}, {"estado", "▲ Aviso: fuera de rango"}, {"aviso", true},
            {"temp", "17,9°C"}, {"hum", "74%"}, {"vent", "Cerradas · Auto"}, {"calef", "Encendida"},
            {"manual", true}, {"mallas", "Recogidas · Auto"},
            {"sec", QVariantList{
                        QVariantMap{{"s", "A"}, {"v", "22%"}, {"al", true}},
                        QVariantMap{{"s", "B"}, {"v", "30%"}, {"al", false}},
                        QVariantMap{{"s", "C"}, {"v", "32%"}, {"al", false}}
                    }}
        },
        QVariantMap{
            {"nombre", "Invernadero 3"}, {"cultivo", "Tomate"}, {"estado", "● Correcto"}, {"aviso", false},
            {"temp", "19,1°C"}, {"hum", "65%"}, {"vent", "Abiertas 20% · Auto"}, {"calef", "Apagada · Auto"},
            {"manual", false}, {"mallas", "Extendidas · Auto"},
            {"sec", QVariantList{
                        QVariantMap{{"s", "A"}, {"v", "41%"}, {"al", false}},
                        QVariantMap{{"s", "B"}, {"v", "33%"}, {"al", false}},
                        QVariantMap{{"s", "C"}, {"v", "Sin datos"}, {"al", true}}
                    }}
        }
    };

    m_temp24h = {
        QVariantMap{{"h", "16h"},   {"t1", 18}, {"t2", 17}, {"t3", 19}},
        QVariantMap{{"h", "20h"},   {"t1", 16}, {"t2", 15}, {"t3", 17}},
        QVariantMap{{"h", "00h"},   {"t1", 14}, {"t2", 13}, {"t3", 15}},
        QVariantMap{{"h", "04h"},   {"t1", 13}, {"t2", 12}, {"t3", 14}},
        QVariantMap{{"h", "08h"},   {"t1", 15}, {"t2", 14}, {"t3", 16}},
        QVariantMap{{"h", "12h"},   {"t1", 21}, {"t2", 20}, {"t3", 22}},
        QVariantMap{{"h", "Ahora"}, {"t1", 18}, {"t2", 18}, {"t3", 19}}
    };

    m_recsResumen = {
        QVariantMap{{"txt", "Reducir riego 25 → 18 min"}, {"lugar", "Inv. 3 · sector A"}, {"est", "Pendiente"},           {"bg", "#FEF3C7"}, {"fg", "#92400E"}},
        QVariantMap{{"txt", "Subir T. mínima a 8°C"},     {"lugar", "Inv. 2"},            {"est", "Aplicada · Carmen"},   {"bg", "#DCFCE7"}, {"fg", "#166534"}},
        QVariantMap{{"txt", "Extender mallas 12:00"},     {"lugar", "Inv. 1"},            {"est", "Descartada · Vicent"}, {"bg", "#F3F4F6"}, {"fg", "#4B5563"}}
    };

    // Temperatura, humedad, sectores, estado e incidencias se sobrescriben con el simulador.
    connect(m_sim, &Simulador::lecturasActualizadas, this, &OfficeController::actualizarDesdeSimulador);
    connect(m_sim, &Simulador::estadoNavesChanged, this, &OfficeController::actualizarDesdeSimulador);
    actualizarDesdeSimulador();

    // Datos de HistoryView
    m_histPuntos = {
        QVariantMap{{"d", "01/11"},  {"esHueco", false}, {"t", 18}, {"h", 66}, {"s", 34}},
        QVariantMap{{"d", "03/11"},  {"esHueco", false}, {"t", 21}, {"h", 63}, {"s", 35}},
        QVariantMap{{"d", "05/11"},  {"esHueco", false}, {"t", 10}, {"h", 79}, {"s", 36}},
        QVariantMap{{"d", "05/11*"}, {"esHueco", true},  {"t", 0},  {"h", 0},  {"s", 0}},
        QVariantMap{{"d", "06/11*"}, {"esHueco", true},  {"t", 0},  {"h", 0},  {"s", 0}},
        QVariantMap{{"d", "06/11"},  {"esHueco", false}, {"t", 17}, {"h", 71}, {"s", 35}},
        QVariantMap{{"d", "10/11"},  {"esHueco", false}, {"t", 24}, {"h", 61}, {"s", 33}},
        QVariantMap{{"d", "13/11"},  {"esHueco", false}, {"t", 20}, {"h", 65}, {"s", 34}},
        QVariantMap{{"d", "15/11"},  {"esHueco", false}, {"t", 19}, {"h", 67}, {"s", 33}}
    };

    m_histFilas = {
        QVariantMap{{"fecha", "06/11 10:00"}, {"nave", "3"}, {"sec", "C"}, {"ti", "17,2"}, {"hi", "71"}, {"hs", "35"}, {"cal", "Válido"},            {"hueco", false}},
        QVariantMap{{"fecha", "06/11 09:00"}, {"nave", "3"}, {"sec", "C"}, {"ti", ""},     {"hi", ""},   {"hs", ""},   {"cal", "Hueco · sin datos"}, {"hueco", true}},
        QVariantMap{{"fecha", "06/11 08:00"}, {"nave", "3"}, {"sec", "C"}, {"ti", ""},     {"hi", ""},   {"hs", ""},   {"cal", "Hueco · sin datos"}, {"hueco", true}},
        QVariantMap{{"fecha", "05/11 02:00"}, {"nave", "3"}, {"sec", "C"}, {"ti", "9,8"},  {"hi", "79"}, {"hs", "36"}, {"cal", "Válido"},            {"hueco", false}},
        QVariantMap{{"fecha", "05/11 01:00"}, {"nave", "3"}, {"sec", "C"}, {"ti", "10,4"}, {"hi", "78"}, {"hs", "36"}, {"cal", "Válido"},            {"hueco", false}}
    };

    // Datos de ComparatorView
    m_compFechas = { "18/10", "23/10", "28/10", "02/11", "08/11", "15/11" };
    m_compTempRad = {
        QVariantMap{{"t", 18}, {"r", 14}},
        QVariantMap{{"t", 21}, {"r", 19}},
        QVariantMap{{"t", 17}, {"r", 12}},
        QVariantMap{{"t", 16}, {"r", 11}},
        QVariantMap{{"t", 20}, {"r", 17}},
        QVariantMap{{"t", 19}, {"r", 15}}
    };

    m_compItemsNaves = {
        QVariantMap{{"nombre", "Inv. 1"}, {"col", "#2563EB"}, {"hum", QVariantList{34,35,33,36,35,34}}, {"riego", QVariantList{20,21,20,22,20,20}}, {"riegoTot", "560 min"}, {"humMed", "34%"}, {"rango", "92%"}, {"cos", "4,2 kg/m²"}, {"al", "1"}},
        QVariantMap{{"nombre", "Inv. 2"}, {"col", "#16A34A"}, {"hum", QVariantList{24,23,22,24,22,23}}, {"riego", QVariantList{16,15,17,15,16,16}}, {"riegoTot", "438 min"}, {"humMed", "23%"}, {"rango", "54%"}, {"cos", "3,4 kg/m²"}, {"al", "2"}},
        QVariantMap{{"nombre", "Inv. 3"}, {"col", "#D97706"}, {"hum", QVariantList{38,40,41,42,41,40}}, {"riego", QVariantList{25,26,25,27,25,25}}, {"riegoTot", "712 min"}, {"humMed", "40%"}, {"rango", "44%"}, {"cos", "3,6 kg/m²"}, {"al", "3"}}
    };

    m_compItemsSectores = {
        QVariantMap{{"nombre", "Sector A"}, {"col", "#2563EB"}, {"hum", QVariantList{38,41,43,44,46,40}}, {"riego", QVariantList{26,28,25,30,26,27}}, {"riegoTot", "742 min"}, {"humMed", "40%"}, {"rango", "38%"}, {"cos", "3,1 kg/m²"}, {"al", "2"}},
        QVariantMap{{"nombre", "Sector B"}, {"col", "#16A34A"}, {"hum", QVariantList{30,31,32,31,33,30}}, {"riego", QVariantList{18,18,17,18,17,18}}, {"riegoTot", "496 min"}, {"humMed", "31%"}, {"rango", "86%"}, {"cos", "4,0 kg/m²"}, {"al", "0"}},
        QVariantMap{{"nombre", "Sector C"}, {"col", "#D97706"}, {"hum", QVariantList{33,34,32,35,34,32}}, {"riego", QVariantList{21,20,22,20,22,20}}, {"riegoTot", "540 min"}, {"humMed", "33%"}, {"rango", "78%"}, {"cos", "3,7 kg/m²"}, {"al", "1"}}
    };

    // Datos de AlarmsView
    m_alarmIncidencias = {
        QVariantMap{{"ini", "15/11 16:31"}, {"tipo", "Bomba averiada"},      {"sev", "■ Crítica"}, {"crit", true},  {"lug", "1 · bomba 2"}, {"n", 0}, {"s", 0}, {"rec", "—"},            {"res", "Activa"},   {"tiempos", "Sin reconocer"},                           {"causa", "Fallo eléctrico en bomba secundaria."},            {"acc", "• 16:31 Alarma enviada al panel\n• Pendiente de intervención"}},
        QVariantMap{{"ini", "15/11 15:58"}, {"tipo", "Sensor sin datos"},    {"sev", "▲ Aviso"},   {"crit", false}, {"lug", "3 · C"},       {"n", 2}, {"s", 2}, {"rec", "Pablo 16:01"},  {"res", "En curso"}, {"tiempos", "Reconocimiento en 3 min"},                 {"causa", "Pérdida de señal en sonda S-H3C."},                {"acc", "• 16:01 Reconocida por Pablo\n• Revisión de cableado"}},
        QVariantMap{{"ini", "12/11 05:02"}, {"tipo", "Helada"},              {"sev", "■ Crítica"}, {"crit", true},  {"lug", "2"},           {"n", 1}, {"s", 0}, {"rec", "Carmen 05:06"}, {"res", "05:48"},    {"tiempos", "Reconocimiento 4 min · solución 46 min"},  {"causa", "Temperatura bajo límite con exterior a −1°C."},    {"acc", "• 05:07 Cerrar ventana cenital (OK 05:08)\n• 05:08 Calefacción encendida"}},
        QVariantMap{{"ini", "10/11 13:20"}, {"tipo", "Desviación actuador"}, {"sev", "▲ Aviso"},   {"crit", false}, {"lug", "3 · ventana"}, {"n", 2}, {"s", 0}, {"rec", "Vicent 13:31"}, {"res", "13:55"},    {"tiempos", "Reconocimiento 11 min · solución 35 min"}, {"causa", "Retraso en respuesta del motor de ventana."},      {"acc", "• 13:32 Rearme manual\n• 13:55 Posición confirmada"}},
        QVariantMap{{"ini", "08/11 03:10"}, {"tipo", "Bomba averiada"},      {"sev", "■ Crítica"}, {"crit", true},  {"lug", "3 · A"},       {"n", 2}, {"s", 0}, {"rec", "Carmen 03:17"}, {"res", "03:52"},    {"tiempos", "Reconocimiento 7 min · solución 42 min"},  {"causa", "Motor bloqueado; riego manual al día siguiente."}, {"acc", "• 03:18 Corte válvula sector A\n• 03:52 Desbloqueo OK"}},
        QVariantMap{{"ini", "04/11 11:15"}, {"tipo", "Corte de agua"},       {"sev", "■ Crítica"}, {"crit", true},  {"lug", "1, 2, 3"},     {"n", 0}, {"s", 0}, {"rec", "Manuel 11:19"}, {"res", "12:40"},    {"tiempos", "Reconocimiento 4 min · solución 85 min"},  {"causa", "Caída de presión en acometida general."},          {"acc", "• 11:20 Pausa de riegos\n• 12:40 Presión restablecida"}}
    };

    m_alarmCurvaTemp = {
        QVariantMap{{"h", "04:40"}, {"v", 4.5}},
        QVariantMap{{"h", "04:55"}, {"v", 3.2}},
        QVariantMap{{"h", "05:02"}, {"v", 2.0}},
        QVariantMap{{"h", "05:10"}, {"v", 1.4}},
        QVariantMap{{"h", "05:25"}, {"v", 2.4}},
        QVariantMap{{"h", "05:45"}, {"v", 3.6}},
        QVariantMap{{"h", "06:00"}, {"v", 4.8}}
    };

    // Datos de RecommendationsView
    m_recEnviadas = {
        QVariantMap{{"tit", "Reducir riego 25 → 18 min"}, {"lug", "Inv. 3 · Sector A · 15/11 16:40"}, {"est", "Pendiente"},  {"por", "Aún sin revisar"},          {"mot", ""}},
        QVariantMap{{"tit", "Subir T. mínima a 8°C"},     {"lug", "Inv. 2 · 14/11 09:15"},            {"est", "Aplicada"},   {"por", "Carmen · 14/11 10:02"},   {"mot", ""}},
        QVariantMap{{"tit", "Extender mallas 12:00"},     {"lug", "Inv. 1 · 13/11 11:30"},            {"est", "Descartada"}, {"por", "Vicent · 13/11 11:45"},   {"mot", "Motivo: día nublado"}}
    };
}

void OfficeController::setVista(int v)
{
    if (m_vista == v) return;
    m_vista = v;
    emit vistaChanged();
}

void OfficeController::setLoginErrorVisible(bool v)
{
    if (m_loginErrorVisible == v) return;
    m_loginErrorVisible = v;
    emit loginErrorVisibleChanged();
}

void OfficeController::mostrarToast(const QString &msg)
{
    m_toastMsg = msg;
    emit toastMsgChanged();
    m_toastTimer.start();
}

void OfficeController::intentarLogin(const QString &user, const QString &pass)
{
    if (user.trimmed().isEmpty() || pass.isEmpty() || pass == "error") {
        setLoginErrorVisible(true);
        return;
    }

    setLoginErrorVisible(false);
    m_usuario = (user == "mruiz") ? "Marta Ruiz" : user;
    emit usuarioChanged();
    setVista(1);
}

void OfficeController::cerrarSesion()
{
    m_usuario.clear();
    emit usuarioChanged();
    setLoginErrorVisible(false);
    setVista(0);
}

// --- HistoryView ---
void OfficeController::setHistNaveSel(int v) { if (m_histNaveSel == v) return; m_histNaveSel = v; emit histChanged(); }
void OfficeController::setHistSectorSel(int v) { if (m_histSectorSel == v) return; m_histSectorSel = v; emit histChanged(); }
void OfficeController::setHistSoloTabla(bool v) { if (m_histSoloTabla == v) return; m_histSoloTabla = v; emit histChanged(); }
void OfficeController::setHistZoom(double v) { double clamped = std::clamp(v, 1.0, 2.0); if (qFuzzyCompare(m_histZoom, clamped)) return; m_histZoom = clamped; emit histChanged(); }
void OfficeController::setHistHoverIdx(int v) { if (m_histHoverIdx == v) return; m_histHoverIdx = v; emit histChanged(); }
void OfficeController::setHistVTemp(bool v) { if (m_histVTemp == v) return; m_histVTemp = v; emit histChanged(); }
void OfficeController::setHistVHum(bool v) { if (m_histVHum == v) return; m_histVHum = v; emit histChanged(); }
void OfficeController::setHistVSuelo(bool v) { if (m_histVSuelo == v) return; m_histVSuelo = v; emit histChanged(); }

void OfficeController::toggleHistVar(int idx)
{
    if (idx == 0) setHistVTemp(!m_histVTemp);
    else if (idx == 1) setHistVHum(!m_histVHum);
    else if (idx == 2) setHistVSuelo(!m_histVSuelo);
}

void OfficeController::ajustarZoomHist(double delta)
{
    setHistZoom(m_histZoom + delta);
}

// --- ComparatorView ---
void OfficeController::setCompModoNaves(bool v) { if (m_compModoNaves == v) return; m_compModoNaves = v; emit compChanged(); }
void OfficeController::setCompNaveSel(int v) { if (m_compNaveSel == v) return; m_compNaveSel = v; emit compChanged(); }
void OfficeController::setCompA0(bool v) { if (m_compA0 == v) return; m_compA0 = v; emit compChanged(); }
void OfficeController::setCompA1(bool v) { if (m_compA1 == v) return; m_compA1 = v; emit compChanged(); }
void OfficeController::setCompA2(bool v) { if (m_compA2 == v) return; m_compA2 = v; emit compChanged(); }
void OfficeController::setCompVerTempRad(bool v) { if (m_compVerTempRad == v) return; m_compVerTempRad = v; emit compChanged(); }

void OfficeController::toggleCompChip(int idx)
{
    if (idx == 0) setCompA0(!m_compA0);
    else if (idx == 1) setCompA1(!m_compA1);
    else if (idx == 2) setCompA2(!m_compA2);
}

// --- AlarmsView ---
void OfficeController::setAlarmFiltroSev(const QString &v)
{
    if (m_alarmFiltroSev == v) return;
    m_alarmFiltroSev = v;
    emit alarmChanged();
}

void OfficeController::setAlarmSelIndex(int v)
{
    if (v < 0 || v >= m_alarmIncidencias.size()) return;
    if (m_alarmSelIndex == v) return;
    m_alarmSelIndex = v;
    emit alarmChanged();
}

QVariantMap OfficeController::alarmActual() const
{
    if (m_alarmSelIndex < 0 || m_alarmSelIndex >= m_alarmIncidencias.size())
        return {};
    return m_alarmIncidencias[m_alarmSelIndex].toMap();
}

// --- RecommendationsView ---
void OfficeController::setRecNaveIdx(int v) { if (m_recNaveIdx == v) return; m_recNaveIdx = v; emit recChanged(); }
void OfficeController::setRecSectorIdx(int v) { if (m_recSectorIdx == v) return; m_recSectorIdx = v; emit recChanged(); }
void OfficeController::setRecValorPropuesto(int v) { if (m_recValorPropuesto == v) return; m_recValorPropuesto = v; emit recChanged(); }
void OfficeController::setRecOrigenNota(const QString &v) { if (m_recOrigenNota == v) return; m_recOrigenNota = v; emit recChanged(); }
void OfficeController::setRecFiltroEstado(const QString &v) { if (m_recFiltroEstado == v) return; m_recFiltroEstado = v; emit recChanged(); }
void OfficeController::setRecSimularFallo(bool v) { if (m_recSimularFallo == v) return; m_recSimularFallo = v; emit recChanged(); }
void OfficeController::setRecEstadoEnvio(const QString &v) { if (m_recEstadoEnvio == v) return; m_recEstadoEnvio = v; emit recChanged(); }

void OfficeController::enviarRecomendacion(bool esReintento)
{
    if (!esReintento && m_recSimularFallo) {
        setRecEstadoEnvio("error");
        return;
    }

    QVariantMap nueva;
    nueva["tit"] = QString("Ajustar riego 25 → %1 min").arg(m_recValorPropuesto);
    nueva["lug"] = QString("Inv. %1 · Sector %2 · Ahora")
                       .arg(m_recNaveIdx + 1)
                       .arg(QStringList{"A", "B", "C"}.value(m_recSectorIdx, "A"));
    nueva["est"] = "Pendiente";
    nueva["por"] = "Aún sin revisar";
    nueva["mot"] = "";

    m_recEnviadas.prepend(nueva);
    emit recEnviadasChanged();

    setRecEstadoEnvio("ok");
    mostrarToast("Recomendación enviada al panel");
}

void OfficeController::cancelarRecomendacion()
{
    setRecEstadoEnvio("");
    mostrarToast("Edición cancelada");
}
// --- Simulador: estado actual de las naves e incidencias activas ---

QString OfficeController::textoLectura(const QString &id, int decimales, const QString &unidad) const
{
    if (m_sim->disponible(id))
        return QLocale(QLocale::Spanish, QLocale::Spain).toString(m_sim->lectura(id), 'f', decimales) + unidad;
    return m_sim->estadoSensor(id) == "ANOMALO" ? "Anómala" : "Sin datos";
}

void OfficeController::actualizarDesdeSimulador()
{
    static const double UmbralHelada = 3.0; // °C, el mismo umbral que la alarma del panel
    const QDateTime ahora = m_sim->ahora();
    QVariantList naves, criticas, avisos;
    QSet<QString> vistas;

    // Registra la incidencia (con la hora en que apareció por primera vez).
    auto incidencia = [&](const QString &clave, bool crit, const QString &titulo, const QString &lugar) {
        vistas.insert(clave);
        if (!m_incidenciaDesde.contains(clave)) m_incidenciaDesde.insert(clave, ahora);
        const QVariantMap m{{"sev", crit ? "■ CRÍTICA" : "▲ AVISO"}, {"titulo", titulo}, {"lugar", lugar},
                            {"info", m_incidenciaDesde.value(clave).toString("hh:mm") + " · activa"}, {"crit", crit}};
        (crit ? criticas : avisos).append(m);
    };

    if (m_sim->corteAgua()) incidencia("agua", true, "Corte de agua", "Inv. 1, 2, 3");
    for (const QString &id : {Simulador::idTempExterior(), Simulador::idHumExterior(), Simulador::idRadiacion()}) {
        const QString est = m_sim->estadoSensor(id);
        if (est != "OK")
            incidencia(id + est, false, est == "ANOMALO" ? "Lectura anómala" : "Sensor sin datos", "Exterior · " + id);
    }

    for (int n = 0; n < m_naves.size() && n < Simulador::NumNaves; ++n) {
        QVariantMap nave = m_naves[n].toMap();
        const QString inv = QString("Inv. %1").arg(n + 1);
        QString critica;

        const QString idT = Simulador::idTempInterior(n);
        if (m_sim->bombaAveriada(n)) {
            critica = "bomba averiada";
            incidencia(QString("bomba%1").arg(n), true, "Bomba averiada", inv);
        }
        if (m_sim->disponible(idT) && m_sim->lectura(idT) < UmbralHelada) {
            if (critica.isEmpty()) critica = "riesgo de helada";
            incidencia(QString("helada%1").arg(n), true, "Riesgo de helada", inv + " · " + textoLectura(idT, 1, "°C"));
        }
        if (critica.isEmpty() && m_sim->corteAgua()) critica = "corte de agua";

        int problemas = 0;
        QString ultimoProblema;
        for (const QString &id : Simulador::idsNave(n)) {
            const QString est = m_sim->estadoSensor(id);
            if (est == "OK") continue;
            ++problemas;
            ultimoProblema = est == "ANOMALO" ? "lectura anómala" : "sensor sin datos";
            const bool suelo = id.startsWith("S-H") && !id.startsWith("S-HR");
            const QString lugar = inv + " · " + (suelo ? "sector " + id.right(1) : id);
            incidencia(id + est, false, est == "ANOMALO" ? "Lectura anómala" : "Sensor sin datos", lugar);
        }

        // Estado de actuadores que reporta el simulador; el modo Auto/MANUAL sigue siendo dato de la nave.
        const QVariantMap act = m_sim->naves().at(n).toMap();
        const QString modo = nave["manual"].toBool() ? QString() : QString(" · Auto");
        const int vent = act["ventanas"].toInt(), mallas = act["mallas"].toInt();
        nave["vent"] = (vent > 0 ? QString("Abiertas %1%").arg(vent) : QString("Cerradas")) + modo;
        nave["calef"] = (act["calefaccion"].toBool() ? QString("Encendida") : QString("Apagada")) + modo;
        nave["mallas"] = (mallas > 0 ? QString("Extendidas %1%").arg(mallas) : QString("Recogidas")) + modo;

        nave["temp"] = textoLectura(idT, 1, "°C");
        nave["hum"] = textoLectura(Simulador::idHumInterior(n), 0, "%");
        nave["crit"] = !critica.isEmpty();
        nave["aviso"] = !critica.isEmpty() || problemas > 0;
        nave["estado"] = !critica.isEmpty() ? "■ Crítica: " + critica
                       : problemas == 1 ? "▲ Aviso: " + ultimoProblema
                       : problemas > 1 ? QString("▲ Aviso: %1 sensores con incidencia").arg(problemas)
                                       : QString("● Correcto");
        QVariantList sectores;
        for (int s = 0; s < Simulador::NumSectores; ++s) {
            const QString id = Simulador::idHumSuelo(n, s);
            sectores.append(QVariantMap{{"s", QString(QChar('A' + s))},
                                        {"v", textoLectura(id, 0, "%")},
                                        {"al", !m_sim->disponible(id)}});
        }
        nave["sec"] = sectores;
        naves.append(nave);
    }

    // Una incidencia que desaparece y vuelve a aparecer cuenta desde la nueva aparición.
    for (auto it = m_incidenciaDesde.begin(); it != m_incidenciaDesde.end();)
        it = vistas.contains(it.key()) ? std::next(it) : m_incidenciaDesde.erase(it);

    int exteriorMal = 0;
    for (const QString &id : {Simulador::idTempExterior(), Simulador::idHumExterior(), Simulador::idRadiacion()})
        exteriorMal += m_sim->disponible(id) ? 0 : 1;
    const QString exterior = "Exterior: " + textoLectura(Simulador::idTempExterior(), 1, "°C")
        + " · " + textoLectura(Simulador::idHumExterior(), 0, "% HR")
        + " · " + textoLectura(Simulador::idRadiacion(), 0, " W/m²")
        + (exteriorMal ? " · ▲ Revisar sensores" : " · ● Sensores OK");

    const QVariantList incidencias = criticas + avisos; // críticas primero
    m_horaActualizacion = ahora.toString("hh:mm:ss");
    emit horaActualizacionChanged();
    // Solo se notifica si algo cambió: así el Repeater del Dashboard no se reconstruye sin motivo.
    if (naves == m_navesVivo && incidencias == m_incidenciasVivo && exterior == m_exteriorTexto) return;
    m_navesVivo = naves;
    m_incidenciasVivo = incidencias;
    m_exteriorTexto = exterior;
    emit navesChanged();
}
