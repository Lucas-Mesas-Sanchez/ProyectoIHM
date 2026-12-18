import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal notify(string msg)

    property int naveSel: 2
    property int sectorSel: 0
    property bool soloTabla: false
    property real zoom: 1.0
    property int hoverIdx: -1

    property bool vTemp: true
    property bool vHum: true
    property bool vSuelo: true

    readonly property var naves: ["Invernadero 1", "Invernadero 2", "Invernadero 3"]
    readonly property var sectores: ["Todos", "Sector A", "Sector B", "Sector C"]

    // null = hueco sin datos (nunca 0)
    readonly property var puntos: [
        { d: "01/11", t: 18,   h: 66,   s: 34 },
        { d: "03/11", t: 21,   h: 63,   s: 35 },
        { d: "05/11", t: 10,   h: 79,   s: 36 },
        { d: "05/11*", t: null, h: null, s: null },
        { d: "06/11*", t: null, h: null, s: null },
        { d: "06/11", t: 17,   h: 71,   s: 35 },
        { d: "10/11", t: 24,   h: 61,   s: 33 },
        { d: "13/11", t: 20,   h: 65,   s: 34 },
        { d: "15/11", t: 19,   h: 67,   s: 33 }
    ]

    readonly property var filas: [
        { fecha: "06/11 10:00", nave: "3", sec: "C", ti: "17,2", hi: "71", hs: "35", cal: "Válido",            hueco: false },
        { fecha: "06/11 09:00", nave: "3", sec: "C", ti: "",     hi: "",   hs: "",   cal: "Hueco · sin datos", hueco: true },
        { fecha: "06/11 08:00", nave: "3", sec: "C", ti: "",     hi: "",   hs: "",   cal: "Hueco · sin datos", hueco: true },
        { fecha: "05/11 02:00", nave: "3", sec: "C", ti: "9,8",  hi: "79", hs: "36", cal: "Válido",            hueco: false },
        { fecha: "05/11 01:00", nave: "3", sec: "C", ti: "10,4", hi: "78", hs: "36", cal: "Válido",            hueco: false }
    ]

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 16; spacing: 12

        RowLayout {
            Layout.fillWidth: true; spacing: 8
            Text { text: "Histórico"; font.pixelSize: 20; font.bold: true }

            Rectangle {
                Layout.preferredWidth: 134; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: root.naves[root.naveSel] + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.naveSel = (root.naveSel + 1) % 3 }
            }
            Rectangle {
                Layout.preferredWidth: 104; Layout.preferredHeight: 32; radius: 6; color: "#FFFFFF"; border.color: "#D1D5DB"
                Text { anchors.centerIn: parent; text: root.sectores[root.sectorSel] + " ▾"; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.sectorSel = (root.sectorSel + 1) % 4 }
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
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.notify("Exportado historico_inv" + (root.naveSel + 1) + ".csv") }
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
                            property bool on: index === 0 ? root.vTemp : (index === 1 ? root.vHum : root.vSuelo)
                            spacing: 8
                            Rectangle {
                                Layout.preferredWidth: 18; Layout.preferredHeight: 18; radius: 4
                                color: on ? modelData.col : "#FFFFFF"; border.color: "#9CA3AF"
                                Text { anchors.centerIn: parent; text: on ? "✓" : ""; color: "#FFFFFF"; font.pixelSize: 11; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: { if (index === 0) root.vTemp = !root.vTemp; else if (index === 1) root.vHum = !root.vHum; else root.vSuelo = !root.vSuelo }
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
                            Layout.fillWidth: true; Layout.preferredHeight: 28; radius: 6; color: !root.soloTabla ? "#1D4ED8" : "#F3F4F6"
                            Text { anchors.centerIn: parent; text: "Gráfica"; font.pixelSize: 12; color: !root.soloTabla ? "#FFFFFF" : "#111827" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.soloTabla = false }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 28; radius: 6; color: root.soloTabla ? "#1D4ED8" : "#F3F4F6"
                            Text { anchors.centerIn: parent; text: "Tabla"; font.pixelSize: 12; color: root.soloTabla ? "#FFFFFF" : "#111827" }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.soloTabla = true }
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
                    visible: !root.soloTabla
                    Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredHeight: 56
                    radius: 8; color: "#FFFFFF"; border.color: "#D1D5DB"

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 12; spacing: 8

                        // Cabecera con valor leído (sin recuadro negro flotante)
                        RowLayout {
                            Layout.fillWidth: true; spacing: 8
                            Text { text: root.naves[root.naveSel] + " · " + root.sectores[root.sectorSel]; font.pixelSize: 14; font.bold: true }

                            Rectangle {
                                Layout.preferredHeight: 26; Layout.preferredWidth: valTxt.implicitWidth + 16
                                radius: 6; color: "#F8FAFC"; border.color: "#CBD5E1"
                                Text {
                                    id: valTxt; anchors.centerIn: parent; font.pixelSize: 11; color: "#1E293B"
                                    text: root.hoverIdx < 0
                                          ? "Pasa el cursor por una fecha"
                                          : (root.puntos[root.hoverIdx].t === null
                                             ? root.puntos[root.hoverIdx].d + " · Sin datos (hueco)"
                                             : root.puntos[root.hoverIdx].d + " · Temp: " + root.puntos[root.hoverIdx].t + "°C · Hum: " + root.puntos[root.hoverIdx].h + "% · Suelo: " + root.puntos[root.hoverIdx].s + "%")
                                }
                            }

                            Item { Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: 26; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: "−"; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.zoom = Math.max(1.0, root.zoom - 0.25) }
                            }
                            Rectangle {
                                Layout.preferredWidth: 26; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: "+"; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.zoom = Math.min(2.0, root.zoom + 0.25) }
                            }
                            Rectangle {
                                Layout.preferredWidth: 64; Layout.preferredHeight: 26; radius: 4; color: "#F3F4F6"; border.color: "#D1D5DB"
                                Text { anchors.centerIn: parent; text: Math.round(root.zoom * 100) + "%"; font.pixelSize: 11 }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.zoom = 1.0 }
                            }
                        }

                        // Gráfica de barras por fecha (sin Canvas)
                        RowLayout {
                            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 6

                            Repeater {
                                model: root.puntos
                                Rectangle {
                                    required property int index
                                    required property var modelData
                                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 4; clip: true
                                    color: modelData.t === null ? "#FEF3C7" : (root.hoverIdx === index ? "#F1F5F9" : "transparent")

                                    ColumnLayout {
                                        anchors.fill: parent; anchors.margins: 4; spacing: 4
                                        Item {
                                            Layout.fillWidth: true; Layout.fillHeight: true
                                            Text { visible: modelData.t === null; anchors.centerIn: parent; text: "Sin\ndatos"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 10; color: "#92400E" }
                                            Row {
                                                visible: modelData.t !== null
                                                anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; spacing: 3
                                                Rectangle { visible: root.vTemp;  width: 10; height: parent.parent.height * Math.min(1, ((modelData.t || 0) * root.zoom) / 90); color: "#2563EB"; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: root.vHum;   width: 10; height: parent.parent.height * Math.min(1, ((modelData.h || 0) * root.zoom) / 90); color: "#16A34A"; radius: 2; anchors.bottom: parent.bottom }
                                                Rectangle { visible: root.vSuelo; width: 10; height: parent.parent.height * Math.min(1, ((modelData.s || 0) * root.zoom) / 90); color: "#D97706"; radius: 2; anchors.bottom: parent.bottom }
                                            }
                                        }
                                        Text { Layout.alignment: Qt.AlignHCenter; text: modelData.d; font.pixelSize: 10; color: "#6B7280" }
                                    }

                                    MouseArea {
                                        anchors.fill: parent; hoverEnabled: true
                                        onEntered: root.hoverIdx = index
                                        onExited: if (root.hoverIdx === index) root.hoverIdx = -1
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
                            model: root.filas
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