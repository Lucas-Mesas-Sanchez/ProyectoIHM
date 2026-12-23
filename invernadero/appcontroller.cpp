#include "appcontroller.h"
#include <QDateTime>
#include <QLocale>
#include <algorithm>
#include <cmath>

AppController::AppController(Simulador *simulador, QObject *parent)
    : QObject(parent), m_sim(simulador)
{
    initDatos();
    cargarEdicionDesdeNave();
    cargarEdicionDesdeSector();
    actualizarFechaHora();

    m_relojTimer.setInterval(15000);
    connect(&m_relojTimer, &QTimer::timeout, this, &AppController::actualizarFechaHora);
    m_relojTimer.start();

    m_toastTimer.setInterval(2400);
    m_toastTimer.setSingleShot(true);
    connect(&m_toastTimer, &QTimer::timeout, this, [this]() {
        m_toastTexto.clear();
        emit toastChanged();
    });

    m_loginTimer.setInterval(150);
    m_loginTimer.setSingleShot(true);
    connect(&m_loginTimer, &QTimer::timeout, this, [this]() {
        m_operarioActivo = m_operarios[m_operarioIndex];
        m_codigoPin.clear();
        m_segundosInactividad = 900;
        m_pantallaActual = 1;
        emit loginChanged();
        emit sesionChanged();
        emit pantallaChanged();
    });

    m_inactividadTimer.setInterval(1000);
    connect(&m_inactividadTimer, &QTimer::timeout, this, [this]() {
        if (m_operarioActivo.isEmpty() || m_alarmaActiva) return;
        if (m_segundosInactividad > 0) {
            m_segundosInactividad--;
        } else {
            logout();
        }
    });
    m_inactividadTimer.start();

    // El simulador es la fuente de los datos de campo: la app le manda el estado
    // de los actuadores y recalcula lecturas, avisos y alarmas cuando publica.
    sincronizarTodasLasNaves();
    connect(m_sim, &Simulador::lecturasActualizadas, this, &AppController::onLecturasSimulador);
    connect(m_sim, &Simulador::estadoNavesChanged, this, &AppController::onLecturasSimulador);
    onLecturasSimulador();
}

void AppController::initDatos()
{
    m_navesIniciales = {
        { "INVERNADERO 1", "INV. 1 - Tomate", "INV 1", "Tomate", "OK", 18, false, 20, true, 0,
         false, "", {},
         {
             { "A", "SECTOR A", 40, 60, false, "02:30h", 15, 980 },
             { "B", "SECTOR B", 38, 58, false, "03:00h", 20, 1050 },
             { "C", "SECTOR C", 45, 65, false, "03:30h", 15, 890 }
         } },
        { "INVERNADERO 2", "INV. 2 - Tomate", "INV 2", "Tomate", "OK", 14, false, 35, false, 0,
         false, "", {},
         {
             { "A", "SECTOR A", 30, 52, false, "02:15h", 20, 1120 },
             { "B", "SECTOR B", 34, 55, true,  "01:45h", 25, 1200 },
             { "C", "SECTOR C", 42, 64, false, "04:00h", 15, 940 }
         } },
        { "INVERNADERO 3", "INV. 3 - Pimiento", "INV 3", "Pimiento", "OK", 19, false, 10, true, 0,
         false, "", {},
         {
             { "A", "SECTOR A", 48, 72, false, "03:10h", 15, 760 },
             { "B", "SECTOR B", 46, 68, false, "03:40h", 15, 810 },
             { "C", "SECTOR C", 50, 75, false, "04:10h", 10, 720 }
         } }
    };
    m_naves = m_navesIniciales;

    m_recomendaciones = {
        { "De: Marta Ruiz (Oficina) - 14/12",
         "INV 2 - Sector B. Reducir riego a 20 min por exceso de humedad", 1, 1, 3, "PENDIENTE" },
        { "De: Marta Ruiz (Oficina) - 14/12",
         "INV 2. Aumentar consigna de temperatura nocturna a 16°C", 1, 0, 2, "PENDIENTE" }
    };
}

void AppController::actualizarFechaHora()
{
    QLocale esLocale(QLocale::Spanish, QLocale::Spain);
    m_fechaHora = esLocale.toString(QDateTime::currentDateTime(), "dd MMM yyyy  hh:mm").toUpper();
    emit fechaHoraChanged();
}

void AppController::mostrarToast(const QString &mensaje)
{
    m_toastTexto = mensaje;
    emit toastChanged();
    m_toastTimer.start();
}

void AppController::abrirModal(const QString &titulo, const QStringList &detalles,
                               const QString &txtConfirmar, const QString &txtCancelar,
                               bool destructivo, const QString &accion, int paramA)
{
    m_tituloConfirmacion = titulo;
    m_detallesConfirmacion = detalles;
    m_textoConfirmar = txtConfirmar;
    m_textoCancelar = txtCancelar;
    m_esDestructivo = destructivo;
    m_accionModal = accion;
    m_modalParamA = paramA;
    m_mostrarConfirmacion = true;
    emit modalChanged();
}

void AppController::resetInactividad()
{
    if (!m_operarioActivo.isEmpty()) m_segundosInactividad = 900;
}

void AppController::logout()
{
    m_loginTimer.stop();
    m_operarioActivo.clear();
    cancelarModal();
    m_alarmaActiva = false;
    m_naveSeleccionada = 1;
    m_sectorSeleccionado = 1;
    m_naves = m_navesIniciales;
    sincronizarTodasLasNaves();
    evaluarAvisos();
    cargarEdicionDesdeNave();
    cargarEdicionDesdeSector();
    m_pantallaActual = 0;
    m_segundosInactividad = 900;

    emit sesionChanged();
    emit alarmaChanged();
    emit navesChanged();
    emit naveChanged();
    emit sectorChanged();
    emit pantallaChanged();
    mostrarToast("Sesión cerrada");
}

void AppController::cargarEdicionDesdeNave()
{
    const auto &n = m_naves[m_naveSeleccionada];
    m_editConsigna = n.consignaTemp;
    m_editManual = n.modoManual;
    m_editVentanas = n.ventanas;
    m_editCalefaccion = n.calefaccion;
    m_editMallas = n.mallas;
    emit editChanged();
}

void AppController::cargarEdicionDesdeSector()
{
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    m_editValvula = s.valvulaAbierta;
    m_editRiego = s.riegoMin;
    m_editCosecha = s.cosechaKg;
    emit sectorEditChanged();
}

// --- Naves ---
QVariantList AppController::navesList() const
{
    QVariantList list;
    for (const auto &n : m_naves) {
        QVariantMap m;
        m["nombre"] = n.nombre;
        m["corto"] = n.corto;
        m["cultivo"] = n.cultivo;
        m["estado"] = n.estado;
        m["calefaccion"] = n.calefaccion;
        m["mallas"] = n.mallas;
        m["avisoActivo"] = n.avisoActivo;
        list.append(m);
    }
    return list;
}

void AppController::setNaveSeleccionada(int index)
{
    if (index < 0 || index >= m_naves.size()) return;
    if (m_naveSeleccionada == index) return;
    m_naveSeleccionada = index;
    cargarEdicionDesdeNave();
    cargarEdicionDesdeSector();
    emit naveChanged();
    emit sectorChanged();
    emit lecturasChanged();
}

QVariantMap AppController::naveActual() const
{
    const auto &n = m_naves[m_naveSeleccionada];
    QStringList nombresSectores;
    for (const auto &s : n.sectores) nombresSectores << s.nombre;

    QVariantMap m;
    m["nombre"] = n.nombre;
    m["tituloSector"] = n.tituloSector;
    m["corto"] = n.corto;
    m["cultivo"] = n.cultivo;
    m["consignaTemp"] = n.consignaTemp;
    m["modoManual"] = n.modoManual;
    m["ventanas"] = n.ventanas;
    m["calefaccion"] = n.calefaccion;
    m["mallas"] = n.mallas;
    m["avisoActivo"] = n.avisoActivo;
    m["avisoTexto"] = n.avisoTexto;
    m["avisoDetalles"] = n.avisoDetalles;
    m["sectores"] = nombresSectores;
    return m;
}

bool AppController::cambioClima() const
{
    return m_editConsigna != m_naves[m_naveSeleccionada].consignaTemp;
}

bool AppController::cambioAct() const
{
    const auto &n = m_naves[m_naveSeleccionada];
    return m_editManual != n.modoManual || m_editVentanas != n.ventanas ||
           m_editCalefaccion != n.calefaccion || m_editMallas != n.mallas;
}

QString AppController::resumenCambios() const
{
    const auto &n = m_naves[m_naveSeleccionada];
    QStringList p;
    if (m_editConsigna != n.consignaTemp) p << "Consigna";
    if (m_editManual != n.modoManual) p << "Modo";
    if (m_editVentanas != n.ventanas) p << "Ventanas";
    if (m_editCalefaccion != n.calefaccion) p << "Calefacción";
    if (m_editMallas != n.mallas) p << "Mallas";
    return p.isEmpty() ? "Sin cambios pendientes" : "Pendiente: " + p.join(" · ");
}

void AppController::setEditConsigna(int valor) { m_editConsigna = std::clamp(valor, 8, 35); emit editChanged(); }

void AppController::setEditManual(bool manual)
{
    m_editManual = manual;
    if (!manual) {
        const auto &n = m_naves[m_naveSeleccionada];
        m_editVentanas = n.ventanas;
        m_editCalefaccion = n.calefaccion;
        m_editMallas = n.mallas;
    }
    emit editChanged();
}

void AppController::setEditVentanas(int valor) { m_editVentanas = std::clamp(valor, 0, 100); emit editChanged(); }
void AppController::toggleEditCalefaccion() { m_editCalefaccion = !m_editCalefaccion; emit editChanged(); }
void AppController::setEditMallas(int valor) { m_editMallas = std::clamp(valor, 0, 100); emit editChanged(); }
void AppController::descartarCambiosNave() { cargarEdicionDesdeNave(); }

void AppController::aplicarCambiosNave()
{
    auto &n = m_naves[m_naveSeleccionada];
    n.consignaTemp = m_editConsigna;
    n.modoManual = m_editManual;
    n.ventanas = m_editVentanas;
    n.calefaccion = m_editCalefaccion;
    n.mallas = m_editMallas;
    sincronizarActuadores(m_naveSeleccionada);
    emit navesChanged();
    emit naveChanged();
    emit editChanged();
}

void AppController::resetNaves()
{
    m_naves = m_navesIniciales;
    sincronizarTodasLasNaves();
    evaluarAvisos();
    cargarEdicionDesdeNave();
    cargarEdicionDesdeSector();
    emit navesChanged();
    emit naveChanged();
    emit sectorChanged();
}

void AppController::ocultarAvisoNave()
{
    m_naves[m_naveSeleccionada].avisoActivo = false;
    emit navesChanged();
    emit naveChanged();
}

void AppController::solicitarCambiarNave(int index)
{
    if (index == m_naveSeleccionada) return;
    if (!hayCambios() && !hayCambiosSector()) {
        setNaveSeleccionada(index);
        return;
    }
    const auto &n = m_naves[m_naveSeleccionada];
    abrirModal("¿CAMBIAR DE INVERNADERO?",
               {"Se perderán los cambios en " + n.corto
                + (hayCambiosSector() ? " · " + n.sectores[m_sectorSeleccionado].nombre : QString())},
               "DESCARTAR\nY CAMBIAR", "SEGUIR\nEDITANDO", true, "nave_cambiar", index);
}

void AppController::solicitarIrASector(int sectorIndex)
{
    if (!hayCambios()) {
        setSectorSeleccionado(sectorIndex);
        setPantallaActual(3);
        return;
    }
    abrirModal("¿IR AL SECTOR SIN GUARDAR?",
               {"Se perderán los cambios en " + m_naves[m_naveSeleccionada].corto},
               "DESCARTAR\nY SALIR", "SEGUIR\nEDITANDO", true, "nave_ir_sector", sectorIndex);
}

void AppController::solicitarVolverAGeneral()
{
    if (!hayCambios()) { setPantallaActual(1); return; }
    abrirModal("¿SALIR SIN GUARDAR?",
               {"Hay cambios pendientes en " + m_naves[m_naveSeleccionada].corto},
               "SALIR SIN\nGUARDAR", "SEGUIR\nEDITANDO", true, "nave_salir");
}

void AppController::revisarAvisoNave()
{
    const auto &n = m_naves[m_naveSeleccionada];
    abrirModal("DIAGNÓSTICO · " + n.corto, n.avisoDetalles,
               "MARCAR\nREVISADO", "CERRAR", false, "nave_revisar_aviso");
}

void AppController::solicitarAplicarCambiosNave()
{
    const auto &n = m_naves[m_naveSeleccionada];
    QStringList lista;
    if (m_editConsigna != n.consignaTemp)
        lista << QString("Consigna: %1°C → %2°C").arg(n.consignaTemp).arg(m_editConsigna);
    if (m_editManual != n.modoManual)
        lista << QString("Modo: %1 → %2").arg(n.modoManual ? "MANUAL" : "AUTO", m_editManual ? "MANUAL" : "AUTO");
    if (m_editVentanas != n.ventanas)
        lista << QString("Ventanas: %1% → %2%").arg(n.ventanas).arg(m_editVentanas);
    if (m_editCalefaccion != n.calefaccion)
        lista << QString("Calefacción: %1 → %2").arg(n.calefaccion ? "ON" : "OFF", m_editCalefaccion ? "ON" : "OFF");
    if (m_editMallas != n.mallas)
        lista << QString("Mallas: %1% → %2%").arg(n.mallas).arg(m_editMallas);

    abrirModal("¿APLICAR NUEVA CONFIGURACIÓN?", lista,
               "CONFIRMAR Y\nAPLICAR", "CANCELAR", false, "nave_aplicar");
}

// --- Sectores ---
void AppController::setSectorSeleccionado(int index)
{
    const auto &secs = m_naves[m_naveSeleccionada].sectores;
    if (index < 0 || index >= secs.size()) return;
    if (m_sectorSeleccionado == index) return;
    m_sectorSeleccionado = index;
    cargarEdicionDesdeSector();
    emit sectorChanged();
    emit lecturasChanged();
}

QVariantList AppController::sectoresList() const
{
    QVariantList list;
    for (const auto &s : m_naves[m_naveSeleccionada].sectores) {
        QVariantMap m;
        m["id"] = s.id;
        m["nombre"] = s.nombre;
        list.append(m);
    }
    return list;
}

QVariantMap AppController::sectorActual() const
{
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    QVariantMap m;
    m["id"] = s.id;
    m["nombre"] = s.nombre;
    m["humMin"] = s.humMin;
    m["humMax"] = s.humMax;
    m["valvulaAbierta"] = s.valvulaAbierta;
    m["proximoRiego"] = s.proximoRiego;
    m["riegoMin"] = s.riegoMin;
    m["cosechaKg"] = s.cosechaKg;
    return m;
}

bool AppController::cambioRiego() const
{
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    return m_editValvula != s.valvulaAbierta || m_editRiego != s.riegoMin;
}

bool AppController::cambioCosecha() const
{
    return m_editCosecha != m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado].cosechaKg;
}

QString AppController::resumenCambiosSector() const
{
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    QStringList p;
    if (m_editValvula != s.valvulaAbierta) p << "Válvula";
    if (m_editRiego != s.riegoMin) p << "Riego";
    if (m_editCosecha != s.cosechaKg) p << "Cosecha";
    return p.isEmpty() ? "Sin cambios pendientes" : "Pendiente: " + p.join(" · ");
}

void AppController::toggleEditValvula() { m_editValvula = !m_editValvula; emit sectorEditChanged(); }
void AppController::setEditRiego(int valor) { m_editRiego = std::clamp(valor, 0, 60); emit sectorEditChanged(); }
void AppController::setEditCosecha(int valor) { m_editCosecha = std::clamp(valor, 0, 5000); emit sectorEditChanged(); }
void AppController::descartarCambiosSector() { cargarEdicionDesdeSector(); }

void AppController::solicitarCambiarSector(int index)
{
    if (index == m_sectorSeleccionado) return;
    if (!hayCambiosSector()) {
        setSectorSeleccionado(index);
        return;
    }
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    abrirModal("¿CAMBIAR DE SECTOR?",
               {"Se perderán los cambios en " + s.nombre},
               "DESCARTAR\nY CAMBIAR", "SEGUIR\nEDITANDO", true, "sector_cambiar", index);
}

void AppController::solicitarGuardarCambiosSector()
{
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    QStringList lista;
    if (m_editRiego != s.riegoMin)
        lista << QString("Riego %1: %2 min → %3 min").arg(s.nombre).arg(s.riegoMin).arg(m_editRiego);
    if (m_editValvula != s.valvulaAbierta)
        lista << QString("Válvula %1: %2 → %3").arg(s.id, s.valvulaAbierta ? "ABIERTA" : "CERRADA", m_editValvula ? "ABIERTA" : "CERRADA");
    if (m_editCosecha != s.cosechaKg)
        lista << QString("Cosecha %1: %2 kg → %3 kg").arg(s.nombre).arg(s.cosechaKg).arg(m_editCosecha);

    abrirModal("¿APLICAR NUEVA CONFIGURACIÓN?", lista,
               "CONFIRMAR Y\nAPLICAR", "CANCELAR", false, "sector_guardar");
}

void AppController::solicitarVolverANave()
{
    if (!hayCambiosSector()) { setPantallaActual(2); return; }
    const auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
    abrirModal("¿SALIR SIN GUARDAR?",
               {"Hay cambios pendientes en " + s.nombre},
               "SALIR SIN\nGUARDAR", "SEGUIR\nEDITANDO", true, "sector_salir");
}

// --- Login ---
void AppController::setOperarioIndex(int index)
{
    if (index < 0 || index >= m_operarios.size()) return;
    m_loginTimer.stop();
    m_operarioIndex = index;
    m_codigoPin.clear();
    emit loginChanged();
}

void AppController::setPantallaActual(int pantalla)
{
    if (m_pantallaActual == pantalla) return;
    m_pantallaActual = pantalla;
    emit pantallaChanged();
}

void AppController::agregarDigitoPin(const QString &digito)
{
    if (m_codigoPin.length() >= 4 || m_loginTimer.isActive()) return;
    m_codigoPin += digito;
    emit loginChanged();
}

void AppController::borrarDigitoPin()
{
    m_loginTimer.stop();
    if (!m_codigoPin.isEmpty()) {
        m_codigoPin.chop(1);
        emit loginChanged();
    }
}

void AppController::limpiarPin()
{
    m_loginTimer.stop();
    m_codigoPin.clear();
    emit loginChanged();
}

void AppController::intentarLogin()
{
    if (m_codigoPin.length() == 4) m_loginTimer.start();
}

// --- Recomendaciones ---
void AppController::setSoloPendientes(bool solo)
{
    if (m_soloPendientes == solo) return;
    m_soloPendientes = solo;
    emit recomendacionesChanged();
}

int AppController::pendientesCount() const
{
    int count = 0;
    for (const auto &r : m_recomendaciones) {
        if (r.estado == "PENDIENTE") count++;
    }
    return count;
}

QVariantList AppController::recomendacionesVisibles() const
{
    QVariantList out;
    for (int i = 0; i < m_recomendaciones.size(); ++i) {
        const auto &r = m_recomendaciones[i];
        if (!m_soloPendientes || r.estado == "PENDIENTE") {
            QVariantMap m;
            m["origIndex"] = i;
            m["autor"] = r.autor;
            m["texto"] = r.texto;
            m["naveIndex"] = r.naveIndex;
            m["sectorIndex"] = r.sectorIndex;
            m["destino"] = r.destino;
            m["estado"] = r.estado;
            out.append(m);
        }
    }
    return out;
}

void AppController::configurarRecomendacion(int naveIdx, int secIdx, int destino)
{
    setNaveSeleccionada(naveIdx);
    setSectorSeleccionado(secIdx);
    setPantallaActual(destino);
}

void AppController::marcarRecomendacionAplicada(int origIndex)
{
    if (origIndex < 0 || origIndex >= m_recomendaciones.size()) return;
    m_recomendaciones[origIndex].estado = "APLICADA";
    emit recomendacionesChanged();
    mostrarToast("Recomendación aplicada");
}

void AppController::solicitarDescartarRecomendacion(int origIndex)
{
    if (origIndex < 0 || origIndex >= m_recomendaciones.size()) return;
    abrirModal("¿DESCARTAR RECOMENDACIÓN?", {m_recomendaciones[origIndex].texto},
               "DESCARTAR", "CANCELAR", true, "rec_descartar", origIndex);
}

void AppController::restaurarRecomendacion(int origIndex)
{
    if (origIndex < 0 || origIndex >= m_recomendaciones.size()) return;
    m_recomendaciones[origIndex].estado = "PENDIENTE";
    emit recomendacionesChanged();
    mostrarToast("Recomendación restaurada");
}

// --- Modal ---
void AppController::confirmarModal()
{
    QString accion = m_accionModal;
    int param = m_modalParamA;
    cancelarModal();

    if (accion == "nave_cambiar") {
        setNaveSeleccionada(param);
    } else if (accion == "nave_ir_sector") {
        cargarEdicionDesdeNave();
        setSectorSeleccionado(param);
        setPantallaActual(3);
    } else if (accion == "nave_revisar_aviso") {
        ocultarAvisoNave();
        mostrarToast("Aviso revisado en " + m_naves[m_naveSeleccionada].corto);
    } else if (accion == "nave_aplicar") {
        aplicarCambiosNave();
        mostrarToast("Configuración aplicada en " + m_naves[m_naveSeleccionada].corto);
    } else if (accion == "nave_salir") {
        cargarEdicionDesdeNave();
        setPantallaActual(1);
    } else if (accion == "sector_cambiar") {
        setSectorSeleccionado(param);
    } else if (accion == "sector_guardar") {
        auto &s = m_naves[m_naveSeleccionada].sectores[m_sectorSeleccionado];
        s.valvulaAbierta = m_editValvula;
        s.riegoMin = m_editRiego;
        s.cosechaKg = m_editCosecha;
        sincronizarActuadores(m_naveSeleccionada);
        emit sectorChanged();
        emit sectorEditChanged();
        mostrarToast("Guardados cambios en " + s.nombre);
    } else if (accion == "sector_salir") {
        cargarEdicionDesdeSector();
        setPantallaActual(2);
    } else if (accion == "rec_descartar") {
        if (param >= 0 && param < m_recomendaciones.size()) {
            m_recomendaciones[param].estado = "DESCARTADA";
            emit recomendacionesChanged();
            mostrarToast("Recomendación descartada");
        }
    }
}

void AppController::cancelarModal()
{
    if (!m_mostrarConfirmacion) return;
    m_mostrarConfirmacion = false;
    m_accionModal.clear();
    m_modalParamA = -1;
    m_esDestructivo = false;
    emit modalChanged();
}

// --- Alarma ---
void AppController::dispararAlarmaTest()
{
    if (!m_alarmaActiva) m_pantallaPreAlarma = m_pantallaActual;
    cancelarModal();
    m_alarmaClave = "helada:1"; // prueba sobre INV 2, como en el prototipo
    m_alarmaHora = m_sim->ahora();
    m_alarmaActiva = true;
    m_alarmaSilenciada = false;
    m_alarmaVentanasCerradas = false;
    m_alarmaCalefaccionEncendida = false;
    emit alarmaChanged();
    emit lecturasChanged();
}

void AppController::silenciarAlarma() { m_alarmaSilenciada = true; emit alarmaChanged(); }

// Los mandos de la alarma actúan de verdad sobre la nave afectada (y el simulador).
void AppController::cerrarVentanasAlarma()
{
    const int n = m_alarmaClave.section(':', 1, 1).toInt();
    if (alarmaTipo() == "helada" && n >= 0 && n < m_naves.size()) {
        m_naves[n].ventanas = 0;
        if (n == m_naveSeleccionada) m_editVentanas = 0;
        sincronizarActuadores(n);
        emit navesChanged();
        emit naveChanged();
        emit editChanged();
    }
    m_alarmaVentanasCerradas = true;
    emit alarmaChanged();
}

void AppController::encenderCalefaccionAlarma()
{
    const int n = m_alarmaClave.section(':', 1, 1).toInt();
    if (alarmaTipo() == "helada" && n >= 0 && n < m_naves.size()) {
        m_naves[n].calefaccion = true;
        if (n == m_naveSeleccionada) m_editCalefaccion = true;
        sincronizarActuadores(n);
        emit navesChanged();
        emit naveChanged();
        emit editChanged();
    }
    m_alarmaCalefaccionEncendida = true;
    emit alarmaChanged();
}

void AppController::resolverAlarma()
{
    m_alarmaActiva = false;
    cancelarModal();
    m_pantallaActual = m_operarioActivo.isEmpty() ? 0 : m_pantallaPreAlarma;
    m_segundosInactividad = 900;
    emit alarmaChanged();
    emit pantallaChanged();
    mostrarToast("Alarma resuelta");
    if (!m_alarmasPendientes.isEmpty()) mostrarSiguienteAlarma();
}
// --- Integración con el simulador ---

void AppController::sincronizarActuadores(int nave)
{
    if (nave < 0 || nave >= m_naves.size()) return;
    const auto &n = m_naves[nave];
    m_sim->setVentanas(nave, n.ventanas);
    m_sim->setCalefaccion(nave, n.calefaccion);
    m_sim->setMallas(nave, n.mallas);
    m_sim->setConsigna(nave, n.consignaTemp);
    for (int s = 0; s < n.sectores.size(); ++s)
        m_sim->setValvula(nave, s, n.sectores[s].valvulaAbierta);
}

void AppController::sincronizarTodasLasNaves()
{
    for (int i = 0; i < m_naves.size(); ++i) sincronizarActuadores(i);
}

void AppController::onLecturasSimulador()
{
    evaluarAvisos();
    evaluarAlarmas();
    emit lecturasChanged();
}

QString AppController::textoLectura(const QString &id, int decimales, const QString &unidad) const
{
    if (m_sim->disponible(id)) return QString::number(m_sim->lectura(id), 'f', decimales) + unidad;
    return m_sim->estadoSensor(id) == "ANOMALO" ? "Anómala" : "Sin datos";
}

double AppController::tempExt() const
{
    const QString id = Simulador::idTempExterior();
    return m_sim->disponible(id) ? m_sim->lectura(id) : std::nan("");
}

QString AppController::exteriorTexto() const
{
    auto parte = [this](const QString &id, int dec, const QString &unidad, const QString &nombre) {
        return m_sim->disponible(id) ? textoLectura(id, dec, unidad)
                                     : nombre + " " + textoLectura(id, dec, unidad).toLower();
    };
    return "EXTERIOR:  " + parte(Simulador::idTempExterior(), 1, "°C", "Temp.")
           + "   |   " + parte(Simulador::idHumExterior(), 0, "% HR", "HR")
           + "   |   " + parte(Simulador::idRadiacion(), 0, " W/m²", "Radiación");
}

QVariantList AppController::lecturasNaves() const
{
    QVariantList lista;
    for (int n = 0; n < m_naves.size(); ++n) {
        const QString idT = Simulador::idTempInterior(n);
        const bool ok = m_sim->disponible(idT);
        lista.append(QVariantMap{
            {"temp", ok ? m_sim->lectura(idT) : std::nan("")},
            {"tempOk", ok},
            {"tempTexto", textoLectura(idT, 1, "°C")},
            {"humTexto", textoLectura(Simulador::idHumInterior(n), 0, "% HR")}});
    }
    return lista;
}

QVariantMap AppController::lecturaSector() const
{
    const QString id = Simulador::idHumSuelo(m_naveSeleccionada, m_sectorSeleccionado);
    const bool ok = m_sim->disponible(id);
    return {{"humActual", ok ? qRound(m_sim->lectura(id)) : 0},
            {"disponible", ok},
            {"humTexto", textoLectura(id, 0, "%")}};
}

// Un sensor de la nave sin datos o con lectura anómala genera el aviso ámbar (no bloqueante).
void AppController::evaluarAvisos()
{
    bool cambio = false;
    for (int n = 0; n < m_naves.size(); ++n) {
        auto &nave = m_naves[n];
        QStringList firma, detalles, resumen; // resumen: una línea por sensor si hay varios
        QString magnitud, estadoUnico;

        for (const QString &id : Simulador::idsNave(n)) {
            const QString estado = m_sim->estadoSensor(id);
            if (estado == "OK") continue;
            const QVariantMap s = m_sim->sensor(id);
            firma << id + ":" + estado;

            const bool esSuelo = id.startsWith("S-H") && !id.startsWith("S-HR");
            const QString sector = esSuelo ? " (Sector " + id.right(1) + ")" : QString();
            magnitud = id.startsWith("S-T") ? "TEMPERATURA" : esSuelo ? "HUMEDAD" : "HUMEDAD AMBIENTE";
            estadoUnico = estado;

            const QString ultima = std::isnan(s["ultimaValida"].toDouble())
                ? QString("ninguna")
                : QString("%1 (%2 %3)").arg(s["horaUltimaValida"].toString(),
                                            QString::number(s["ultimaValida"].toDouble(), 'f', s["decimales"].toInt()),
                                            s["unidad"].toString());
            detalles << "Invernadero: " + nave.corto + sector
                     << "Sensor: " + id + (estado == "ANOMALO" ? " · lectura anómala: " + s["valorTexto"].toString()
                                                               : " · sin datos")
                     << "Última lectura válida: " + ultima;
            resumen << id + sector + (estado == "ANOMALO" ? " · anómala" : " · sin datos") + " · última: " + ultima;
        }

        const QString nuevaFirma = firma.join(',');
        if (nuevaFirma == nave.firmaAviso) continue;
        nave.firmaAviso = nuevaFirma;
        nave.estado = firma.isEmpty() ? "OK" : "AVISO";
        nave.avisoActivo = !firma.isEmpty(); // una incidencia nueva vuelve a mostrar la banda
        nave.avisoDetalles = firma.size() > 1 ? resumen : detalles;
        if (firma.size() == 1)
            nave.avisoTexto = "AVISO " + nave.corto + ": SENSOR DE " + magnitud
                              + (estadoUnico == "ANOMALO" ? " CON LECTURA ANÓMALA" : " SIN DATOS");
        else if (firma.size() > 1)
            nave.avisoTexto = QString("AVISO %1: %2 SENSORES SIN DATOS O CON LECTURA ANÓMALA").arg(nave.corto).arg(firma.size());
        else
            nave.avisoTexto.clear();
        cambio = true;
    }
    if (cambio) {
        emit navesChanged();
        emit naveChanged();
    }
}

// Fallos críticos del enunciado: helada (T interior < 3 °C), bomba averiada y corte de agua.
void AppController::evaluarAlarmas()
{
    QStringList activas;
    for (int n = 0; n < m_naves.size(); ++n) {
        const QString clave = QString("helada:%1").arg(n);
        const QString idT = Simulador::idTempInterior(n);
        const bool yaActiva = m_condicionesActivas.contains(clave);
        if (m_sim->disponible(idT)) {
            // Histéresis de 0,5 °C para que la alarma no se repita oscilando sobre el umbral.
            const double t = m_sim->lectura(idT);
            if (t < UmbralHelada || (yaActiva && t < UmbralHelada + 0.5)) activas << clave;
        } else if (yaActiva) {
            activas << clave; // sin dato no se da la helada por superada
        }
        if (m_sim->bombaAveriada(n)) activas << QString("bomba:%1").arg(n);
    }
    if (m_sim->corteAgua()) activas << "agua";

    for (const QString &c : activas)
        if (!m_condicionesActivas.contains(c) && !m_alarmasPendientes.contains(c)) m_alarmasPendientes << c;
    m_alarmasPendientes.erase(std::remove_if(m_alarmasPendientes.begin(), m_alarmasPendientes.end(),
                                             [&](const QString &c) { return !activas.contains(c); }),
                              m_alarmasPendientes.end());
    m_condicionesActivas = activas;

    if (!m_alarmaActiva && !m_alarmasPendientes.isEmpty()) mostrarSiguienteAlarma();
}

void AppController::mostrarSiguienteAlarma()
{
    if (m_alarmasPendientes.isEmpty()) return;
    if (!m_alarmaActiva) m_pantallaPreAlarma = m_pantallaActual;
    cancelarModal();
    m_alarmaClave = m_alarmasPendientes.takeFirst();
    m_alarmaHora = m_sim->ahora();
    m_alarmaActiva = true;
    m_alarmaSilenciada = false;
    m_alarmaVentanasCerradas = false;
    m_alarmaCalefaccionEncendida = false;
    emit alarmaChanged();
    emit lecturasChanged();
}

QString AppController::alarmaTitulo() const
{
    const QString tipo = alarmaTipo();
    if (tipo == "bomba") return "BOMBA AVERIADA";
    if (tipo == "agua") return "CORTE DE AGUA";
    return "RIESGO DE HELADA";
}

QString AppController::alarmaEstado() const
{
    const int n = m_alarmaClave.section(':', 1, 1).toInt();
    const QString hora = "Hora: " + m_alarmaHora.toString("hh:mm");
    const QString tipo = alarmaTipo();
    if (tipo == "agua") return "Todos los invernaderos  |  Riego detenido  |  " + hora;
    if (tipo == "bomba") return QString("Invernadero %1  |  Riego detenido  |  %2").arg(n + 1).arg(hora);
    return QString("Invernadero %1  |  Temp Int: %2  |  %3")
        .arg(n + 1).arg(textoLectura(Simulador::idTempInterior(n), 1, "°C"), hora);
}

QString AppController::alarmaCausa() const
{
    const QString tipo = alarmaTipo();
    if (tipo == "agua") return "Causa: sin presión en la acometida general  |  Acción: Pausar los riegos y avisar a mantenimiento";
    if (tipo == "bomba") return "Causa: la bomba no impulsa agua aunque la válvula esté abierta  |  Acción: Avisar a mantenimiento";
    return "Causa: Temp Ext: " + textoLectura(Simulador::idTempExterior(), 1, "°C")
           + "  |  Acción: Cerrar ventanas y encender calefacción";
}
