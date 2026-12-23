import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal notify(string msg)

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 8
            Text { text: "Histórico"; font.pixelSize: 20; font.bold: true }

            Rectangle {
                Layout.preferredWidth: 134; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: officeCtrl.histNavesNames[officeCtrl.histNaveSel] + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.histNaveSel = (officeCtrl.histNaveSel + 1) % 3 }
            }
            Rectangle {
                Layout.preferredWidth: 104; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: officeCtrl.histSectoresNames[officeCtrl.histSectorSel] + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.histSectorSel = (officeCtrl.histSectorSel + 1) % 4 }
            }
            Rectangle {
                Layout.preferredWidth: 180; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: "01/11/2026 → 15/11/2026"; font.pixelSize: 12; color: "#374151" }
            }
            Rectangle {
                Layout.preferredWidth: 96; Layout.preferredHeight: 32; radius: 6; color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Aplicar"; font.pixelSize: 12; font.bold: true; color: "#FFFFFF" }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.notify("Filtros aplicados") }
            }

            Item { Layout.fillWidth: true }

            Rectangle {
                Layout.preferredWidth: 112; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: "Exportar CSV"; font.pixelSize: 12; font.bold: true }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.notify("Exportado historico_inv" + (officeCtrl.histNaveSel + 1) + ".csv") }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Panel izquierdo
            Rectangle {
                Layout.preferredWidth: 200; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 12; spacing: 10
                    Text { text: "Variables"; font.pixelSize: 14; font.bold: true }

                    Repeater {
                        model: [{ lbl: "Temp. int. (°C)", col: "#2563EB" }, { lbl: "Hum. int. (%)", col: "#16A34A" }, { lbl: "Hum. suelo (%)", col: "#D97706" }]
                        RowLayout {
                            required property int index
                            required property var modelData
                            property bool on: index === 0 ? officeCtrl.histVTemp : (index === 1 ? officeCtrl.histVHum : officeCtrl.histVSuelo)
                            spacing: 8
                            Rectangle {
                                Layout.preferredWidth: 18; Layout.preferredHeight: 18; radius: 4
                                color: on ? modelData.col : "#FFFFFF"; border.color: "#9CA3AF"
                                Text { anchors.centerIn: parent; text: on ? "✓" : ""; color: "#FFFFFF"; font.pixelSize: 11; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: officeCtrl.toggleHistVar(index)
                                }
                            }
                            Text { text: modelData.lbl; font.pixelSize: 12 }
                        }
                    }

                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#E5E7EB" }
                    Text { text: "Ver como"; font.pixelSize: 13; font.bold: true }
                    RowLayout {
                        Layout.fillWidth: true; spacing: 6
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 28; radius: 6; color: !officeCtrl.histSoloTabla ? "#1D4ED8" : "#F3F4F6"
                            Text { anchors.centerIn: parent; text: "Gráfica"; font.pixelSize: 12; color: !officeCtrl.histSoloTabla ? "#FFFFFF" : "#111827" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.histSoloTabla = false }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 28; radius: 6; color: officeCtrl.histSoloTabla ? "#1D4ED8" : "#F3F4F6"
                            Text { anchors.centerIn: parent; text: "Tabla"; font.pixelSize: 12; color: officeCtrl.histSoloTabla ? "#FFFFFF" : "#111827" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.histSoloTabla = true }
                        }
                    }
                    Item { Layout.fillHeight: true }
                    Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: "Datos de 3 campañas (2024–2026)"; font.pixelSize: 11; color: "#6B7280" }
                }
            }

            // Derecha: Gráfica declarativa + Tabla
            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

                Rectangle {
                    visible: !officeCtrl.histSoloTabla
                    Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredHeight: 56
                    radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 8

                        // Cabecera con valor leído
                        RowLayout {
                            Layout.fillWidth: true; spacing: 8
                            Text { text: officeCtrl.histNavesNames[officeCtrl.histNaveSel] + " · " + officeCtrl.histSectoresNames[officeCtrl.histSectorSel]; font.pixelSize: 14; font.bold: true }

                            Rectangle {
                                Layout.preferredHeight: 26; Layout.preferredWidth: valTxt.implicitWidth + 16
                                radius: 6; color: "#F8FAFC"; border.color: "#CBD5E1"
                                Text {
                                    id: valTxt; anchors.centerIn: parent; font.pixelSize: 11; color: "#1E293B"
                                    text: officeCtrl.histHoverIdx < 0
                                          ? "Pasa el cursor por una fecha"
                                          : (officeCtrl.histPuntos[officeCtrl.histHoverIdx].esHueco
                                             ? officeCtrl.histPuntos[officeCtrl.histHoverIdx].d + " · Sin datos (hueco)"
                                             : officeCtrl.histPuntos[officeCtrl.histHoverIdx].d + " · Temp: " + officeCtrl.histPuntos[officeCtrl.histHoverIdx].t + "°C · Hum: " + officeCtrl.histPuntos[officeCtrl.histHoverIdx].h + "% · Suelo: " + officeCtrl.histPuntos[officeCtrl.histHoverIdx].s + "%")
                                }
                            }

                            Item { Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: 26; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: "−"; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.ajustarZoomHist(-0.25) }
                            }
                            Rectangle {
                                Layout.preferredWidth: 26; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: "+"; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.ajustarZoomHist(0.25) }
                            }
                            Rectangle {
                                Layout.preferredWidth: 64; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: Math.round(officeCtrl.histZoom * 100) + "%"; font.pixelSize: 11 }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.histZoom = 1.0 }
                            }
                        }

                        // Gráfica de barras por fecha
                        RowLayout {
                            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 6

                            Repeater {
                                model: officeCtrl.histPuntos
                                Rectangle {
                                    required property int index
                                    required property var modelData
                                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 4; clip: true
                                    color: modelData.esHueco ? "#FEF3C7" : (officeCtrl.histHoverIdx === index ? "#F1F5F9" : "transparent")

                                    ColumnLayout {
                                        anchors.fill: parent; anchors.margins: 4; spacing: 4
                                        Item {
                                            Layout.fillWidth: true; Layout.fillHeight: true
                                            Text { visible: modelData.esHueco; anchors.centerIn: parent; text: "Sin\ndatos"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 10; color: "#92400E" }
                                            Row {
                                                visible: !modelData.esHueco
                                                anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 3
                                                Rectangle { visible: officeCtrl.histVTemp;  width: 10; height: parent.parent.height * Math.min(1, (modelData.t * officeCtrl.histZoom) / 90); color: "#2563EB"; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: officeCtrl.histVHum;   width: 10; height: parent.parent.height * Math.min(1, (modelData.h * officeCtrl.histZoom) / 90); color: "#16A34A"; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: officeCtrl.histVSuelo; width: 10; height: parent.parent.height * Math.min(1, (modelData.s * officeCtrl.histZoom) / 90); color: "#D97706"; radius: 2; anchors.bottom: parent.bottom }
                                            }
                                        }
                                        Text { Layout.alignment: Qt.AlignHCenter; text: modelData.d; font.pixelSize: 10; color: "#6B7280" }
                                    }

                                    MouseArea {
                                        anchors.fill: parent; hoverEnabled: true
                                        onEntered: officeCtrl.histHoverIdx = index
                                        onExited: if (officeCtrl.histHoverIdx === index) officeCtrl.histHoverIdx = -1
                                    }
                                }
                            }
                        }
                    }
                }

                // Tabla
                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredHeight: 44
                    radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 4
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Fecha y hora"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 115 }
                            Text { text: "Nave"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 48 }
                            Text { text: "Sector"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 52 }
                            Text { text: "Temp."; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 70 }
                            Text { text: "Hum."; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 70 }
                            Text { text: "Suelo"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 70 }
                            Text { text: "Calidad"; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true }
                        }
                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#D1D5DB" }
                        Repeater {
                            model: officeCtrl.histFilas
                            Rectangle {
                                required property var modelData
                                Layout.fillWidth: true; Layout.preferredHeight: 28; radius: 4
                                color: modelData.hueco ? "#FFFBEB" : "transparent"
                                RowLayout {
                                    anchors.fill: parent
                                    Text { text: modelData.fecha; font.pixelSize: 12; Layout.preferredWidth: 115 }
                                    Text { text: modelData.nave; font.pixelSize: 12; Layout.preferredWidth: 48 }
                                    Text { text: modelData.sec; font.pixelSize: 12; Layout.preferredWidth: 52 }
                                    Text { text: modelData.ti; font.pixelSize: 12; Layout.preferredWidth: 70 }
                                    Text { text: modelData.hi; font.pixelSize: 12; Layout.preferredWidth: 70 }
                                    Text { text: modelData.hs; font.pixelSize: 12; Layout.preferredWidth: 70 }
                                    Text { text: modelData.cal; font.pixelSize: 12; font.bold: modelData.hueco; color: modelData.hueco ? "#92400E" : "#166534"; Layout.fillWidth: true }
                                }
                            }
                        }
                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }
    }
}