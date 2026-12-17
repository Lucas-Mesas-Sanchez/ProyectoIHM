import QtQuick
import QtQuick.Layouts

Window {
    id: app
    width: 1024
    height: 600
    minimumWidth: 1024; minimumHeight: 600
    maximumWidth: 1024; maximumHeight: 600
    visible: true
    title: qsTr("ProyectoIHM - Panel Táctil Invernadero")

    property string operarioActivo: ""
    property int pantallaActual: 0 // 0:C-P0, 1:C-P1, 2:C-P2, 3:C-P3, 4:C-P6
    property int pantallaPreAlarma: 1
    property int naveSeleccionada: 1
    property int sectorSeleccionado: 1
    property int segundosInactividad: 900

    property bool mostrarConfirmacion: false
    property string tituloConfirmacion: ""
    property var detallesConfirmacion: []
    property string textoConfirmar: "CONFIRMAR Y\nAPLICAR"
    property string textoCancelar: "CANCELAR"
    property bool esDestructivo: false
    property string accionModal: ""
    property int modalParamA: -1

    property bool alarmaActiva: false
    property string toastTexto: ""

    property int logoutToken: 0
    property int alarmaToken: 0

    onLogoutTokenChanged: {
        operarioActivo = ""
        mostrarConfirmacion = false
        accionModal = ""
        modalParamA = -1
        esDestructivo = false
        alarmaActiva = false
        naveSeleccionada = 1
        sectorSeleccionado = 1
        greenhouseView.resetToken++
        sectorView.descartarToken++
        pantallaActual = 0
        segundosInactividad = 900
        toastTexto = "Sesión cerrada"
        toastTimer.restart()
    }

    onAlarmaTokenChanged: {
        if (!alarmaActiva) pantallaPreAlarma = pantallaActual
        mostrarConfirmacion = false
        accionModal = ""
        modalParamA = -1
        esDestructivo = false
        alarmaActiva = true
    }

    Timer { id: toastTimer; interval: 2400; onTriggered: app.toastTexto = "" }
    Timer {
        interval: 1000
        running: app.operarioActivo !== "" && !app.alarmaActiva
        repeat: true
        onTriggered: {
            if (app.segundosInactividad > 0) app.segundosInactividad--
            else app.logoutToken++
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#C4C4C4"
        border.color: "#111111"
        border.width: 3

        PointHandler {
            enabled: app.operarioActivo !== ""
            acceptedButtons: Qt.AllButtons
            target: null
            onActiveChanged: if (active) app.segundosInactividad = 900
            onPointChanged: if (active) app.segundosInactividad = 900
        }

        StackLayout {
            anchors.fill: parent
            anchors.margins: 3
            currentIndex: app.pantallaActual

            LogInView {
                onLoginSuccess: (nombre) => {
                    app.operarioActivo = nombre
                    app.segundosInactividad = 900
                    app.pantallaActual = 1
                }
                onTriggerAlarmTest: app.alarmaToken++
            }

            GeneralView {
                operario: app.operarioActivo
                pendientesRec: recView.pendientesCount
                onSelectNave: (idx) => { app.naveSeleccionada = idx; app.pantallaActual = 2 }
                onOpenRecommendations: app.pantallaActual = 4
                onLogout: app.logoutToken++
                onTriggerAlarmTest: app.alarmaToken++
            }

            GreenhouseView {
                id: greenhouseView
                naveIndex: app.naveSeleccionada
                onRequestSwitchNave: (idx, cambios) => {
                    if (idx === app.naveSeleccionada) return
                    if (!cambios) { app.naveSeleccionada = idx; return }
                    app.tituloConfirmacion = "¿CAMBIAR DE INVERNADERO?"
                    app.detallesConfirmacion = ["Se perderán los cambios en " + greenhouseView.naveCorta]
                    app.textoConfirmar = "DESCARTAR\nY CAMBIAR"
                    app.textoCancelar = "SEGUIR\nEDITANDO"
                    app.esDestructivo = true
                    app.accionModal = "nave_cambiar"
                    app.modalParamA = idx
                    app.mostrarConfirmacion = true
                }
                onRequestSelectSector: (secIdx, cambios) => {
                    if (!cambios) { app.sectorSeleccionado = secIdx; app.pantallaActual = 3; return }
                    app.tituloConfirmacion = "¿IR AL SECTOR SIN GUARDAR?"
                    app.detallesConfirmacion = ["Se perderán los cambios en " + greenhouseView.naveCorta]
                    app.textoConfirmar = "DESCARTAR\nY SALIR"
                    app.textoCancelar = "SEGUIR\nEDITANDO"
                    app.esDestructivo = true
                    app.accionModal = "nave_ir_sector"
                    app.modalParamA = secIdx
                    app.mostrarConfirmacion = true
                }
                onReviewAviso: (titulo, detalles) => {
                    app.tituloConfirmacion = titulo
                    app.detallesConfirmacion = detalles
                    app.textoConfirmar = "MARCAR\nREVISADO"
                    app.textoCancelar = "CERRAR"
                    app.esDestructivo = false
                    app.accionModal = "nave_revisar_aviso"
                    app.modalParamA = -1
                    app.mostrarConfirmacion = true
                }
                onRequestApply: (lista) => {
                    app.tituloConfirmacion = "¿APLICAR NUEVA CONFIGURACIÓN?"
                    app.detallesConfirmacion = lista
                    app.textoConfirmar = "CONFIRMAR Y\nAPLICAR"
                    app.textoCancelar = "CANCELAR"
                    app.esDestructivo = false
                    app.accionModal = "nave_aplicar"
                    app.modalParamA = -1
                    app.mostrarConfirmacion = true
                }
                onRequestBack: (cambios) => {
                    if (!cambios) { app.pantallaActual = 1; return }
                    app.tituloConfirmacion = "¿SALIR SIN GUARDAR?"
                    app.detallesConfirmacion = ["Hay cambios pendientes en " + greenhouseView.naveCorta]
                    app.textoConfirmar = "SALIR SIN\nGUARDAR"
                    app.textoCancelar = "SEGUIR\nEDITANDO"
                    app.esDestructivo = true
                    app.accionModal = "nave_salir"
                    app.modalParamA = -1
                    app.mostrarConfirmacion = true
                }
            }

            SectorView {
                id: sectorView
                naveIndex: app.naveSeleccionada
                sectorIndex: app.sectorSeleccionado
                onUserActivity: app.segundosInactividad = 900
                onRequestSwitchSector: (idx, cambios) => {
                    if (idx === app.sectorSeleccionado) return
                    if (!cambios) { app.sectorSeleccionado = idx; return }
                    app.tituloConfirmacion = "¿CAMBIAR DE SECTOR?"
                    app.detallesConfirmacion = ["Se perderán los cambios en " + sectorView.sectorNombre]
                    app.textoConfirmar = "DESCARTAR\nY CAMBIAR"
                    app.textoCancelar = "SEGUIR\nEDITANDO"
                    app.esDestructivo = true
                    app.accionModal = "sector_cambiar"
                    app.modalParamA = idx
                    app.mostrarConfirmacion = true
                }
                onRequestSave: (lista) => {
                    app.tituloConfirmacion = "¿APLICAR NUEVA CONFIGURACIÓN?"
                    app.detallesConfirmacion = lista
                    app.textoConfirmar = "CONFIRMAR Y\nAPLICAR"
                    app.textoCancelar = "CANCELAR"
                    app.esDestructivo = false
                    app.accionModal = "sector_guardar"
                    app.modalParamA = -1
                    app.mostrarConfirmacion = true
                }
                onRequestBack: (cambios) => {
                    if (!cambios) { app.pantallaActual = 2; return }
                    app.tituloConfirmacion = "¿SALIR SIN GUARDAR?"
                    app.detallesConfirmacion = ["Hay cambios pendientes en " + sectorView.sectorNombre]
                    app.textoConfirmar = "SALIR SIN\nGUARDAR"
                    app.textoCancelar = "SEGUIR\nEDITANDO"
                    app.esDestructivo = true
                    app.accionModal = "sector_salir"
                    app.modalParamA = -1
                    app.mostrarConfirmacion = true
                }
            }

            RecommendationsView {
                id: recView
                onConfigureRec: (naveIdx, secIdx, destino) => {
                    app.naveSeleccionada = naveIdx
                    app.sectorSeleccionado = secIdx
                    app.pantallaActual = destino
                }
                onRequestDiscard: (idx, texto) => {
                    app.tituloConfirmacion = "¿DESCARTAR RECOMENDACIÓN?"
                    app.detallesConfirmacion = [texto]
                    app.textoConfirmar = "DESCARTAR"
                    app.textoCancelar = "CANCELAR"
                    app.esDestructivo = true
                    app.accionModal = "rec_descartar"
                    app.modalParamA = idx
                    app.mostrarConfirmacion = true
                }
                onActionFeedback: (msg) => { app.toastTexto = msg; toastTimer.restart() }
                onBackToGeneral: app.pantallaActual = 1
            }
        }

        ConfirmModal {
            anchors.fill: parent
            anchors.margins: 3
            z: 30
            visible: app.mostrarConfirmacion
            titulo: app.tituloConfirmacion
            detalles: app.detallesConfirmacion
            textoConfirmar: app.textoConfirmar
            textoCancelar: app.textoCancelar
            esDestructivo: app.esDestructivo
            onConfirmed: {
                var accion = app.accionModal
                var param = app.modalParamA
                app.mostrarConfirmacion = false
                app.accionModal = ""
                app.modalParamA = -1
                app.esDestructivo = false

                if (accion === "nave_cambiar") {
                    greenhouseView.descartarToken++
                    app.naveSeleccionada = param
                } else if (accion === "nave_ir_sector") {
                    greenhouseView.descartarToken++
                    app.sectorSeleccionado = param
                    app.pantallaActual = 3
                } else if (accion === "nave_revisar_aviso") {
                    greenhouseView.revisarAvisoToken++
                    app.toastTexto = "Aviso revisado en " + greenhouseView.naveCorta
                    toastTimer.restart()
                } else if (accion === "nave_aplicar") {
                    greenhouseView.aplicarToken++
                    app.toastTexto = "Configuración aplicada en " + greenhouseView.naveCorta
                    toastTimer.restart()
                } else if (accion === "nave_salir") {
                    greenhouseView.descartarToken++
                    app.pantallaActual = 1
                } else if (accion === "sector_cambiar") {
                    sectorView.descartarToken++
                    app.sectorSeleccionado = param
                } else if (accion === "sector_guardar") {
                    sectorView.aplicarToken++
                    app.toastTexto = "Guardados cambios en " + sectorView.sectorNombre
                    toastTimer.restart()
                } else if (accion === "sector_salir") {
                    sectorView.descartarToken++
                    app.pantallaActual = 2
                } else if (accion === "rec_descartar") {
                    recView.descartarIndex = param
                    recView.descartarToken++
                }
            }
            onCancelled: {
                app.mostrarConfirmacion = false
                app.accionModal = ""
                app.modalParamA = -1
                app.esDestructivo = false
            }
        }

        CriticalAlarmOverlay {
            anchors.fill: parent
            anchors.margins: 3
            z: 40
            visible: app.alarmaActiva
            onResolveClicked: {
                app.alarmaActiva = false
                app.mostrarConfirmacion = false
                app.accionModal = ""
                app.modalParamA = -1
                app.esDestructivo = false
                app.pantallaActual = app.operarioActivo !== "" ? app.pantallaPreAlarma : 0
                app.segundosInactividad = 900
                app.toastTexto = "Alarma resuelta"
                toastTimer.restart()
            }
        }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 16
            z: 100
            width: Math.min(parent.width - 60, toastLabel.implicitWidth + 40)
            height: 40
            radius: 20
            color: "#1F2937"
            visible: app.toastTexto !== ""

            Text {
                id: toastLabel
                anchors.centerIn: parent
                text: app.toastTexto
                color: "#FFFFFF"
                font.pixelSize: 15
                font.bold: true
            }
        }
    }
}