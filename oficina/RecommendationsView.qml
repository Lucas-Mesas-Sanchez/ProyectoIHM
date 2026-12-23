import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true
            Text { text: "Recomendaciones al operador"; font.pixelSize: 20; font.bold: true }
            Item { Layout.fillWidth: true }
            Text { text: "Solo el operador del invernadero puede aplicar o descartar"; font.pixelSize: 12; color: "#6B7280" }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 14

            // Izquierda: formulario
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 50
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 16; spacing: 10

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Nueva recomendación"; font.pixelSize: 16; font.bold: true }
                        Item { Layout.fillWidth: true }
                        Rectangle {
                            visible: officeCtrl.recOrigenNota !== ""
                            Layout.preferredHeight: 22; Layout.preferredWidth: oTxt.implicitWidth + 14; radius: 11; color: "#EFF6FF"
                            Text { id: oTxt; anchors.centerIn: parent; text: officeCtrl.recOrigenNota; font.pixelSize: 11; color: "#1D4ED8" }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 10
                        ColumnLayout {
                            Layout.fillWidth: true; spacing: 4
                            Text { text: "Nave *"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                            Rectangle {
                                Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F9FAFB"; border.color: "#D1D5DB"
                                Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10; text: officeCtrl.recNavesNames[officeCtrl.recNaveIdx] + " ▾"; font.pixelSize: 13 }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.recNaveIdx = (officeCtrl.recNaveIdx + 1) % 3 }
                            }
                        }
                        ColumnLayout {
                            Layout.fillWidth: true; spacing: 4
                            Text { text: "Sector"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                            Rectangle {
                                Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F9FAFB"; border.color: "#D1D5DB"
                                Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10; text: officeCtrl.recSectoresNames[officeCtrl.recSectorIdx] + " ▾"; font.pixelSize: 13 }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.recSectorIdx = (officeCtrl.recSectorIdx + 1) % 3 }
                            }
                        }
                    }

                    Text { text: "Ajuste recomendado *"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                    RowLayout {
                        Layout.fillWidth: true; spacing: 8
                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F9FAFB"; border.color: "#D1D5DB"; Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10; text: "Duración riego (min)"; font.pixelSize: 13 } }
                        Rectangle { Layout.preferredWidth: 74; Layout.preferredHeight: 34; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"; Text { anchors.centerIn: parent; text: "Act: 25"; font.pixelSize: 12; color: "#4B5563" } }
                        Rectangle {
                            Layout.preferredWidth: 112; Layout.preferredHeight: 34; radius: 6; color: "#FFFFFF"; border.color: "#9CA3AF"
                            RowLayout {
                                anchors.fill: parent; anchors.margins: 4
                                Rectangle { Layout.preferredWidth: 24; Layout.fillHeight: true; radius: 4; color: "#E5E7EB"; Text { anchors.centerIn: parent; text: "−"; font.bold: true } MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: if (officeCtrl.recValorPropuesto > 10) officeCtrl.recValorPropuesto-- } }
                                Text { Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter; text: officeCtrl.recValorPropuesto; font.pixelSize: 13; font.bold: true }
                                Rectangle { Layout.preferredWidth: 24; Layout.fillHeight: true; radius: 4; color: "#E5E7EB"; Text { anchors.centerIn: parent; text: "+"; font.bold: true } MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: if (officeCtrl.recValorPropuesto < 40) officeCtrl.recValorPropuesto++ } }
                            }
                        }
                    }

                    Text { text: "Motivo *"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 82; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                        TextEdit {
                            id: motivoIn
                            anchors.fill: parent; anchors.margins: 10; wrapMode: TextEdit.WordWrap; font.pixelSize: 13
                            text: "Humedad media 40%, por encima del máximo recomendado (35%). Proponemos bajar el riego a 18 min."
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 8
                        Rectangle {
                            Layout.preferredWidth: 18; Layout.preferredHeight: 18; radius: 4
                            color: officeCtrl.recSimularFallo ? "#DC2626" : "#FFFFFF"; border.color: "#9CA3AF"
                            Text { anchors.centerIn: parent; text: officeCtrl.recSimularFallo ? "✓" : ""; color: "#FFFFFF"; font.pixelSize: 11; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.recSimularFallo = !officeCtrl.recSimularFallo }
                        }
                        Text { text: "Simular error de envío"; font.pixelSize: 12; color: "#4B5563" }
                    }

                    Rectangle {
                        visible: officeCtrl.recEstadoEnvio === "ok"
                        Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6; color: "#DCFCE7"; border.color: "#86EFAC"
                        Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10; text: "● Enviada al panel. Pendiente de revisión por el operador."; font.pixelSize: 12; font.bold: true; color: "#166534" }
                    }

                    Rectangle {
                        visible: officeCtrl.recEstadoEnvio === "error"
                        Layout.fillWidth: true; Layout.preferredHeight: 40; radius: 6; color: "#FEF2F2"; border.color: "#FCA5A5"
                        RowLayout {
                            anchors.fill: parent; anchors.leftMargin: 10; anchors.rightMargin: 8
                            Text { Layout.fillWidth: true; text: "✕ No se pudo enviar; tu texto se conserva."; font.pixelSize: 12; color: "#991B1B" }
                            Rectangle {
                                Layout.preferredWidth: 82; Layout.preferredHeight: 26; radius: 5; color: "#DC2626"
                                Text { anchors.centerIn: parent; text: "Reintentar"; font.pixelSize: 11; font.bold: true; color: "#FFFFFF" }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: officeCtrl.enviarRecomendacion(true)
                                }
                            }
                        }
                    }

                    Item { Layout.fillHeight: true }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 10
                        Rectangle {
                            Layout.preferredWidth: 104; Layout.preferredHeight: 38; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: "Cancelar"; font.pixelSize: 13 }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.cancelarRecomendacion() }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 38; radius: 6; color: "#1D4ED8"
                            Text { anchors.centerIn: parent; text: "Enviar recomendación"; font.pixelSize: 13; font.bold: true; color: "#FFFFFF" }
                            MouseArea {
                                anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                onClicked: officeCtrl.enviarRecomendacion(false)
                            }
                        }
                    }
                }
            }

            // Derecha: lista de enviadas
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 50
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 16; spacing: 10
                    RowLayout {
                        Layout.fillWidth: true; spacing: 6
                        Text { text: "Enviadas"; font.pixelSize: 16; font.bold: true }
                        Item { Layout.fillWidth: true }
                        Repeater {
                            model: ["Todas", "Pendiente", "Aplicada", "Descartada"]
                            Rectangle {
                                required property string modelData
                                Layout.preferredHeight: 24; Layout.preferredWidth: fTxt.implicitWidth + 14; radius: 12
                                color: officeCtrl.recFiltroEstado === modelData ? "#1D4ED8" : "#F3F4F6"
                                Text { id: fTxt; anchors.centerIn: parent; text: modelData; font.pixelSize: 11; color: officeCtrl.recFiltroEstado === modelData ? "#FFFFFF" : "#374151" }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: officeCtrl.recFiltroEstado = modelData }
                            }
                        }
                    }

                    Repeater {
                        model: officeCtrl.recEnviadas
                        Rectangle {
                            required property var modelData
                            visible: officeCtrl.recFiltroEstado === "Todas" || officeCtrl.recFiltroEstado === modelData.est
                            Layout.fillWidth: true; Layout.preferredHeight: modelData.mot !== "" ? 86 : 68; radius: 8
                            color: "#F9FAFB"; border.color: "#E5E7EB"

                            ColumnLayout {
                                anchors.fill: parent; anchors.margins: 10; spacing: 3
                                RowLayout {
                                    Text { text: modelData.tit; font.pixelSize: 13; font.bold: true; Layout.fillWidth: true }
                                    Rectangle {
                                        Layout.preferredHeight: 20; Layout.preferredWidth: sTxt.implicitWidth + 12; radius: 5
                                        color: modelData.est === "Aplicada" ? "#DCFCE7" : (modelData.est === "Pendiente" ? "#FEF3C7" : "#F3F4F6")
                                        Text { id: sTxt; anchors.centerIn: parent; text: modelData.est; font.pixelSize: 11; font.bold: true; color: modelData.est === "Aplicada" ? "#166534" : (modelData.est === "Pendiente" ? "#92400E" : "#4B5563") }
                                    }
                                }
                                Text { text: modelData.lug + " · " + modelData.por; font.pixelSize: 11; color: "#6B7280" }
                                Text { visible: modelData.mot !== ""; text: modelData.mot; font.pixelSize: 11; color: "#374151"; font.italic: true }
                            }
                        }
                    }
                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
}