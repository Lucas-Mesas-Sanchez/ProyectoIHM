import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal openHistory(int naveIndex)
    signal openComparator(int naveIndex)
    signal openAlarms()
    signal openNewRec()

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 10
            Text { text: "Estado de las naves"; font.pixelSize: 20; font.bold: true }
            Text { text: "Actualizado · " + officeCtrl.horaActualizacion; font.pixelSize: 12; color: "#6B7280" }
            Item { Layout.fillWidth: true }
            Rectangle {
                Layout.preferredHeight: 30; Layout.preferredWidth: extTxt.implicitWidth + 20
                radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { id: extTxt; anchors.centerIn: parent; text: officeCtrl.exteriorTexto; font.pixelSize: 12 }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Izquierda: 3 naves + barras 24h
            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 72; spacing: 12

                RowLayout {
                    Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredHeight: 65; spacing: 12

                    Repeater {
                        model: officeCtrl.naves
                        Rectangle {
                            required property int index
                            required property var modelData
                            Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"
                            border.color: modelData.crit ? "#DC2626" : modelData.aviso ? "#D97706" : "#D1D5DB"
                            border.width: modelData.aviso ? 2 : 1

                            ColumnLayout {
                                anchors.fill: parent; anchors.margins: 12; spacing: 7

                                RowLayout {
                                    Text { text: modelData.nombre; font.pixelSize: 15; font.bold: true }
                                    Text { text: modelData.cultivo; font.pixelSize: 12; color: "#6B7280" }
                                }

                                Rectangle {
                                    Layout.fillWidth: true; Layout.preferredHeight: 24; radius: 4
                                    color: modelData.crit ? "#FEE2E2" : modelData.aviso ? "#FEF3C7" : "#DCFCE7"
                                    Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 8; text: modelData.estado; font.pixelSize: 12; font.bold: true; color: modelData.crit ? "#991B1B" : modelData.aviso ? "#92400E" : "#166534" }
                                }

                                RowLayout {
                                    spacing: 18
                                    Column { Text { text: "Temp. int."; font.pixelSize: 11; color: "#6B7280" } Text { text: modelData.temp; font.pixelSize: 21; font.bold: true } }
                                    Column { Text { text: "Hum. int."; font.pixelSize: 11; color: "#6B7280" } Text { text: modelData.hum; font.pixelSize: 21; font.bold: true } }
                                }

                                Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#E5E7EB" }

                                GridLayout {
                                    Layout.fillWidth: true; columns: 2; rowSpacing: 4
                                    Text { text: "Ventanas"; font.pixelSize: 12; color: "#6B7280"; Layout.fillWidth: true }
                                    Text { text: modelData.vent; font.pixelSize: 12 }
                                    Text { text: "Calefacción"; font.pixelSize: 12; color: "#6B7280"; Layout.fillWidth: true }
                                    Row {
                                        spacing: 6
                                        Text { text: modelData.calef; font.pixelSize: 12; font.bold: modelData.manual }
                                        Rectangle {
                                            visible: modelData.manual; width: 54; height: 17; radius: 4; color: "#F59E0B"
                                            Text { anchors.centerIn: parent; text: "MANUAL"; font.pixelSize: 10; font.bold: true }
                                        }
                                    }
                                    Text { text: "Mallas"; font.pixelSize: 12; color: "#6B7280"; Layout.fillWidth: true }
                                    Text { text: modelData.mallas; font.pixelSize: 12 }
                                }

                                Text { text: "Humedad del suelo"; font.pixelSize: 11; font.bold: true; color: "#4B5563" }

                                RowLayout {
                                    Layout.fillWidth: true; spacing: 6
                                    Repeater {
                                        model: modelData.sec
                                        Rectangle {
                                            required property var modelData
                                            Layout.fillWidth: true; Layout.preferredHeight: 40; radius: 6
                                            color: modelData.al ? "#FEF3C7" : "#F3F4F6"
                                            border.color: modelData.al ? "#D97706" : "#E5E7EB"
                                            Column {
                                                anchors.centerIn: parent
                                                Text { anchors.horizontalCenter: parent.horizontalCenter; text: "Sector " + modelData.s; font.pixelSize: 10; color: "#4B5563" }
                                                Text { anchors.horizontalCenter: parent.horizontalCenter; text: modelData.v; font.pixelSize: 12; font.bold: true; color: modelData.al ? "#92400E" : "#111827" }
                                            }
                                        }
                                    }
                                }

                                Item { Layout.fillHeight: true }

                                RowLayout {
                                    Layout.fillWidth: true; spacing: 8
                                    Rectangle {
                                        Layout.fillWidth: true; Layout.preferredHeight: 30; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                                        Text { anchors.centerIn: parent; text: "Ver histórico"; font.pixelSize: 12 }
                                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openHistory(index) }
                                    }
                                    Rectangle {
                                        Layout.fillWidth: true; Layout.preferredHeight: 30; radius: 6; color: "#EFF6FF"; border.color: "#BFDBFE"
                                        Text { anchors.centerIn: parent; text: "Comparar"; font.pixelSize: 12; font.bold: true; color: "#1D4ED8" }
                                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openComparator(index) }
                                    }
                                }
                            }
                        }
                    }
                }

                // Gráfica 24h con barras declarativas (sin Canvas)
                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredHeight: 35
                    radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 6
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Temperatura interior últimas 24 h (°C)"; font.pixelSize: 13; font.bold: true }
                            Item { Layout.fillWidth: true }
                            Text { text: "■ Inv. 1"; font.pixelSize: 11; color: "#2563EB" }
                            Text { text: "■ Inv. 2"; font.pixelSize: 11; color: "#D97706" }
                            Text { text: "■ Inv. 3"; font.pixelSize: 11; color: "#16A34A" }
                        }

                        RowLayout {
                            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 10
                            Repeater {
                                model: officeCtrl.temp24h
                                ColumnLayout {
                                    required property var modelData
                                    Layout.fillWidth: true; Layout.fillHeight: true; spacing: 2

                                    Item {
                                        Layout.fillWidth: true; Layout.fillHeight: true
                                        Row {
                                            anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 3
                                            Rectangle { width: 12; height: parent.parent.height * (modelData.t1 / 25); color: "#2563EB"; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { width: 12; height: parent.parent.height * (modelData.t2 / 25); color: "#D97706"; radius: 2; anchors.bottom: parent.bottom }
                                            Rectangle { width: 12; height: parent.parent.height * (modelData.t3 / 25); color: "#16A34A"; radius: 2; anchors.bottom: parent.bottom }
                                        }
                                    }
                                    Text { Layout.alignment: Qt.AlignHCenter; text: modelData.h; font.pixelSize: 11; color: "#6B7280" }
                                }
                            }
                        }
                    }
                }
            }

            // Derecha: Incidencias + Recomendaciones
            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 28; spacing: 12

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 8
                        Text { text: "Incidencias activas (" + officeCtrl.incidenciasActivas.length + ")"; font.pixelSize: 15; font.bold: true }
                        Text { visible: officeCtrl.incidenciasActivas.length === 0; text: "● Sin incidencias activas"; font.pixelSize: 12; color: "#166534" }

                        Repeater {
                            model: officeCtrl.incidenciasActivas
                            Rectangle {
                                required property var modelData
                                Layout.fillWidth: true; Layout.preferredHeight: 74; radius: 6
                                color: modelData.crit ? "#FEF2F2" : "#FFFBEB"
                                border.color: modelData.crit ? "#FCA5A5" : "#FCD34D"
                                Column {
                                    anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10; spacing: 2
                                    Text { text: modelData.sev + " · " + modelData.titulo; font.pixelSize: 12; font.bold: true; color: modelData.crit ? "#991B1B" : "#92400E" }
                                    Text { text: modelData.lugar; font.pixelSize: 12 }
                                    Text { text: modelData.info; font.pixelSize: 11; color: "#4B5563" }
                                }
                            }
                        }

                        Item { Layout.fillHeight: true }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 32; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: "Ver todas las alarmas →"; font.pixelSize: 12; font.bold: true; color: "#1D4ED8" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openAlarms() }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"
                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 8
                        Text { text: "Recomendaciones enviadas"; font.pixelSize: 15; font.bold: true }

                        Repeater {
                            model: officeCtrl.recsResumen
                            Rectangle {
                                required property var modelData
                                Layout.fillWidth: true; Layout.preferredHeight: 54; radius: 6; color: "#F9FAFB"; border.color: "#E5E7EB"
                                ColumnLayout {
                                    anchors.fill: parent; anchors.margins: 8; spacing: 2
                                    RowLayout {
                                        Text { text: modelData.txt; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true; elide: Text.ElideRight }
                                        Rectangle {
                                            Layout.preferredHeight: 19; Layout.preferredWidth: eTxt.implicitWidth + 10; radius: 4; color: modelData.bg
                                            Text { id: eTxt; anchors.centerIn: parent; text: modelData.est; font.pixelSize: 10; font.bold: true; color: modelData.fg }
                                        }
                                    }
                                    Text { text: modelData.lugar; font.pixelSize: 11; color: "#6B7280" }
                                }
                            }
                        }

                        Item { Layout.fillHeight: true }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 32; radius: 6; color: "#1D4ED8"
                            Text { anchors.centerIn: parent; text: "+ Nueva recomendación"; font.pixelSize: 12; font.bold: true; color: "#FFFFFF" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openNewRec() }
                        }
                    }
                }
            }
        }
    }
}