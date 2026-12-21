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

    Rectangle {
        anchors.fill: parent
        color: "#C4C4C4"
        border.color: "#111111"
        border.width: 3

        PointHandler {
            enabled: appCtrl.operarioActivo !== ""
            acceptedButtons: Qt.AllButtons
            target: null
            onActiveChanged: if (active) appCtrl.resetInactividad()
            onPointChanged: if (active) appCtrl.resetInactividad()
        }

        StackLayout {
            anchors.fill: parent
            anchors.margins: 3
            currentIndex: appCtrl.pantallaActual

            LogInView { }

            GeneralView {
                pendientesRec: appCtrl.pendientesCount
                onSelectNave: (idx) => {
                    appCtrl.naveSeleccionada = idx
                    appCtrl.pantallaActual = 2
                }
                onOpenRecommendations: appCtrl.pantallaActual = 4
                onLogout: appCtrl.logout()
            }

            GreenhouseView {
                onRequestSwitchNave: (idx, cambios) => appCtrl.solicitarCambiarNave(idx)
                onRequestSelectSector: (secIdx, cambios) => appCtrl.solicitarIrASector(secIdx)
                onReviewAviso: (titulo, detalles) => appCtrl.revisarAvisoNave()
                onRequestApply: (lista) => appCtrl.solicitarAplicarCambiosNave()
                onRequestBack: (cambios) => appCtrl.solicitarVolverAGeneral()
            }

            SectorView { }

            RecommendationsView {
                onConfigureRec: (naveIdx, secIdx, destino) => appCtrl.configurarRecomendacion(naveIdx, secIdx, destino)
                onRequestDiscard: (idx, texto) => appCtrl.solicitarDescartarRecomendacion(idx)
                onActionFeedback: (msg) => { }
                onBackToGeneral: appCtrl.pantallaActual = 1
            }
        }

        ConfirmModal {
            anchors.fill: parent
            anchors.margins: 3
            z: 30
            visible: appCtrl.mostrarConfirmacion
            titulo: appCtrl.tituloConfirmacion
            detalles: appCtrl.detallesConfirmacion
            textoConfirmar: appCtrl.textoConfirmar
            textoCancelar: appCtrl.textoCancelar
            esDestructivo: appCtrl.esDestructivo
            onConfirmed: appCtrl.confirmarModal()
            onCancelled: appCtrl.cancelarModal()
        }

        CriticalAlarmOverlay {
            anchors.fill: parent
            anchors.margins: 3
            z: 40
            visible: appCtrl.alarmaActiva
            tituloAlarma: appCtrl.alarmaTitulo
            lineaEstado: appCtrl.alarmaEstado
            lineaCausa: appCtrl.alarmaCausa
            mandosHelada: appCtrl.alarmaTipo === "helada"
            onResolveClicked: appCtrl.resolverAlarma()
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
            visible: appCtrl.toastTexto !== ""

            Text {
                id: toastLabel
                anchors.centerIn: parent
                text: appCtrl.toastTexto
                color: "#FFFFFF"
                font.pixelSize: 15
                font.bold: true
            }
        }
    }
}