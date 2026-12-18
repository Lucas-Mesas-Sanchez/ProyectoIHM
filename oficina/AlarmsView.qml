import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal notify(string msg)
    signal sendRecFromAlarm(int naveIdx, int sectorIdx)

    property string filtroSev: "Todas"
    property int selIndex: 2

    readonly property var incidencias: [
        { ini: "15/11 16:31", tipo: "Bomba averiada",      sev: "■ Crítica", crit: true,  lug: "1 · bomba 2", n: 0, s: 0, rec: "—",            res: "Activa",   tiempos: "Sin reconocer",                           causa: "Fallo eléctrico en bomba secundaria.",                       acc: "• 16:31 Alarma enviada al panel\n• Pendiente de intervención" },
        { ini: "15/11 15:58", tipo: "Sensor sin datos",    sev: "▲ Aviso",   crit: false, lug: "3 · C",       n: 2, s: 2, rec: "Pablo 16:01",  res: "En curso", tiempos: "Reconocimiento en 3 min",                 causa: "Pérdida de señal en sonda S-H3C.",                           acc: "• 16:01 Reconocida por Pablo\n• Revisión de cableado" },
        { ini: "12/11 05:02", tipo: "Helada",              sev: "■ Crítica", crit: true,  lug: "2",           n: 1, s: 0, rec: "Carmen 05:06", res: "05:48",    tiempos: "Reconocimiento 4 min · solución 46 min",  causa: "Temperatura bajo límite con exterior a −1°C.",               acc: "• 05:07 Cerrar ventana cenital (OK 05:08)\n• 05:08 Calefacción encendida" },
        { ini: "10/11 13:20", tipo: "Desviación actuador", sev: "▲ Aviso",   crit: false, lug: "3 · ventana", n: 2, s: 0, rec: "Vicent 13:31", res: "13:55",    tiempos: "Reconocimiento 11 min · solución 35 min", causa: "Retraso en respuesta del motor de ventana.",                 acc: "• 13:32 Rearme manual\n• 13:55 Posición confirmada" },
        { ini: "08/11 03:10", tipo: "Bomba averiada",      sev: "■ Crítica", crit: true,  lug: "3 · A",       n: 2, s: 0, rec: "Carmen 03:17", res: "03:52",    tiempos: "Reconocimiento 7 min · solución 42 min",  causa: "Motor bloqueado; riego manual al día siguiente.",            acc: "• 03:18 Corte válvula sector A\n• 03:52 Desbloqueo OK" },
        { ini: "04/11 11:15", tipo: "Corte de agua",       sev: "■ Crítica", crit: true,  lug: "1, 2, 3",     n: 0, s: 0, rec: "Manuel 11:19", res: "12:40",    tiempos: "Reconocimiento 4 min · solución 85 min",  causa: "Caída de presión en acometida general.",                     acc: "• 11:20 Pausa de riegos\n• 12:40 Presión restablecida" }
    ]

    readonly property var curvaTemp: [
        { h: "04:40", v: 4.5 }, { h: "04:55", v: 3.2 }, { h: "05:02", v: 2.0 },
        { h: "05:10", v: 1.4 }, { h: "05:25", v: 2.4 }, { h: "05:45", v: 3.6 }, { h: "06:00", v: 4.8 }
    ]

    readonly property var actual: incidencias[selIndex]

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
                    color: root.filtroSev === modelData ? "#1D4ED8" : "#FFFFFF"
                    border.color: root.filtroSev === modelData ? "#1D4ED8" : "#D1D5DB"
                    Text { anchors.centerIn: parent; text: modelData; font.pixelSize: 12; color: root.filtroSev === modelData ? "#FFFFFF" : "#111827" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.filtroSev = modelData }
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
                        model: root.incidencias
                        Rectangle {
                            required property int index
                            required property var modelData
                            visible: root.filtroSev === "Todas" || (root.filtroSev === "Crítica" && modelData.crit) || (root.filtroSev === "Aviso" && !modelData.crit)
                            Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6
                            color: root.selIndex === index ? "#EFF6FF" : "transparent"
                            border.color: root.selIndex === index ? "#93C5FD" : "transparent"

                            RowLayout {
                                anchors.fill: parent; anchors.leftMargin: 6; anchors.rightMargin: 6
                                Text { text: modelData.ini; font.pixelSize: 12; Layout.preferredWidth: 92 }
                                Text { text: modelData.tipo; font.pixelSize: 12; font.bold: true; Layout.fillWidth: true; elide: Text.ElideRight }
                                Text { text: modelData.sev; font.pixelSize: 12; font.bold: true; color: modelData.crit ? "#B91C1C" : "#B45309"; Layout.preferredWidth: 82 }
                                Text { text: modelData.lug; font.pixelSize: 12; Layout.preferredWidth: 86 }
                                Text { text: modelData.rec; font.pixelSize: 12; Layout.preferredWidth: 98 }
                                Text { text: modelData.res; font.pixelSize: 12; font.bold: modelData.res === "Activa"; color: modelData.res === "Activa" ? "#B91C1C" : "#111827"; Layout.preferredWidth: 68 }
                            }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.selIndex = index }
                        }
                    }
                    Item { Layout.fillHeight: true }
                }
            }

            // Detalle lateral (sin Canvas)
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 38
                radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 14; spacing: 10

                    RowLayout {
                        Layout.fillWidth: true
                        Column {
                            Layout.fillWidth: true
                            Text { text: root.actual.tipo; font.pixelSize: 17; font.bold: true }
                            Text { text: "Invernadero " + root.actual.lug; font.pixelSize: 12; color: "#6B7280" }
                        }
                        Rectangle {
                            Layout.preferredWidth: 92; Layout.preferredHeight: 24; radius: 6
                            color: root.actual.crit ? "#FEE2E2" : "#FEF3C7"
                            Text { anchors.centerIn: parent; text: root.actual.sev; font.pixelSize: 11; font.bold: true; color: root.actual.crit ? "#991B1B" : "#92400E" }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true; columns: 3; rowSpacing: 2
                        Text { text: "Inicio"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: "Reconocida"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: "Resuelta"; font.pixelSize: 11; color: "#6B7280" }
                        Text { text: root.actual.ini; font.pixelSize: 12; font.bold: true }
                        Text { text: root.actual.rec; font.pixelSize: 12; font.bold: true }
                        Text { text: root.actual.res; font.pixelSize: 12; font.bold: true }
                    }

                    Text { text: root.actual.tiempos; font.pixelSize: 12; font.bold: true; color: "#1D4ED8" }

                    // Evolución temperatura con barras + línea de umbral 3°C (sin Canvas)
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 104; radius: 6; color: "#F9FAFB"; border.color: "#E5E7EB"
                        Item {
                            anchors.fill: parent; anchors.margins: 8
                            Rectangle { anchors.left: parent.left; anchors.right: parent.right; y: (parent.height - 16) * 0.5; height: 1; color: "#16A34A" }
                            Text { anchors.right: parent.right; y: (parent.height - 16) * 0.5 - 13; text: "umbral 3°C"; font.pixelSize: 10; color: "#16A34A" }

                            RowLayout {
                                anchors.fill: parent; spacing: 6
                                Repeater {
                                    model: root.curvaTemp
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
                    Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: root.actual.causa; font.pixelSize: 12 }

                    Text { text: "Acciones registradas"; font.pixelSize: 12; font.bold: true; color: "#374151" }
                    Text { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: root.actual.acc; font.pixelSize: 12 }

                    Item { Layout.fillHeight: true }

                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 36; radius: 6; color: "#1D4ED8"
                        Text { anchors.centerIn: parent; text: "Enviar recomendación sobre esta incidencia"; font.pixelSize: 12; font.bold: true; color: "#FFFFFF" }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sendRecFromAlarm(root.actual.n, root.actual.s) }
                    }
                }
            }
        }
    }
}