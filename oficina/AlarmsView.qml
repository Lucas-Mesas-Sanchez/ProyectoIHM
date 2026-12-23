import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal notify(string msg)
    signal sendRecFromAlarm(int naveIdx, int sectorIdx)

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 8
            Text { text: "Alarmas e incidencias"; font.pixelSize: 20; font.bold: true }

            Repeater {
                model: ["Todas", "Crítica", "Aviso"]
                Rectangle {
                    required property string modelData
                    Layout.preferredWidth: 74; Layout.preferredHeight: 30; radius: 6
                    color: officeCtrl.alarmFiltroSev === modelData ? "#1D4ED8" : "#FFFFFF"
                    border.color: officeCtrl.alarmFiltroSev === modelData ? "#1D4ED8" : "#D1D5DB"
                    Text { anchors.centerIn: parent; text: modelData; font.pixelSize: 12; color: officeCtrl.alarmFiltroSev === modelData ? "#FFFFFF" : "#111827" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.alarmFiltroSev = modelData }
                }
            }

            Item { Layout.fillWidth: true }
            Text { text: "1 activa · 1 reconocida · 14 resueltas | Medio rec.: 6 min"; font.pixelSize: 12; color: "#4B5563" }

            Rectangle {
                Layout.preferredWidth: 110; Layout.preferredHeight: 30; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: "Exportar CSV"; font.pixelSize: 12; font.bold: true }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.notify("Exportado alarmas_nov2026.csv") }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Tabla
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 62
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 12; spacing: 6
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Inicio"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 92 }
                        Text { text: "Tipo"; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true }
                        Text { text: "Severidad"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 82 }
                        Text { text: "Nave/sec."; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 86 }
                        Text { text: "Reconocida"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 98 }
                        Text { text: "Resuelta"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 68 }
                    }
                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#D1D5DB" }

                    Repeater {
                        model: officeCtrl.alarmIncidencias
                        Rectangle {
                            required property int index
                            required property var modelData
                            visible: officeCtrl.alarmFiltroSev === "Todas" || (officeCtrl.alarmFiltroSev === "Crítica" && modelData.crit) || (officeCtrl.alarmFiltroSev === "Aviso" && !modelData.crit)
                            Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6
                            color: officeCtrl.alarmSelIndex === index ? "#EFF6FF" : "transparent"
                            border.color: officeCtrl.alarmSelIndex === index ? "#93C5FD" : "transparent"

                            RowLayout {
                                anchors.fill: parent; anchors.leftMargin: 6; anchors.rightMargin: 6
                                Text { text: modelData.ini; font.pixelSize: 12; Layout.preferredWidth: 92 }
                                Text { text: modelData.tipo; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true; elide: Text.ElideRight }
                                Text { text: modelData.sev; font.pixelSize: 12; font.bold: true; color: modelData.crit ? "#B91C1C" : "#B45309"; Layout.preferredWidth: 82 }
                                Text { text: modelData.lug; font.pixelSize: 12; Layout.preferredWidth: 86 }
                                Text { text: modelData.rec; font.pixelSize: 12; Layout.preferredWidth: 98 }
                                Text { text: modelData.res; font.pixelSize: 12; font.bold: modelData.res === "Activa"; color: modelData.res === "Activa" ? "#B91C1C" : "#111827"; Layout.preferredWidth: 68 }
                            }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.alarmSelIndex = index }
                        }
                    }
                    Item { Layout.fillHeight: true }
                }
            }

            // Detalle lateral
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 38
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 14; spacing: 10

                    RowLayout {
                        Layout.fillWidth: true
                        Column {
                            Layout.fillWidth: true
                            Text { text: officeCtrl.alarmActual.tipo; font.pixelSize: 17; font.bold: true }
                            Text { text: "Invernadero " + officeCtrl.alarmActual.lug; font.pixelSize: 12; color: "#6B7280" }
                        }
                        Rectangle {
                            Layout.preferredWidth: 92; Layout.preferredHeight: 24; radius: 6
                            color: officeCtrl.alarmActual.crit ? "#FEE2E2" : "#FEF3C7"
                            Text { anchors.centerIn: parent; text: officeCtrl.alarmActual.sev; font.pixelSize: 11; font.bold: true; color: officeCtrl.alarmActual.crit ? "#991B1B" : "#92400E" }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true; columns: 3; rowSpacing: 2
                        Text { text: "Inicio"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: "Reconocida"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: "Resuelta"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: officeCtrl.alarmActual.ini; font.pixelSize: 12; font.bold: true }
                        Text { text: officeCtrl.alarmActual.rec; font.pixelSize: 12; font.bold: true }
                        Text { text: officeCtrl.alarmActual.res; font.pixelSize: 12; font.bold: true }
                    }

                    Text { text: officeCtrl.alarmActual.tiempos; font.pixelSize: 12; font.bold: true; color: "#1D4ED8" }

                    // Evolución temperatura con barras + línea de umbral 3°C
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 104; radius: 6; color: "#F9FAFB"; border.color: "#E5E7EB"
                        Item {
                            anchors.fill: parent; anchors.margins: 8
                            Rectangle { anchors.left: parent.left; anchors.right: parent.right; y: (parent.height - 16) * 0.5; height: 1; color: "#16A34A" }
                            Text { anchors.right: parent.right; y: (parent.height - 16) * 0.5 - 13; text: "umbral 3°C"; font.pixelSize: 10; color: "#16A34A" }

                            RowLayout {
                                anchors.fill: parent; spacing: 6
                                Repeater {
                                    model: officeCtrl.alarmCurvaTemp
                                    ColumnLayout {
                                        required property var modelData
                                        Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2
                                        Item {
                                            Layout.fillWidth: true; Layout.fillHeight: true
                                            Rectangle {
                                                width: 14; height: parent.height * (modelData.v / 6.0)
                                                anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter
                                                radius: 2; color: modelData.v < 3.0 ? "#DC2626" : "#64748B"
                                            }
                                        }
                                        Text { Layout.alignment: Qt.AlignHCenter; text: modelData.h; font.pixelSize: 9; color: "#6B7280" }
                                    }
                                }
                            }
                        }
                    }

                    Text { text: "Causa"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                    Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: officeCtrl.alarmActual.causa; font.pixelSize: 12 }

                    Text { text: "Acciones registradas"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                    Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: officeCtrl.alarmActual.acc; font.pixelSize: 12 }

                    Item { Layout.fillHeight: true }

                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6; color: "#1D4ED8"
                        Text { anchors.centerIn: parent; text: "Enviar recomendación sobre esta incidencia"; font.pixelSize: 12; font.bold: true; color: "#FFFFFF" }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sendRecFromAlarm(officeCtrl.alarmActual.n, officeCtrl.alarmActual.s) }
                    }
                }
            }
        }
    }
}