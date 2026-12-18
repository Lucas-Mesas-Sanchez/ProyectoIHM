import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal openAlarms()
    signal sendRec(int naveIdx, int sectorIdx)

    property bool modoNaves: false // false = Sectores, true = Invernaderos
    property int naveSel: 2
    property bool a0: true
    property bool a1: true
    property bool a2: false
    property bool verTempRad: true

    readonly property var fechas: ["18/10", "23/10", "28/10", "02/11", "08/11", "15/11"]
    readonly property var tempRad: [{ t: 18, r: 14 }, { t: 21, r: 19 }, { t: 17, r: 12 }, { t: 16, r: 11 }, { t: 20, r: 17 }, { t: 19, r: 15 }]

    readonly property var items: modoNaves ? [
        { nombre: "Inv. 1",   col: "#2563EB", hum: [34,35,33,36,35,34], riego: [20,21,20,22,20,20], riegoTot: "560 min", humMed: "34%", rango: "92%", cos: "4,2 kg/m²", al: "1" },
        { nombre: "Inv. 2",   col: "#16A34A", hum: [24,23,22,24,22,23], riego: [16,15,17,15,16,16], riegoTot: "438 min", humMed: "23%", rango: "54%", cos: "3,4 kg/m²", al: "2" },
        { nombre: "Inv. 3",   col: "#D97706", hum: [38,40,41,42,41,40], riego: [25,26,25,27,25,25], riegoTot: "712 min", humMed: "40%", rango: "44%", cos: "3,6 kg/m²", al: "3" }
    ] : [
        { nombre: "Sector A", col: "#2563EB", hum: [38,41,43,44,46,40], riego: [26,28,25,30,26,27], riegoTot: "742 min", humMed: "40%", rango: "38%", cos: "3,1 kg/m²", al: "2" },
        { nombre: "Sector B", col: "#16A34A", hum: [30,31,32,31,33,30], riego: [18,18,17,18,17,18], riegoTot: "496 min", humMed: "31%", rango: "86%", cos: "4,0 kg/m²", al: "0" },
        { nombre: "Sector C", col: "#D97706", hum: [33,34,32,35,34,32], riego: [21,20,22,20,22,20], riegoTot: "540 min", humMed: "33%", rango: "78%", cos: "3,7 kg/m²", al: "1" }
    ]

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 8
            Text { text: "Comparador"; font.pixelSize: 20; font.bold: true }

            Rectangle {
                Layout.preferredWidth: 82; Layout.preferredHeight: 30; radius: 6
                color: !root.modoNaves ? "#1D4ED8" : "#FFFFFF"; border.color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Sectores"; font.pixelSize: 12; color: !root.modoNaves ? "#FFFFFF" : "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.modoNaves = false }
            }
            Rectangle {
                Layout.preferredWidth: 100; Layout.preferredHeight: 30; radius: 6
                color: root.modoNaves ? "#1D4ED8" : "#FFFFFF"; border.color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Invernaderos"; font.pixelSize: 12; color: root.modoNaves ? "#FFFFFF" : "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.modoNaves = true }
            }

            Rectangle {
                visible: !root.modoNaves
                Layout.preferredWidth: 128; Layout.preferredHeight: 30; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: "Invernadero " + (root.naveSel + 1) + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.naveSel = (root.naveSel + 1) % 3 }
            }

            // Chips activables/desactivables para los 3 elementos
            Repeater {
                model: 3
                Rectangle {
                    required property int index
                    property bool on: index === 0 ? root.a0 : (index === 1 ? root.a1 : root.a2)
                    Layout.preferredWidth: 94; Layout.preferredHeight: 30; radius: 15
                    color: on ? root.items[index].col : "#FFFFFF"; border.color: on ? root.items[index].col : "#9CA3AF"
                    Text { anchors.centerIn: parent; text: (on ? "✓ " : "+ ") + root.items[index].nombre; font.pixelSize: 12; color: on ? "#FFFFFF" : "#374151" }
                    MouseArea {
                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                        onClicked: { if (index === 0) root.a0 = !root.a0; else if (index === 1) root.a1 = !root.a1; else root.a2 = !root.a2 }
                    }
                }
            }

            Item { Layout.fillWidth: true }

            Rectangle {
                Layout.preferredWidth: 162; Layout.preferredHeight: 30; radius: 6
                color: root.verTempRad ? "#EFF6FF" : "#FFFFFF"; border.color: root.verTempRad ? "#1D4ED8" : "#D1D5DB"
                Text { anchors.centerIn: parent; text: (root.verTempRad ? "✓ " : "") + "Temp. y radiación"; font.pixelSize: 12; color: "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.verTempRad = !root.verTempRad }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Izquierda: 3 bloques de barras declarativas (sin Canvas)
            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 64; spacing: 10

                // 1. Humedad del suelo + franja verde recomendada (25-35%)
                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 6
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Humedad del suelo (%)"; font.pixelSize: 13; font.bold: true }
                            Item { Layout.fillWidth: true }
                            Text { text: "■ Recomendado 25–35%  |  ■ 08/11 Bomba averiada"; font.pixelSize: 11; color: "#4B5563" }
                        }

                        Item {
                            Layout.fillWidth: true; Layout.fillHeight: true
                            // Franja recomendada 25-35% sobre escala 0-50
                            Rectangle { anchors.left: parent.left; anchors.right: parent.right; y: parent.height * 0.30; height: parent.height * 0.20; color: "#DCFCE7" }

                            RowLayout {
                                anchors.fill: parent; spacing: 8
                                Repeater {
                                    model: root.fechas.length
                                    ColumnLayout {
                                        required property int index
                                        Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                        Item {
                                            Layout.fillWidth: true; Layout.fillHeight: true
                                            Row {
                                                anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 4
                                                Rectangle { visible: root.a0; width: 12; height: parent.parent.height * (root.items[0].hum[index] / 50); color: root.items[0].col; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: root.a1; width: 12; height: parent.parent.height * (root.items[1].hum[index] / 50); color: root.items[1].col; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: root.a2; width: 12; height: parent.parent.height * (root.items[2].hum[index] / 50); color: root.items[2].col; radius: 2; anchors.bottom: parent.bottom }
                                            }
                                        }
                                        Text { Layout.alignment: Qt.AlignHCenter; text: root.fechas[index] + (index === 4 ? " ■" : ""); font.pixelSize: 10; color: index === 4 ? "#DC2626" : "#6B7280" }
                                    }
                                }
                            }
                        }
                    }
                }

                // 2. Riegos diarios
                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 6
                        Text { text: "Riegos realizados (min/día)"; font.pixelSize: 13; font.bold: true }
                        RowLayout {
                            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 8
                            Repeater {
                                model: root.fechas.length
                                ColumnLayout {
                                    required property int index
                                    Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                    Item {
                                        Layout.fillWidth: true; Layout.fillHeight: true
                                        Row {
                                            anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 4
                                            Rectangle { visible: root.a0; width: 12; height: parent.parent.height * (root.items[0].riego[index] / 35); color: root.items[0].col; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { visible: root.a1; width: 12; height: parent.parent.height * (root.items[1].riego[index] / 35); color: root.items[1].col; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { visible: root.a2; width: 12; height: parent.parent.height * (root.items[2].riego[index] / 35); color: root.items[2].col; radius: 2; anchors.bottom: parent.bottom }
                                        }
                                    }
                                    Text { Layout.alignment: Qt.AlignHCenter; text: root.fechas[index]; font.pixelSize: 10; color: "#6B7280" }
                                }
                            }
                        }
                    }
                }

                // 3. Temperatura y radiación
                Rectangle {
                    visible: root.verTempRad
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 6
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Temperatura (°C) y radiación (×20 W/m²)"; font.pixelSize: 13; font.bold: true }
                            Item { Layout.fillWidth: true }
                            Text { text: "■ Temp.  ■ Rad."; font.pixelSize: 11; color: "#4B5563" }
                        }
                        RowLayout {
                            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 8
                            Repeater {
                                model: root.tempRad
                                ColumnLayout {
                                    required property int index
                                    required property var modelData
                                    Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                    Item {
                                        Layout.fillWidth: true; Layout.fillHeight: true
                                        Row {
                                            anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 4
                                            Rectangle { width: 12; height: parent.parent.height * (modelData.t / 25); color: "#EF4444"; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { width: 12; height: parent.parent.height * (modelData.r / 25); color: "#F59E0B"; radius: 2; anchors.bottom: parent.bottom }
                                        }
                                    }
                                    Text { Layout.alignment: Qt.AlignHCenter; text: root.fechas[index]; font.pixelSize: 10; color: "#6B7280" }
                                }
                            }
                        }
                    }
                }
            }

            // Derecha: Métricas + Alarma + Botón recomendación
            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 36; spacing: 12

                Rectangle {
                    Layout.fillWidth: true; Layout.preferredHeight: 235; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 8
                        Text { text: "Métricas del periodo"; font.pixelSize: 15; font.bold: true }

                        RowLayout {
                            Layout.fillWidth: true; spacing: 8
                            ColumnLayout {
                                Layout.fillWidth: true; spacing: 9
                                Text { text: "Indicador"; font.pixelSize: 12; font.bold: true; color: "#6B7280" }
                                Text { text: "Riego total"; font.pixelSize: 12 }
                                Text { text: "Humedad media"; font.pixelSize: 12 }
                                Text { text: "Tiempo en rango"; font.pixelSize: 12 }
                                Text { text: "Cosecha"; font.pixelSize: 12 }
                                Text { text: "Alarmas"; font.pixelSize: 12 }
                            }
                            Repeater {
                                model: 3
                                ColumnLayout {
                                    required property int index
                                    visible: index === 0 ? root.a0 : (index === 1 ? root.a1 : root.a2)
                                    Layout.preferredWidth: 72; spacing: 9
                                    Text { text: root.items[index].nombre; font.pixelSize: 12; font.bold: true; color: root.items[index].col }
                                    Text { text: root.items[index].riegoTot; font.pixelSize: 12 }
                                    Text { text: root.items[index].humMed; font.pixelSize: 12 }
                                    Text { text: root.items[index].rango; font.pixelSize: 12; font.bold: true }
                                    Text { text: root.items[index].cos; font.pixelSize: 12 }
                                    Text { text: root.items[index].al; font.pixelSize: 12; font.bold: true; color: "#DC2626" }
                                }
                            }
                        }
                        Item { Layout.fillHeight: true }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 6
                        Text { text: "Alarma seleccionada"; font.pixelSize: 14; font.bold: true }
                        Text { text: "■ Bomba averiada · 08/11 03:10"; font.pixelSize: 13; font.bold: true; color: "#B91C1C" }
                        Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: "Resuelta en 42 min. Causa: motor bloqueado; riego manual al día siguiente."; font.pixelSize: 12; color: "#4B5563" }
                        Item { Layout.fillHeight: true }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 32; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: "Ver en Alarmas →"; font.pixelSize: 12; font.bold: true; color: "#1D4ED8" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openAlarms() }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; Layout.preferredHeight: 44; radius: 8; color: "#1D4ED8"
                    Text { anchors.centerIn: parent; text: root.modoNaves ? "Enviar recomendación" : ("Enviar recomendación · Inv. " + (root.naveSel + 1)); font.pixelSize: 13; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sendRec(root.modoNaves ? (root.a0 ? 0 : root.a1 ? 1 : 2) : root.naveSel, root.a0 ? 0 : root.a1 ? 1 : 2) }
                }
            }
        }
    }
}