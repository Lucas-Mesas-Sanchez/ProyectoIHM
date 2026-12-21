import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#ECECEC"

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
                redFrame.color = "#E02410"
            }
        }
    }

    RowLayout {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        anchors.topMargin: 8; anchors.leftMargin: 24; anchors.rightMargin: 20
        height: 46; z: 5; spacing: 12

        Text {
            text: appCtrl.alarmaSilenciada ? "ALARMA SILENCIADA" : "SONIDO SIMULADO ACTIVO (≥ 75 dB)"
            font.pixelSize: 14; font.bold: true; color: appCtrl.alarmaSilenciada ? "#444444" : "#E02410"
        }
        Item { Layout.fillWidth: true }
        Text { visible: !appCtrl.puedeResolverAlarma; text: "Silencia o actúa para resolver"; font.pixelSize: 13; font.italic: true; color: "#555555" }

        Rectangle {
            Layout.preferredWidth: 214; Layout.preferredHeight: 46; radius: 14
            color: appCtrl.puedeResolverAlarma ? "#1C5CF2" : "#A8B8E0"
            border.color: appCtrl.puedeResolverAlarma ? "#111111" : "#666666"; border.width: 1.5
            Text { anchors.centerIn: parent; text: "RESOLVER ALARMA →"; font.pixelSize: 15; font.bold: true; color: appCtrl.puedeResolverAlarma ? "#FFFFFF" : "#3E4A66" }
            MouseArea { anchors.fill: parent; enabled: appCtrl.puedeResolverAlarma; cursorShape: Qt.PointingHandCursor; onClicked: root.resolveClicked() }
        }
    }

    Rectangle {
        id: redFrame
        anchors.fill: parent
        anchors.leftMargin: 56; anchors.rightMargin: 56
        anchors.topMargin: 60; anchors.bottomMargin: 28
        radius: 50; color: "#E02410"

        SequentialAnimation on color {
            running: root.visible && !appCtrl.alarmaSilenciada
            loops: Animation.Infinite
            ColorAnimation { from: "#E02410"; to: "#B51505"; duration: 550 }
            ColorAnimation { from: "#B51505"; to: "#E02410"; duration: 550 }
        }

        Rectangle {
            anchors.fill: parent; anchors.margins: 24; radius: 32; color: "#FFF200"

            Rectangle {
                anchors.fill: parent; anchors.margins: 20; color: "#FFFFFF"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 28; spacing: 14

                    RowLayout {
                        Layout.alignment: Qt.AlignHCenter; spacing: 16
                        Canvas {
                            Layout.preferredWidth: 70; Layout.preferredHeight: 62
                            onPaint: {
                                var ctx = getContext("2d")
                                ctx.clearRect(0, 0, width, height)
                                ctx.fillStyle = "#E02410"; ctx.strokeStyle = "#E02410"
                                ctx.lineJoin = "round"; ctx.lineWidth = 8
                                ctx.beginPath(); ctx.moveTo(width / 2, 7); ctx.lineTo(width - 8, height - 7); ctx.lineTo(8, height - 7); ctx.closePath()
                                ctx.fill(); ctx.stroke()
                            }
                            Text { anchors.centerIn: parent; anchors.verticalCenterOffset: 8; text: "!"; font.pixelSize: 34; font.bold: true; color: "#FFFFFF" }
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
                            color: appCtrl.alarmaSilenciada ? "#A8A8A8" : "#C6C6C6"; border.color: "#111111"; border.width: 2.5
                            Text { anchors.centerIn: parent; text: appCtrl.alarmaSilenciada ? "✓ SILENCIADA" : "RECONOCER Y\nSILENCIAR"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.silenciarAlarma() }
                        }
                        Rectangle {
                            visible: root.mandosHelada
                            Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 20
                            color: appCtrl.alarmaVentanasCerradas ? "#34C759" : "#FFFFFF"; border.color: "#111111"; border.width: 2.5
                            Text { anchors.centerIn: parent; text: appCtrl.alarmaVentanasCerradas ? "✓ VENTANAS\nCERRADAS" : "CERRAR\nVENTANAS"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.cerrarVentanasAlarma() }
                        }
                        Rectangle {
                            visible: root.mandosHelada
                            Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 20
                            color: appCtrl.alarmaCalefaccionEncendida ? "#34C759" : "#FFFFFF"; border.color: "#111111"; border.width: 2.5
                            Text { anchors.centerIn: parent; text: appCtrl.alarmaCalefaccionEncendida ? "✓ CALEFACCIÓN\nENCENDIDA" : "ENCENDER\nCALEFACCIÓN"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 17; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.encenderCalefaccionAlarma() }
                        }
                    }
                }
            }
        }
    }
}