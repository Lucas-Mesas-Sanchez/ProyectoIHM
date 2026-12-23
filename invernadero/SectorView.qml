import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: Tema.fondo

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

        CabeceraNave { Layout.fillWidth: true; onVolver: appCtrl.solicitarVolverANave() }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            CarrilNave { Layout.fillHeight: true }

            // Cuerpo principal
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                Layout.topMargin: 12
                Layout.bottomMargin: 10
                spacing: 12

                // HUMEDAD
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 150
                    radius: 26
                    color: Tema.superficie
                    border.color: Tema.borde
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
                                color: (!humWidget.disponible || humWidget.hAct < humWidget.hMin || humWidget.hAct > humWidget.hMax) ? Tema.avisoTexto : Tema.texto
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
                                    ctx.fillStyle = Tema.hundido; ctx.fill(); ctx.clip()
                                    ctx.fillStyle = Tema.okZona
                                    ctx.fillRect(pad + tw * (humWidget.hMin / 100), pad, tw * ((humWidget.hMax - humWidget.hMin) / 100), th)
                                    if (humWidget.disponible) { // sin dato no se dibuja marcador (nunca un 0 falso)
                                        ctx.fillStyle = Tema.texto
                                        ctx.fillRect(pad + tw * (humWidget.hAct / 100) - 2, pad, 4, th)
                                    }
                                    ctx.restore()
                                    ctx.beginPath(); ctx.roundedRect(pad, pad, tw, th, r, r)
                                    ctx.strokeStyle = Tema.bordeControl; ctx.lineWidth = 1.5; ctx.stroke()
                                }
                            }

                            Text {
                                id: lblMin
                                x: Math.max(0, Math.min(humWidget.width - width - 68, humWidget.width * (humWidget.hMin / 100) - width / 2))
                                y: 66
                                text: "Mín " + humWidget.hMin + "%"
                                font.pixelSize: 15; color: Tema.textoSuave
                            }
                            Text {
                                x: Math.max(lblMin.x + lblMin.width + 12, Math.min(humWidget.width - width, humWidget.width * (humWidget.hMax / 100) - width / 2))
                                y: 66
                                text: "Máx " + humWidget.hMax + "%"
                                font.pixelSize: 15; color: Tema.textoSuave
                            }
                        }
                    }
                }

                // RIEGO | COSECHA
                RowLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    spacing: 16

                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.fillHeight: true; radius: 26
                        color: Tema.superficie
                        border.color: appCtrl.cambioRiego ? Tema.accion : Tema.borde
                        border.width: appCtrl.cambioRiego ? 2.5 : 1.5

                        ColumnLayout {
                            anchors.fill: parent; anchors.margins: 18; spacing: 10

                            RowLayout {
                                Layout.fillWidth: true
                                Text { text: "RIEGO"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                                Rectangle {
                                    visible: appCtrl.cambioRiego; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                    color: Tema.accionSuave; border.color: Tema.accion; border.width: 1
                                    Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: Tema.accion }
                                }
                            }

                            GridLayout {
                                columns: 2; rowSpacing: 6; columnSpacing: 18
                                Text { text: "Válvula " + appCtrl.sectorActual.id; font.pixelSize: 19 }
                                Text { text: appCtrl.editValvula ? "ABIERTA" : "CERRADA"; font.pixelSize: 19; font.bold: true; color: appCtrl.editValvula ? Tema.ok : Tema.textoSuave }
                                Text { text: "Próximo Riego"; font.pixelSize: 19 }
                                Text {
                                    text: appCtrl.editRiego === 0 ? "Desactivado" : appCtrl.sectorActual.proximoRiego
                                    font.pixelSize: 19; font.bold: true; color: appCtrl.editRiego === 0 ? Tema.textoSuave : Tema.ok
                                }
                            }

                            Item { Layout.fillHeight: true }

                            RowLayout {
                                Layout.fillWidth: true; spacing: 10
                                Rectangle {
                                    Layout.preferredWidth: 162; Layout.preferredHeight: 48; radius: 14
                                    color: Tema.superficie
                                    border.color: Tema.accion; border.width: 2
                                    Text { anchors.centerIn: parent; text: appCtrl.editValvula ? "CERRAR VÁLVULA" : "ABRIR VÁLVULA"; font.pixelSize: 14; font.bold: true; color: Tema.accion }
                                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.toggleEditValvula() }
                                }
                                Item { Layout.fillWidth: true }
                                Rectangle {
                                    Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                    color: appCtrl.editRiego > 0 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "−"; color: Tema.sobreOscuro; font.pixelSize: 24; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editRiego > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditRiego(appCtrl.editRiego - 5) }
                                }
                                Text { Layout.preferredWidth: 70; horizontalAlignment: Text.AlignHCenter; text: appCtrl.editRiego + " min"; font.pixelSize: 18; font.bold: true }
                                Rectangle {
                                    Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                    color: appCtrl.editRiego < 60 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "+"; color: Tema.sobreOscuro; font.pixelSize: 24; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editRiego < 60; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditRiego(appCtrl.editRiego + 5) }
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.fillHeight: true; radius: 26
                        color: Tema.superficie
                        border.color: appCtrl.cambioCosecha ? Tema.accion : Tema.borde
                        border.width: appCtrl.cambioCosecha ? 2.5 : 1.5

                        ColumnLayout {
                            anchors.fill: parent; anchors.margins: 18; spacing: 10

                            RowLayout {
                                Layout.fillWidth: true
                                Text { text: "COSECHA"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                                Rectangle {
                                    visible: appCtrl.cambioCosecha; Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                    color: Tema.accionSuave; border.color: Tema.accion; border.width: 1
                                    Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: Tema.accion }
                                }
                            }

                            Item { Layout.fillHeight: true }

                            RowLayout {
                                Layout.alignment: Qt.AlignHCenter; spacing: 10
                                Rectangle {
                                    Layout.preferredWidth: 48; Layout.preferredHeight: 48; radius: 12
                                    color: appCtrl.editCosecha > 0 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "−"; color: Tema.sobreOscuro; font.pixelSize: 24; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; enabled: appCtrl.editCosecha > 0; cursorShape: Qt.PointingHandCursor
                                        onClicked: appCtrl.setEditCosecha(appCtrl.editCosecha - 50)
                                    }
                                }
                                Rectangle {
                                    Layout.preferredWidth: 150; Layout.preferredHeight: 54; radius: 14
                                    color: Tema.superficie; border.color: cosechaInput.activeFocus ? Tema.accion : Tema.bordeControl; border.width: 2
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
                                    color: appCtrl.editCosecha < 5000 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "+"; color: Tema.sobreOscuro; font.pixelSize: 24; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; enabled: appCtrl.editCosecha < 5000; cursorShape: Qt.PointingHandCursor
                                        onClicked: appCtrl.setEditCosecha(appCtrl.editCosecha + 50)
                                    }
                                }
                            }

                            Text { Layout.alignment: Qt.AlignHCenter; text: "Ajuste ±50 kg o entrada directa (0–5000 kg)"; font.pixelSize: 13; color: Tema.textoSuave }
                            Item { Layout.fillHeight: true }
                        }
                    }
                }

                // Barra global común (Gestalt)
                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 62

                    Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: Tema.borde }

                    Text {
                        anchors.left: parent.left; anchors.right: btnGuardar.left; anchors.rightMargin: 16
                        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                        text: appCtrl.resumenCambiosSector
                        font.pixelSize: 15; font.bold: appCtrl.hayCambiosSector
                        color: appCtrl.hayCambiosSector ? Tema.texto : Tema.textoSuave
                        elide: Text.ElideRight
                    }

                    Rectangle {
                        id: btnGuardar
                        width: 268; height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                        radius: 25
                        color: appCtrl.hayCambiosSector ? Tema.accion : Tema.inactivo
                        Text { anchors.centerIn: parent; text: "GUARDAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: appCtrl.hayCambiosSector ? Tema.sobreOscuro : Tema.textoInactivo }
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
                        color: Tema.superficie; border.color: Tema.accion; border.width: 2
                        Text { color: Tema.accion; anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.descartarCambiosSector() }
                    }
                }
            }
        }
    }
}
