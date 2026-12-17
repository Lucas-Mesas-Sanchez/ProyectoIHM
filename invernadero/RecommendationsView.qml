import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

    property bool soloPendientes: false
    property int descartarIndex: -1
    property int descartarToken: 0

    property var recomendaciones: [
        { autor: "De: Marta Ruiz (Oficina) - 14/12", texto: "INV 2 - Sector B. Reducir riego a 20 min por exceso de humedad", naveIndex: 1, sectorIndex: 1, destino: 3, estado: "PENDIENTE" },
        { autor: "De: Marta Ruiz (Oficina) - 14/12", texto: "INV 2. Aumentar consigna de temperatura nocturna a 16°C", naveIndex: 1, sectorIndex: 0, destino: 2, estado: "PENDIENTE" }
    ]

    readonly property int pendientesCount: {
        var n = 0
        for (var i = 0; i < recomendaciones.length; i++) {
            if (recomendaciones[i].estado === "PENDIENTE") n++
        }
        return n
    }

    readonly property var visibles: {
        var out = []
        for (var i = 0; i < recomendaciones.length; i++) {
            var r = recomendaciones[i]
            if (!soloPendientes || r.estado === "PENDIENTE") {
                out.push({ origIndex: i, autor: r.autor, texto: r.texto, naveIndex: r.naveIndex, sectorIndex: r.sectorIndex, destino: r.destino, estado: r.estado })
            }
        }
        return out
    }

    onDescartarTokenChanged: {
        if (descartarIndex < 0 || descartarIndex >= recomendaciones.length) return
        var c = recomendaciones.slice()
        var o = c[descartarIndex]
        c[descartarIndex] = { autor: o.autor, texto: o.texto, naveIndex: o.naveIndex, sectorIndex: o.sectorIndex, destino: o.destino, estado: "DESCARTADA" }
        recomendaciones = c
        descartarIndex = -1
        actionFeedback("Recomendación descartada")
    }

    signal configureRec(int naveIdx, int secIdx, int destino)
    signal requestDiscard(int origIdx, string texto)
    signal actionFeedback(string mensaje)
    signal backToGeneral()

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 72
            color: "#696969"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 28; anchors.rightMargin: 16; spacing: 14

                ColumnLayout {
                    Layout.fillWidth: true; spacing: 0
                    Text { text: "Recomendaciones"; font.pixelSize: 22; font.bold: true; color: "#FFFFFF" }
                    Text { text: root.pendientesCount + " pendientes"; font.pixelSize: 13; color: "#E5E5E5" }
                }

                Rectangle {
                    Layout.preferredWidth: 240; Layout.preferredHeight: 44; radius: 14
                    color: "#C4C4C4"; border.color: "#111111"; border.width: 1.5
                    RowLayout {
                        anchors.fill: parent; spacing: 0
                        Rectangle {
                            Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                            color: !root.soloPendientes ? "#5CC6F7" : "transparent"
                            border.color: !root.soloPendientes ? "#111111" : "transparent"; border.width: 1.5
                            Text { anchors.centerIn: parent; text: "TODAS"; font.pixelSize: 14; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.soloPendientes = false }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                            color: root.soloPendientes ? "#FBB03B" : "transparent"
                            border.color: root.soloPendientes ? "#111111" : "transparent"; border.width: 1.5
                            Text { anchors.centerIn: parent; text: "PENDIENTES"; font.pixelSize: 14; font.bold: true }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.soloPendientes = true }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 160; Layout.preferredHeight: 48; radius: 14
                    color: "#1C5CF2"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "< VOLVER"; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.backToGeneral() }
                }
            }
            Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 2; color: "#111111" }
        }

        Flickable {
            id: flick
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: 48; Layout.rightMargin: 48
            Layout.topMargin: 22; Layout.bottomMargin: 18
            contentWidth: width
            contentHeight: col.implicitHeight
            boundsBehavior: Flickable.StopAtBounds
            clip: true

            ColumnLayout {
                id: col
                width: flick.width
                spacing: 20

                Rectangle {
                    visible: root.visibles.length === 0
                    Layout.fillWidth: true; Layout.preferredHeight: 160; radius: 26
                    color: "#FFFFFF"; border.color: "#111111"; border.width: 1.5
                    Text {
                        anchors.centerIn: parent
                        text: root.soloPendientes ? "✓ No hay recomendaciones pendientes" : "Sin recomendaciones"
                        font.pixelSize: 21; font.bold: true; color: "#333333"
                    }
                }

                Repeater {
                    model: root.visibles

                    Rectangle {
                        required property var modelData
                        property bool pend: modelData.estado === "PENDIENTE"
                        Layout.fillWidth: true; Layout.preferredHeight: 194; radius: 26
                        color: "#FFFFFF"; border.color: "#111111"; border.width: 1.5
                        opacity: modelData.estado === "DESCARTADA" ? 0.72 : 1.0

                        ColumnLayout {
                            anchors.fill: parent; anchors.margins: 22; spacing: 10

                            RowLayout {
                                Layout.fillWidth: true
                                Text { text: modelData.autor; font.pixelSize: 19; font.bold: true; Layout.fillWidth: true; elide: Text.ElideRight }
                                Rectangle {
                                    visible: !pend; Layout.preferredWidth: 126; Layout.preferredHeight: 30; radius: 10
                                    color: modelData.estado === "APLICADA" ? "#34C759" : "#EE4B3C"
                                    border.color: "#111111"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: modelData.estado; font.pixelSize: 13; font.bold: true }
                                }
                            }

                            Text { Layout.fillWidth: true; text: modelData.texto; font.pixelSize: 18; wrapMode: Text.WordWrap }
                            Item { Layout.fillHeight: true }

                            RowLayout {
                                visible: pend
                                Layout.fillWidth: true; spacing: 20
                                Rectangle {
                                    Layout.preferredWidth: 170; Layout.preferredHeight: 52; radius: 16
                                    color: "#34C759"; border.color: "#111111"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "CONFIGURAR"; font.pixelSize: 16; font.bold: true }
                                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.configureRec(modelData.naveIndex, modelData.sectorIndex, modelData.destino) }
                                }
                                Rectangle {
                                    Layout.fillWidth: true; Layout.preferredHeight: 52; radius: 16
                                    color: "#C6C6C6"; border.color: "#111111"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "MARCAR APLICADA"; font.pixelSize: 16; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            var idx = modelData.origIndex
                                            var c = root.recomendaciones.slice()
                                            var o = c[idx]
                                            c[idx] = { autor: o.autor, texto: o.texto, naveIndex: o.naveIndex, sectorIndex: o.sectorIndex, destino: o.destino, estado: "APLICADA" }
                                            root.recomendaciones = c
                                            root.actionFeedback("Recomendación aplicada")
                                        }
                                    }
                                }
                                Rectangle {
                                    Layout.preferredWidth: 180; Layout.preferredHeight: 52; radius: 16
                                    color: "#EE4B3C"; border.color: "#111111"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 16; font.bold: true }
                                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestDiscard(modelData.origIndex, modelData.texto) }
                                }
                            }

                            RowLayout {
                                visible: !pend
                                Layout.fillWidth: true
                                Text { Layout.fillWidth: true; text: "Gestión completada."; font.pixelSize: 15; font.italic: true; color: "#555555" }
                                Rectangle {
                                    Layout.preferredWidth: 170; Layout.preferredHeight: 46; radius: 14
                                    color: "#DCDCDC"; border.color: "#111111"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "RESTAURAR"; font.pixelSize: 15; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            var idx = modelData.origIndex
                                            var c = root.recomendaciones.slice()
                                            var o = c[idx]
                                            c[idx] = { autor: o.autor, texto: o.texto, naveIndex: o.naveIndex, sectorIndex: o.sectorIndex, destino: o.destino, estado: "PENDIENTE" }
                                            root.recomendaciones = c
                                            root.actionFeedback("Recomendación restaurada")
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