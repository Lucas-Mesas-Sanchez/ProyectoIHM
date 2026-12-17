import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

    property int naveIndex: 1
    property int sectorIndex: 1

    property var invernaderos: [
        { titulo: "INV. 1 - Tomate", sectores: [
            { id: "A", nombre: "SECTOR A", humMin: 40, humActual: 50, humMax: 60, valvulaAbierta: false, proximoRiego: "02:30h", riegoMin: 15, cosechaKg: 980 },
            { id: "B", nombre: "SECTOR B", humMin: 38, humActual: 46, humMax: 58, valvulaAbierta: false, proximoRiego: "03:00h", riegoMin: 20, cosechaKg: 1050 },
            { id: "C", nombre: "SECTOR C", humMin: 45, humActual: 55, humMax: 65, valvulaAbierta: false, proximoRiego: "03:30h", riegoMin: 15, cosechaKg: 890 }
        ]},
        { titulo: "INV. 2 - Tomate", sectores: [
            { id: "A", nombre: "SECTOR A", humMin: 30, humActual: 40, humMax: 52, valvulaAbierta: false, proximoRiego: "02:15h", riegoMin: 20, cosechaKg: 1120 },
            { id: "B", nombre: "SECTOR B", humMin: 34, humActual: 44, humMax: 55, valvulaAbierta: true,  proximoRiego: "01:45h", riegoMin: 25, cosechaKg: 1200 },
            { id: "C", nombre: "SECTOR C", humMin: 42, humActual: 52, humMax: 64, valvulaAbierta: false, proximoRiego: "04:00h", riegoMin: 15, cosechaKg: 940 }
        ]},
        { titulo: "INV. 3 - Pimiento", sectores: [
            { id: "A", nombre: "SECTOR A", humMin: 48, humActual: 60, humMax: 72, valvulaAbierta: false, proximoRiego: "03:10h", riegoMin: 15, cosechaKg: 760 },
            { id: "B", nombre: "SECTOR B", humMin: 46, humActual: 58, humMax: 68, valvulaAbierta: false, proximoRiego: "03:40h", riegoMin: 15, cosechaKg: 810 },
            { id: "C", nombre: "SECTOR C", humMin: 50, humActual: 63, humMax: 75, valvulaAbierta: false, proximoRiego: "04:10h", riegoMin: 10, cosechaKg: 720 }
        ]}
    ]

    readonly property var naveActual: invernaderos[naveIndex]
    readonly property var sectoresList: naveActual ? naveActual.sectores : []
    readonly property var sectorData: sectoresList[sectorIndex]
    readonly property string sectorNombre: sectorData ? sectorData.nombre : ""

    property bool editValvula: true
    property int editRiego: 25
    property int editCosecha: 1200
    property var pendiente: null

    property int descartarToken: 0
    property int aplicarToken: 0

    readonly property bool cambioRiego: sectorData && (editValvula !== sectorData.valvulaAbierta || editRiego !== sectorData.riegoMin)
    readonly property bool cambioCosecha: sectorData && editCosecha !== sectorData.cosechaKg
    readonly property bool hayCambios: cambioRiego || cambioCosecha

    readonly property string resumenCambios: {
        if (!sectorData) return ""
        var p = []
        if (editValvula !== sectorData.valvulaAbierta) p.push("Válvula")
        if (editRiego !== sectorData.riegoMin) p.push("Riego")
        if (editCosecha !== sectorData.cosechaKg) p.push("Cosecha")
        return p.length ? "Pendiente: " + p.join(" · ") : "Sin cambios pendientes"
    }

    onSectorDataChanged: {
        if (!sectorData) return
        editValvula = sectorData.valvulaAbierta
        editRiego = sectorData.riegoMin
        editCosecha = sectorData.cosechaKg
        if (cosechaInput) { cosechaInput.focus = false; cosechaInput.text = String(editCosecha) }
        if (humCanvas) humCanvas.requestPaint()
    }

    onDescartarTokenChanged: {
        pendiente = null
        if (!sectorData) return
        editValvula = sectorData.valvulaAbierta
        editRiego = sectorData.riegoMin
        editCosecha = sectorData.cosechaKg
        if (cosechaInput) { cosechaInput.focus = false; cosechaInput.text = String(editCosecha) }
    }

    onAplicarTokenChanged: {
        if (!pendiente || !sectorData) return
        var invs = invernaderos.slice()
        var origInv = invs[naveIndex]
        var secs = origInv.sectores.slice()
        var o = secs[sectorIndex]
        secs[sectorIndex] = {
            id: o.id, nombre: o.nombre,
            humMin: o.humMin, humActual: o.humActual, humMax: o.humMax,
            valvulaAbierta: pendiente.valvulaAbierta,
            proximoRiego: o.proximoRiego,
            riegoMin: pendiente.riegoMin,
            cosechaKg: pendiente.cosechaKg
        }
        invs[naveIndex] = { titulo: origInv.titulo, sectores: secs }
        pendiente = null
        invernaderos = invs
    }

    signal requestSwitchSector(int index, bool hayCambios)
    signal requestSave(var cambiosTexto)
    signal requestBack(bool hayCambios)
    signal userActivity()

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Cabecera con pestañas de sector
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 72
            color: "#696969"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 28
                anchors.rightMargin: 16
                spacing: 12

                Text {
                    text: root.naveActual ? root.naveActual.titulo : ""
                    font.pixelSize: 21; font.bold: true; color: "#FFFFFF"
                    Layout.preferredWidth: 205; elide: Text.ElideRight
                }

                Item { Layout.fillWidth: true }

                RowLayout {
                    Layout.alignment: Qt.AlignBottom
                    spacing: 10
                    Repeater {
                        model: root.sectoresList
                        Item {
                            required property int index
                            required property var modelData
                            property bool activa: root.sectorIndex === index
                            Layout.preferredWidth: activa ? 182 : 142
                            Layout.preferredHeight: activa ? 62 : 48
                            Layout.alignment: Qt.AlignBottom
                            Layout.bottomMargin: activa ? 0 : 8

                            Rectangle {
                                anchors.fill: parent
                                anchors.bottomMargin: activa ? -2 : 0
                                radius: activa ? 18 : 14
                                color: "#C4C4C4"
                                border.color: activa ? "#C4C4C4" : "#111111"
                                border.width: 1.5
                                Rectangle { visible: activa; anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 20; color: "#C4C4C4" }
                                Text { anchors.centerIn: parent; text: modelData.nombre; font.pixelSize: activa ? 21 : 17; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestSwitchSector(index, root.hayCambios) }
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    Layout.preferredWidth: 160; Layout.preferredHeight: 48; radius: 14
                    color: "#1C5CF2"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "< VOLVER"; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestBack(root.hayCambios) }
                }
            }
            Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 2; color: "#111111" }
        }

        // Cuerpo principal
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: 28
            Layout.rightMargin: 28
            Layout.topMargin: 12
            Layout.bottomMargin: 10
            spacing: 12

            // HUMEDAD
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                radius: 26
                color: "#FFFFFF"
                border.color: "#111111"
                border.width: 1.5

                ColumnLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 32; anchors.rightMargin: 32
                    anchors.topMargin: 12; anchors.bottomMargin: 12
                    spacing: 4

                    Text { text: "HUMEDAD"; font.pixelSize: 22; font.bold: true }

                    Item {
                        id: humWidget
                        property int hMin: root.sectorData ? root.sectorData.humMin : 34
                        property int hAct: root.sectorData ? root.sectorData.humActual : 44
                        property int hMax: root.sectorData ? root.sectorData.humMax : 55

                        Layout.fillWidth: true
                        Layout.leftMargin: 18; Layout.rightMargin: 18
                        Layout.preferredHeight: 90

                        Text {
                            x: Math.max(0, Math.min(humWidget.width - width, humWidget.width * (humWidget.hAct / 100) - width / 2))
                            y: 0
                            text: "Actual: " + humWidget.hAct + "%"
                            font.pixelSize: 16; font.bold: true
                            color: (humWidget.hAct < humWidget.hMin || humWidget.hAct > humWidget.hMax) ? "#C92A18" : "#111111"
                        }

                        Canvas {
                            id: humCanvas
                            y: 26; width: parent.width; height: 36
                            onWidthChanged: requestPaint()
                            onPaint: {
                                var ctx = getContext("2d")
                                ctx.clearRect(0, 0, width, height)
                                var pad = 1.5, tw = width - 3, th = height - 3, r = 14
                                ctx.save()
                                ctx.beginPath()
                                ctx.roundedRect(pad, pad, tw, th, r, r)
                                ctx.fillStyle = "#C4C4C4"; ctx.fill(); ctx.clip()
                                ctx.fillStyle = "#34C759"
                                ctx.fillRect(pad + tw * (humWidget.hMin / 100), pad, tw * ((humWidget.hMax - humWidget.hMin) / 100), th)
                                ctx.fillStyle = "#111111"
                                ctx.fillRect(pad + tw * (humWidget.hAct / 100) - 2, pad, 4, th)
                                ctx.restore()
                                ctx.beginPath(); ctx.roundedRect(pad, pad, tw, th, r, r)
                                ctx.strokeStyle = "#111111"; ctx.lineWidth = 1.5; ctx.stroke()
                            }
                        }

                        Text {
                            id: lblMin
                            x: Math.max(0, Math.min(humWidget.width - width - 68, humWidget.width * (humWidget.hMin / 100) - width / 2))
                            y: 66
                            text: "Mín " + humWidget.hMin + "%"
                            font.pixelSize: 15; color: "#333333"
                        }
                        Text {
                            x: Math.max(lblMin.x + lblMin.width + 12, Math.min(humWidget.width - width, humWidget.width * (humWidget.hMax / 100) - width / 2))
                            y: 66
                            text: "Máx " + humWidget.hMax + "%"
                            font.pixelSize: 15; color: "#333333"
                        }
                    }
                }
            }

            // RIEGO | COSECHA
            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 24

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 26
                    color: "#FFFFFF"
                    border.color: root.cambioRiego ? "#D97706" : "#111111"
                    border.width: root.cambioRiego ? 2.5 : 1.5

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 24; spacing: 10

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "RIEGO"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                            Rectangle {
                                visible: root.cambioRiego; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        GridLayout {
                            columns: 2; rowSpacing: 6; columnSpacing: 18
                            Text { text: "Válvula " + (root.sectorData ? root.sectorData.id : ""); font.pixelSize: 19 }
                            Text { text: root.editValvula ? "ABIERTA" : "CERRADA"; font.pixelSize: 19; font.bold: true; color: root.editValvula ? "#2FA84F" : "#666666" }
                            Text { text: "Próximo Riego"; font.pixelSize: 19 }
                            Text {
                                text: root.editRiego === 0 ? "Desactivado" : (root.sectorData ? root.sectorData.proximoRiego : "")
                                font.pixelSize: 19; font.bold: true; color: root.editRiego === 0 ? "#666666" : "#2FA84F"
                            }
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.fillWidth: true; spacing: 10
                            Rectangle {
                                Layout.preferredWidth: 162; Layout.preferredHeight: 48; radius: 14
                                color: root.editValvula ? "#FBB03B" : "#5CC6F7"
                                border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: root.editValvula ? "CERRAR VÁLVULA" : "ABRIR VÁLVULA"; font.pixelSize: 14; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.editValvula = !root.editValvula }
                            }
                            Item { Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                color: root.editRiego > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editRiego > 0; cursorShape: Qt.PointingHandCursor; onClicked: root.editRiego = Math.max(0, root.editRiego - 5) }
                            }
                            Text { Layout.preferredWidth: 70; horizontalAlignment: Text.AlignHCenter; text: root.editRiego + " min"; font.pixelSize: 18; font.bold: true }
                            Rectangle {
                                Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                color: root.editRiego < 60 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editRiego < 60; cursorShape: Qt.PointingHandCursor; onClicked: root.editRiego = Math.min(60, root.editRiego + 5) }
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 26
                    color: "#FFFFFF"
                    border.color: root.cambioCosecha ? "#D97706" : "#111111"
                    border.width: root.cambioCosecha ? 2.5 : 1.5

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 24; spacing: 10

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "COSECHA"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                            Rectangle {
                                visible: root.cambioCosecha; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.alignment: Qt.AlignHCenter; spacing: 10
                            Rectangle {
                                Layout.preferredWidth: 48; Layout.preferredHeight: 48; radius: 12
                                color: root.editCosecha > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; enabled: root.editCosecha > 0; cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        root.editCosecha = Math.max(0, Math.min(5000, root.editCosecha - 50))
                                        cosechaInput.text = String(root.editCosecha)
                                    }
                                }
                            }
                            Rectangle {
                                Layout.preferredWidth: 150; Layout.preferredHeight: 54; radius: 14
                                color: "#C6C6C6"; border.color: cosechaInput.activeFocus ? "#1C5CF2" : "#111111"; border.width: 2
                                TextInput {
                                    id: cosechaInput
                                    anchors.fill: parent
                                    horizontalAlignment: TextInput.AlignHCenter
                                    verticalAlignment: TextInput.AlignVCenter
                                    font.pixelSize: 23; font.bold: true
                                    inputMethodHints: Qt.ImhDigitsOnly
                                    validator: IntValidator { bottom: 0; top: 5000 }
                                    Component.onCompleted: text = String(root.editCosecha)
                                    onTextEdited: {
                                        root.userActivity()
                                        var v = parseInt(text)
                                        if (!isNaN(v)) root.editCosecha = Math.max(0, Math.min(5000, v))
                                    }
                                    onEditingFinished: text = String(root.editCosecha)
                                }
                            }
                            Text { text: "KG"; font.pixelSize: 20; font.bold: true }
                            Rectangle {
                                Layout.preferredWidth: 48; Layout.preferredHeight: 48; radius: 12
                                color: root.editCosecha < 5000 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; enabled: root.editCosecha < 5000; cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        root.editCosecha = Math.max(0, Math.min(5000, root.editCosecha + 50))
                                        cosechaInput.text = String(root.editCosecha)
                                    }
                                }
                            }
                        }

                        Text { Layout.alignment: Qt.AlignHCenter; text: "Ajuste ±50 kg o entrada directa (0–5000 kg)"; font.pixelSize: 13; color: "#555555" }
                        Item { Layout.fillHeight: true }
                    }
                }
            }

            // Barra global común (Gestalt) fuera de RIEGO y COSECHA
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 62

                Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: "#8E8E8E" }

                Text {
                    anchors.left: parent.left; anchors.right: btnGuardar.left; anchors.rightMargin: 16
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    text: root.resumenCambios
                    font.pixelSize: 15; font.bold: root.hayCambios
                    color: root.hayCambios ? "#111111" : "#444444"
                    elide: Text.ElideRight
                }

                Rectangle {
                    id: btnGuardar
                    width: 268; height: 50
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 25
                    color: root.hayCambios ? "#34C759" : "#B8D9BF"
                    border.color: root.hayCambios ? "#111111" : "#555555"
                    border.width: root.hayCambios ? 2 : 1.5
                    Text { anchors.centerIn: parent; text: "GUARDAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: root.hayCambios ? "#111111" : "#4A5D4E" }
                    MouseArea {
                        anchors.fill: parent; enabled: root.hayCambios; cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            cosechaInput.focus = false
                            var lista = []
                            if (root.editRiego !== root.sectorData.riegoMin) lista.push("Riego " + root.sectorNombre + ": " + root.sectorData.riegoMin + " min → " + root.editRiego + " min")
                            if (root.editValvula !== root.sectorData.valvulaAbierta) lista.push("Válvula " + root.sectorData.id + ": " + (root.sectorData.valvulaAbierta ? "ABIERTA" : "CERRADA") + " → " + (root.editValvula ? "ABIERTA" : "CERRADA"))
                            if (root.editCosecha !== root.sectorData.cosechaKg) lista.push("Cosecha " + root.sectorNombre + ": " + root.sectorData.cosechaKg + " kg → " + root.editCosecha + " kg")
                            root.pendiente = { valvulaAbierta: root.editValvula, riegoMin: root.editRiego, cosechaKg: root.editCosecha }
                            root.requestSave(lista)
                        }
                    }
                }

                Rectangle {
                    visible: root.hayCambios
                    width: 148; height: 44
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 22
                    color: "#DCDCDC"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.descartarToken++ }
                }
            }
        }
    }
}