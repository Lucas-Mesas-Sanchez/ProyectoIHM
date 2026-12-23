import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: Tema.fondo

    property string tituloAlarma: "RIESGO DE HELADA"
    property string lineaEstado: "Invernadero 2  |  Temp Int: 2.4°C  |  Hora: 04:52"
    property string lineaCausa: "Causa: Temp Ext: -1.8°C  |  Acción: Cerrar ventanas y encender calefacción"
    property bool mandosHelada: true // cerrar ventanas / encender calefacción solo tienen sentido en helada

    signal resolveClicked()

    MouseArea { anchors.fill: parent }

    Connections {
        target: appCtrl
        function onAlarmaChanged() {
            if (appCtrl.alarmaSilenciada || !appCtrl.alarmaActiva) {
                redFrame.color = Tema.critico
            }
        }
    }

    RowLayout {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        anchors.topMargin: 8; anchors.leftMargin: 24; anchors.rightMargin: 20
        height: 46; z: 5; spacing: 12

        Text {
            text: appCtrl.alarmaSilenciada ? "ALARMA SILENCIADA" : "SONIDO SIMULADO ACTIVO (≥ 75 dB)"
            font.pixelSize: 14; font.bold: true; color: appCtrl.alarmaSilenciada ? Tema.textoSuave : Tema.critico
        }
        Item { Layout.fillWidth: true }
        Text { visible: !appCtrl.puedeResolverAlarma; text: "Silencia o actúa para resolver"; font.pixelSize: 13; font.italic: true; color: Tema.textoSuave }

        Rectangle {
            Layout.preferredWidth: 214; Layout.preferredHeight: 46; radius: 14
            color: appCtrl.puedeResolverAlarma ? Tema.accion : Tema.inactivo
            Text { anchors.centerIn: parent; text: "RESOLVER ALARMA →"; font.pixelSize: 15; font.bold: true; color: appCtrl.puedeResolverAlarma ? Tema.sobreOscuro : Tema.textoInactivo }
            MouseArea { anchors.fill: parent; enabled: appCtrl.puedeResolverAlarma; cursorShape: Qt.PointingHandCursor; onClicked: root.resolveClicked() }
        }
    }

    Rectangle {
        id: redFrame
        anchors.fill: parent
        anchors.leftMargin: 56; anchors.rightMargin: 56
        anchors.topMargin: 60; anchors.bottomMargin: 28
        radius: 50; color: Tema.critico

        SequentialAnimation on color {
            running: root.visible && !appCtrl.alarmaSilenciada
            loops: Animation.Infinite
            ColorAnimation { from: Tema.critico; to: Tema.criticoOscuro; duration: 550 }
            ColorAnimation { from: Tema.criticoOscuro; to: Tema.critico; duration: 550 }
        }

        Rectangle {
            anchors.fill: parent; anchors.margins: 24; radius: 32; color: Tema.aviso

            Rectangle {
                anchors.fill: parent; anchors.margins: 20; color: Tema.superficie

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 28; spacing: 14

                    RowLayout {
                        Layout.alignment: Qt.AlignHCenter; spacing: 16
                        Canvas {
                            Layout.preferredWidth: 70; Layout.preferredHeight: 62
                            onPaint: {
                                var ctx = getContext("2d")
                                ctx.clearRect(0, 0, width, height)
                                ctx.fillStyle = Tema.critico; ctx.strokeStyle = Tema.critico
                                ctx.lineJoin = "round"; ctx.lineWidth = 8
                                ctx.beginPath(); ctx.moveTo(width / 2, 7); ctx.lineTo(width - 8, height - 7); ctx.lineTo(8, height - 7); ctx.closePath()
                                ctx.fill(); ctx.stroke()
                            }
                            Text { anchors.centerIn: parent; anchors.verticalCenterOffset: 8; text: "!"; font.pixelSize: 34; font.bold: true; color: Tema.sobreOscuro }
                        }
                        Text { text: root.tituloAlarma; font.pixelSize: 34; font.bold: true; font.italic: true }
                    }

                    Text { Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter; text: root.lineaEstado; font.pixelSize: 21; wrapMode: Text.WordWrap }
                    Text { Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter; text: root.lineaCausa; font.pixelSize: 18; wrapMode: Text.WordWrap }

                    Item { Layout.fillHeight: true }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 20
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 20
                            color: appCtrl.alarmaSilenciada ? Tema.okSuave : Tema.superficie; border.color: appCtrl.alarmaSilenciada ? Tema.ok : Tema.accion; border.width: 2.5
                            Text { anchors.centerIn: parent; color: appCtrl.alarmaSilenciada ? Tema.texto : Tema.accion; text: appCtrl.alarmaSilenciada ? "✓ SILENCIADA" : "RECONOCER Y\nSILENCIAR"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.silenciarAlarma() }
                        }
                        Rectangle {
                            visible: root.mandosHelada
                            Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 20
                            color: appCtrl.alarmaVentanasCerradas ? Tema.okSuave : Tema.accion; border.color: appCtrl.alarmaVentanasCerradas ? Tema.ok : Tema.accion; border.width: 2.5
                            Text { anchors.centerIn: parent; color: appCtrl.alarmaVentanasCerradas ? Tema.texto : Tema.sobreOscuro; text: appCtrl.alarmaVentanasCerradas ? "✓ VENTANAS\nCERRADAS" : "CERRAR\nVENTANAS"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.cerrarVentanasAlarma() }
                        }
                        Rectangle {
                            visible: root.mandosHelada
                            Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 20
                            color: appCtrl.alarmaCalefaccionEncendida ? Tema.okSuave : Tema.accion; border.color: appCtrl.alarmaCalefaccionEncendida ? Tema.ok : Tema.accion; border.width: 2.5
                            Text { anchors.centerIn: parent; color: appCtrl.alarmaCalefaccionEncendida ? Tema.texto : Tema.sobreOscuro; text: appCtrl.alarmaCalefaccionEncendida ? "✓ CALEFACCIÓN\nENCENDIDA" : "ENCENDER\nCALEFACCIÓN"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.encenderCalefaccionAlarma() }
                        }
                    }
                }
            }
        }
    }
}