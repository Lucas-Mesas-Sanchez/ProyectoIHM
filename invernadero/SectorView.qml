import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

    Connections {
        target: appCtrl
        function onSectorChanged() {
            cosechaInput.focus = false
            cosechaInput.text = String(appCtrl.editCosecha)
            humCanvas.requestPaint()
        }
        function onSectorEditChanged() {
            if (!cosechaInput.activeFocus) {
                cosechaInput.text = String(appCtrl.editCosecha)
            }
        }
    }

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
                    text: appCtrl.naveActual.tituloSector
                    font.pixelSize: 21; font.bold: true; color: "#FFFFFF"
                    Layout.preferredWidth: 205; elide: Text.ElideRight
                }

                Item { Layout.fillWidth: true }

                RowLayout {
                    Layout.alignment: Qt.AlignBottom
                    spacing: 10
                    Repeater {
                        model: appCtrl.sectoresList
                        Item {
                            required property int index
                            required property var modelData
                            property bool activa: appCtrl.sectorSeleccionado === index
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
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.solicitarCambiarSector(index) }
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    Layout.preferredWidth: 160; Layout.preferredHeight: 48; radius: 14
                    color: "#1C5CF2"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "< VOLVER"; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.solicitarVolverANave() }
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
                        property int hMin: appCtrl.sectorActual.humMin
                        property int hAct: appCtrl.lecturaSector.humActual
                        property bool disponible: appCtrl.lecturaSector.disponible
                        onHActChanged: humCanvas.requestPaint()
                        onDisponibleChanged: humCanvas.requestPaint()
                        property int hMax: appCtrl.sectorActual.humMax

                        Layout.fillWidth: true
                        Layout.leftMargin: 18; Layout.rightMargin: 18
                        Layout.preferredHeight: 90

                        Text {
                            x: Math.max(0, Math.min(humWidget.width - width, humWidget.width * (humWidget.hAct / 100) - width / 2))
                            y: 0
                            text: "Actual: " + (humWidget.disponible ? humWidget.hAct + "%" : "▲ " + appCtrl.lecturaSector.humTexto)
                            font.pixelSize: 16; font.bold: true
                            color: !humWidget.disponible ? "#92400E"
                                 : (humWidget.hAct < humWidget.hMin || humWidget.hAct > humWidget.hMax) ? "#C92A18" : "#111111"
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
                                if (humWidget.disponible) { // sin dato no se dibuja marcador (nunca un 0 falso)
                                    ctx.fillStyle = "#111111"
                                    ctx.fillRect(pad + tw * (humWidget.hAct / 100) - 2, pad, 4, th)
                                }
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
                    border.color: appCtrl.cambioRiego ? "#D97706" : "#111111"
                    border.width: appCtrl.cambioRiego ? 2.5 : 1.5

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 24; spacing: 10

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "RIEGO"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                            Rectangle {
                                visible: appCtrl.cambioRiego; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        GridLayout {
                            columns: 2; rowSpacing: 6; columnSpacing: 18
                            Text { text: "Válvula " + appCtrl.sectorActual.id; font.pixelSize: 19 }
                            Text { text: appCtrl.editValvula ? "ABIERTA" : "CERRADA"; font.pixelSize: 19; font.bold: true; color: appCtrl.editValvula ? "#2FA84F" : "#666666" }
                            Text { text: "Próximo Riego"; font.pixelSize: 19 }
                            Text {
                                text: appCtrl.editRiego === 0 ? "Desactivado" : appCtrl.sectorActual.proximoRiego
                                font.pixelSize: 19; font.bold: true; color: appCtrl.editRiego === 0 ? "#666666" : "#2FA84F"
                            }
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.fillWidth: true; spacing: 10
                            Rectangle {
                                Layout.preferredWidth: 162; Layout.preferredHeight: 48; radius: 14
                                color: appCtrl.editValvula ? "#FBB03B" : "#5CC6F7"
                                border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: appCtrl.editValvula ? "CERRAR VÁLVULA" : "ABRIR VÁLVULA"; font.pixelSize: 14; font.bold: true }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.toggleEditValvula() }
                            }
                            Item { Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                color: appCtrl.editRiego > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editRiego > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditRiego(appCtrl.editRiego - 5) }
                            }
                            Text { Layout.preferredWidth: 70; horizontalAlignment: Text.AlignHCenter; text: appCtrl.editRiego + " min"; font.pixelSize: 18; font.bold: true }
                            Rectangle {
                                Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                color: appCtrl.editRiego < 60 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editRiego < 60; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditRiego(appCtrl.editRiego + 5) }
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 26
                    color: "#FFFFFF"
                    border.color: appCtrl.cambioCosecha ? "#D97706" : "#111111"
                    border.width: appCtrl.cambioCosecha ? 2.5 : 1.5

                    ColumnLayout {
                        anchors.fill: parent; anchors.margins: 24; spacing: 10

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "COSECHA"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                            Rectangle {
                                visible: appCtrl.cambioCosecha; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.alignment: Qt.AlignHCenter; spacing: 10
                            Rectangle {
                                Layout.preferredWidth: 48; Layout.preferredHeight: 48; radius: 12
                                color: appCtrl.editCosecha > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; enabled: appCtrl.editCosecha > 0; cursorShape: Qt.PointingHandCursor
                                    onClicked: appCtrl.setEditCosecha(appCtrl.editCosecha - 50)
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
                                    Component.onCompleted: text = String(appCtrl.editCosecha)
                                    onTextEdited: {
                                        appCtrl.resetInactividad()
                                        var v = parseInt(text)
                                        if (!isNaN(v)) appCtrl.setEditCosecha(v)
                                    }
                                    onEditingFinished: text = String(appCtrl.editCosecha)
                                }
                            }
                            Text { text: "KG"; font.pixelSize: 20; font.bold: true }
                            Rectangle {
                                Layout.preferredWidth: 48; Layout.preferredHeight: 48; radius: 12
                                color: appCtrl.editCosecha < 5000 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 24; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent; enabled: appCtrl.editCosecha < 5000; cursorShape: Qt.PointingHandCursor
                                    onClicked: appCtrl.setEditCosecha(appCtrl.editCosecha + 50)
                                }
                            }
                        }

                        Text { Layout.alignment: Qt.AlignHCenter; text: "Ajuste ±50 kg o entrada directa (0–5000 kg)"; font.pixelSize: 13; color: "#555555" }
                        Item { Layout.fillHeight: true }
                    }
                }
            }

            // Barra global común (Gestalt)
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 62

                Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: "#8E8E8E" }

                Text {
                    anchors.left: parent.left; anchors.right: btnGuardar.left; anchors.rightMargin: 16
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    text: appCtrl.resumenCambiosSector
                    font.pixelSize: 15; font.bold: appCtrl.hayCambiosSector
                    color: appCtrl.hayCambiosSector ? "#111111" : "#444444"
                    elide: Text.ElideRight
                }

                Rectangle {
                    id: btnGuardar
                    width: 268; height: 50
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 25
                    color: appCtrl.hayCambiosSector ? "#34C759" : "#B8D9BF"
                    border.color: appCtrl.hayCambiosSector ? "#111111" : "#555555"
                    border.width: appCtrl.hayCambiosSector ? 2 : 1.5
                    Text { anchors.centerIn: parent; text: "GUARDAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: appCtrl.hayCambiosSector ? "#111111" : "#4A5D4E" }
                    MouseArea {
                        anchors.fill: parent; enabled: appCtrl.hayCambiosSector; cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            cosechaInput.focus = false
                            appCtrl.solicitarGuardarCambiosSector()
                        }
                    }
                }

                Rectangle {
                    visible: appCtrl.hayCambiosSector
                    width: 148; height: 44
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 22
                    color: "#DCDCDC"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.descartarCambiosSector() }
                }
            }
        }
    }
}