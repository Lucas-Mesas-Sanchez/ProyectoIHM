import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal notify(string msg)

    property int naveIdx: 2
    property int sectorIdx: 0
    property int valorPropuesto: 18
    property string origenNota: "Nave y sector rellenados desde el Comparador"
    property string filtroEstado: "Todas"
    property bool simularFallo: false
    property string estadoEnvio: "" // "", "ok", "error"

    readonly property var naves: ["Invernadero 1", "Invernadero 2", "Invernadero 3"]
    readonly property var sectores: ["Sector A", "Sector B", "Sector C"]

    property var enviadas: [
        { fecha: "15/11 16:45", lugar: "3 · A", cambio: "Riego 25 → 18 min",  est: "Pendiente",  nota: "aún no la ha abierto nadie" },
        { fecha: "12/11 09:10", lugar: "2",     cambio: "T. mínima 6 → 8°C",  est: "Aplicada",   nota: "Carmen · 12/11 18:02" },
        { fecha: "09/11 12:30", lugar: "1",     cambio: "Mallas a las 12:00", est: "Descartada", nota: "Vicent: «hoy está nublado»" },
        { fecha: "05/11 17:00", lugar: "3 · C", cambio: "Revisar sonda hum.", est: "Aplicada",   nota: "Pablo · 06/11 10:02" }
    ]

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        Text { text: "Recomendaciones"; font.pixelSize: 20; font.bold: true }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 12

            // Formulario izquierda
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 45
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 14; spacing: 9

                    Text { text: "Nueva recomendación"; font.pixelSize: 16; font.bold: true }

                    Rectangle {
                        visible: root.origenNota !== ""
                        Layout.fillWidth: true; Layout.preferredHeight: 26; radius: 6; color: "#EFF6FF"; border.color: "#BFDBFE"
                        Text { anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 8; text: root.origenNota; font.pixelSize: 11; color: "#1E40AF" }
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 8
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F9FAFB"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: root.naves[root.naveIdx] + " ▾"; font.pixelSize: 12 }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.naveIdx = (root.naveIdx + 1) % 3 }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F9FAFB"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: root.sectores[root.sectorIdx] + " ▾"; font.pixelSize: 12 }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sectorIdx = (root.sectorIdx + 1) % 3 }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 8
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: "Duración riego · Actual: 25 min"; font.pixelSize: 12; color: "#374151" }
                        }
                        Rectangle {
                            Layout.preferredWidth: 32; Layout.preferredHeight: 34; radius: 6; color: "#1D4ED8"
                            Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.valorPropuesto = Math.max(10, root.valorPropuesto - 1) }
                        }
                        Text { Layout.preferredWidth: 54; horizontalAlignment: Text.AlignHCenter; text: root.valorPropuesto + " min"; font.pixelSize: 13; font.bold: true }
                        Rectangle {
                            Layout.preferredWidth: 32; Layout.preferredHeight: 34; radius: 6; color: "#1D4ED8"
                            Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.valorPropuesto = Math.min(40, root.valorPropuesto + 1) }
                        }
                    }

                    Text { text: "Límites seguros del cultivo: 10–40 min"; font.pixelSize: 11; color: "#6B7280" }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Motivo (visible en el panel)"; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true }
                        Text { text: motivoEdit.text.length + "/500"; font.pixelSize: 11; color: "#6B7280" }
                    }

                    Rectangle {
                        Layout.fillWidth: true; Layout.fillHeight: true; radius: 6
                        color: "#FFFFFF"; border.color: motivoEdit.activeFocus ? "#1D4ED8" : "#D1D5DB"
                        TextEdit {
                            id: motivoEdit
                            anchors.fill: parent; anchors.margins: 8; wrapMode: TextEdit.Wrap; font.pixelSize: 12
                            text: "El sector A lleva 4 semanas con humedad por encima del rango recomendado y rinde menos que el B. Propongo bajar el riego a 18 min."
                        }
                    }

                    RowLayout {
                        spacing: 8
                        Rectangle {
                            Layout.preferredWidth: 16; Layout.preferredHeight: 16; radius: 3
                            color: root.simularFallo ? "#DC2626" : "#FFFFFF"; border.color: "#9CA3AF"
                            Text { anchors.centerIn: parent; text: root.simularFallo ? "✓" : ""; color: "#FFFFFF"; font.pixelSize: 10; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.simularFallo = !root.simularFallo }
                        }
                        Text { text: "Simular error de envío (CU3 5a)"; font.pixelSize: 11; color: "#6B7280" }
                    }

                    Rectangle {
                        visible: root.estadoEnvio !== ""
                        Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6
                        color: root.estadoEnvio === "ok" ? "#DCFCE7" : "#FEF2F2"
                        border.color: root.estadoEnvio === "ok" ? "#86EFAC" : "#FCA5A5"

                        RowLayout {
                            anchors.fill: parent; anchors.leftMargin: 8; anchors.rightMargin: 8
                            Text {
                                Layout.fillWidth: true; font.pixelSize: 11
                                color: root.estadoEnvio === "ok" ? "#166534" : "#B91C1C"
                                text: root.estadoEnvio === "ok" ? "✓ Enviada · recibida en el panel en 4 s" : "✕ Error de envío. El texto se conserva."
                            }
                            Rectangle {
                                visible: root.estadoEnvio === "error"
                                Layout.preferredWidth: 74; Layout.preferredHeight: 22; radius: 4; color: "#B91C1C"
                                Text { anchors.centerIn: parent; text: "Reintentar"; font.pixelSize: 11; font.bold: true; color: "#FFFFFF" }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        root.simularFallo = false; root.estadoEnvio = "ok"
                                        root.enviadas = [{ fecha: "Ahora", lugar: (root.naveIdx + 1) + " · " + ["A","B","C"][root.sectorIdx], cambio: "Riego 25 → " + root.valorPropuesto + " min", est: "Pendiente", nota: "recibida en el panel" }].concat(root.enviadas)
                                        root.notify("Recomendación enviada al panel")
                                    }
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 8
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6; color: "#1D4ED8"
                            Text { anchors.centerIn: parent; text: "Enviar al panel"; font.pixelSize: 13; font.bold: true; color: "#FFFFFF" }
                            MouseArea {
                                anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    if (root.simularFallo) {
                                        root.estadoEnvio = "error"
                                    } else {
                                        root.estadoEnvio = "ok"
                                        root.enviadas = [{ fecha: "Ahora", lugar: (root.naveIdx + 1) + " · " + ["A","B","C"][root.sectorIdx], cambio: "Riego 25 → " + root.valorPropuesto + " min", est: "Pendiente", nota: "recibida en el panel" }].concat(root.enviadas)
                                        root.notify("Recomendación enviada al panel")
                                    }
                                }
                            }
                        }
                        Rectangle {
                            Layout.preferredWidth: 92; Layout.preferredHeight: 36; radius: 6; color: "#F3F4F6"; border.color: "#D1D5DB"
                            Text { anchors.centerIn: parent; text: "Cancelar"; font.pixelSize: 12 }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { motivoEdit.text = ""; root.estadoEnvio = ""; root.origenNota = "" } }
                        }
                    }
                }
            }

            // Lista derecha
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 55
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 14; spacing: 8

                    RowLayout {
                        Layout.fillWidth: true; spacing: 6
                        Text { text: "Enviadas"; font.pixelSize: 16; font.bold: true; Layout.fillWidth: true }
                        Repeater {
                            model: ["Todas", "Pendiente", "Aplicada", "Descartada"]
                            Rectangle {
                                required property string modelData
                                Layout.preferredHeight: 26; Layout.preferredWidth: fTxt.implicitWidth + 16; radius: 13
                                color: root.filtroEstado === modelData ? "#1D4ED8" : "#F3F4F6"
                                Text { id: fTxt; anchors.centerIn: parent; text: modelData; font.pixelSize: 11; color: root.filtroEstado === modelData ? "#FFFFFF" : "#374151" }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.filtroEstado = modelData }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Enviada"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 90 }
                        Text { text: "Nave/sec."; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 74 }
                        Text { text: "Cambio"; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true }
                        Text { text: "Estado"; font.pixelSize: 12; font.bold: true; Layout.preferredWidth: 155 }
                    }
                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#D1D5DB" }

                    Flickable {
                        id: flick
                        Layout.fillWidth: true; Layout.fillHeight: true
                        contentWidth: width; contentHeight: colEnv.implicitHeight; clip: true
                        ColumnLayout {
                            id: colEnv; width: flick.width; spacing: 6
                            Repeater {
                                model: root.enviadas
                                Rectangle {
                                    required property var modelData
                                    visible: root.filtroEstado === "Todas" || root.filtroEstado === modelData.est
                                    Layout.fillWidth: true; Layout.preferredHeight: 50; radius: 6; color: "#F9FAFB"; border.color: "#E5E7EB"
                                    RowLayout {
                                        anchors.fill: parent; anchors.leftMargin: 8; anchors.rightMargin: 8
                                        Text { text: modelData.fecha; font.pixelSize: 12; Layout.preferredWidth: 86 }
                                        Text { text: modelData.lugar; font.pixelSize: 12; Layout.preferredWidth: 70 }
                                        Text { text: modelData.cambio; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true; elide: Text.ElideRight }
                                        Column {
                                            Layout.preferredWidth: 155
                                            Text { text: modelData.est; font.pixelSize: 12; font.bold: true; color: modelData.est === "Aplicada" ? "#166534" : modelData.est === "Pendiente" ? "#92400E" : "#4B5563" }
                                            Text { text: modelData.nota; font.pixelSize: 10; color: "#6B7280"; width: 150; elide: Text.ElideRight }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}