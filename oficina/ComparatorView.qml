import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal openAlarms()
    signal sendRec(int naveIdx, int sectorIdx)

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 8
            Text { text: "Comparador"; font.pixelSize: 20; font.bold: true }

            Rectangle {
                Layout.preferredWidth: 82; Layout.preferredHeight: 30; radius: 6
                color: !officeCtrl.compModoNaves ? "#1D4ED8" : "#FFFFFF"; border.color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Sectores"; font.pixelSize: 12; color: !officeCtrl.compModoNaves ? "#FFFFFF" : "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.compModoNaves = false }
            }
            Rectangle {
                Layout.preferredWidth: 100; Layout.preferredHeight: 30; radius: 6
                color: officeCtrl.compModoNaves ? "#1D4ED8" : "#FFFFFF"; border.color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Invernaderos"; font.pixelSize: 12; color: officeCtrl.compModoNaves ? "#FFFFFF" : "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.compModoNaves = true }
            }

            Rectangle {
                visible: !officeCtrl.compModoNaves
                Layout.preferredWidth: 128; Layout.preferredHeight: 30; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: "Invernadero " + (officeCtrl.compNaveSel + 1) + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.compNaveSel = (officeCtrl.compNaveSel + 1) % 3 }
            }

            // Chips activables/desactivables para los 3 elementos
            Repeater {
                model: 3
                Rectangle {
                    required property int index
                    property bool on: index === 0 ? officeCtrl.compA0 : (index === 1 ? officeCtrl.compA1 : officeCtrl.compA2)
                    Layout.preferredWidth: 94; Layout.preferredHeight: 30; radius: 15
                    color: on ? officeCtrl.compItems[index].col : "#FFFFFF"; border.color: on ? officeCtrl.compItems[index].col : "#9CA3AF"
                    Text { anchors.centerIn: parent; text: (on ? "✓ " : "+ ") + officeCtrl.compItems[index].nombre; font.pixelSize: 12; color: on ? "#FFFFFF" : "#374151" }
                    MouseArea {
                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                        onClicked: officeCtrl.toggleCompChip(index)
                    }
                }
            }

            Item { Layout.fillWidth: true }

            Rectangle {
                Layout.preferredWidth: 162; Layout.preferredHeight: 30; radius: 6
                color: officeCtrl.compVerTempRad ? "#EFF6FF" : "#FFFFFF"; border.color: officeCtrl.compVerTempRad ? "#1D4ED8" : "#D1D5DB"
                Text { anchors.centerIn: parent; text: (officeCtrl.compVerTempRad ? "✓ " : "") + "Temp. y radiación"; font.pixelSize: 12; color: "#1D4ED8" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.compVerTempRad = !officeCtrl.compVerTempRad }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Izquierda: 3 bloques de barras declarativas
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
                            Rectangle { anchors.left: parent.left; anchors.right: parent.right; y: parent.height * 0.30; height: parent.height * 0.20; color: "#DCFCE7" }

                            RowLayout {
                                anchors.fill: parent; spacing: 8
                                Repeater {
                                    model: officeCtrl.compFechas.length
                                    ColumnLayout {
                                        required property int index
                                        Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                        Item {
                                            Layout.fillWidth: true; Layout.fillHeight: true
                                            Row {
                                                anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 4
                                                Rectangle { visible: officeCtrl.compA0; width: 12; height: parent.parent.height * (officeCtrl.compItems[0].hum[index] / 50); color: officeCtrl.compItems[0].col; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: officeCtrl.compA1; width: 12; height: parent.parent.height * (officeCtrl.compItems[1].hum[index] / 50); color: officeCtrl.compItems[1].col; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: officeCtrl.compA2; width: 12; height: parent.parent.height * (officeCtrl.compItems[2].hum[index] / 50); color: officeCtrl.compItems[2].col; radius: 2; anchors.bottom: parent.bottom }
                                            }
                                        }
                                        Text { Layout.alignment: Qt.AlignHCenter; text: officeCtrl.compFechas[index] + (index === 4 ? " ■" : ""); font.pixelSize: 10; color: index === 4 ? "#DC2626" : "#6B7280" }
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
                                model: officeCtrl.compFechas.length
                                ColumnLayout {
                                    required property int index
                                    Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                    Item {
                                        Layout.fillWidth: true; Layout.fillHeight: true
                                        Row {
                                            anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 4
                                            Rectangle { visible: officeCtrl.compA0; width: 12; height: parent.parent.height * (officeCtrl.compItems[0].riego[index] / 35); color: officeCtrl.compItems[0].col; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { visible: officeCtrl.compA1; width: 12; height: parent.parent.height * (officeCtrl.compItems[1].riego[index] / 35); color: officeCtrl.compItems[1].col; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { visible: officeCtrl.compA2; width: 12; height: parent.parent.height * (officeCtrl.compItems[2].riego[index] / 35); color: officeCtrl.compItems[2].col; radius: 2; anchors.bottom: parent.bottom }
                                        }
                                    }
                                    Text { Layout.alignment: Qt.AlignHCenter; text: officeCtrl.compFechas[index]; font.pixelSize: 10; color: "#6B7280" }
                                }
                            }
                        }
                    }
                }

                // 3. Temperatura y radiación
                Rectangle {
                    visible: officeCtrl.compVerTempRad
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
                                model: officeCtrl.compTempRad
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
                                    Text { Layout.alignment: Qt.AlignHCenter; text: officeCtrl.compFechas[index]; font.pixelSize: 10; color: "#6B7280" }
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
                                    visible: index === 0 ? officeCtrl.compA0 : (index === 1 ? officeCtrl.compA1 : officeCtrl.compA2)
                                    Layout.preferredWidth: 72; spacing: 9
                                    Text { text: officeCtrl.compItems[index].nombre; font.pixelSize: 12; font.bold: true; color: officeCtrl.compItems[index].col }
                                    Text { text: officeCtrl.compItems[index].riegoTot; font.pixelSize: 12 }
                                    Text { text: officeCtrl.compItems[index].humMed; font.pixelSize: 12 }
                                    Text { text: officeCtrl.compItems[index].rango; font.pixelSize: 12; font.bold: true }
                                    Text { text: officeCtrl.compItems[index].cos; font.pixelSize: 12 }
                                    Text { text: officeCtrl.compItems[index].al; font.pixelSize: 12; font.bold: true; color: "#DC2626" }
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
                    Text { anchors.centerIn: parent; text: officeCtrl.compModoNaves ? "Enviar recomendación" : ("Enviar recomendación · Inv. " + (officeCtrl.compNaveSel + 1)); font.pixelSize: 13; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sendRec(officeCtrl.compModoNaves ? (officeCtrl.compA0 ? 0 : officeCtrl.compA1 ? 1 : 2) : officeCtrl.compNaveSel, officeCtrl.compA0 ? 0 : officeCtrl.compA1 ? 1 : 2) }
                }
            }
        }
    }
}