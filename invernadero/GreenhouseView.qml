import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: Tema.fondo

    property int naveIndex: 1
    onNaveIndexChanged: appCtrl.naveSeleccionada = naveIndex

    readonly property var naveData: appCtrl.naveActual
    readonly property string naveCorta: naveData ? naveData.corto : ""

    property int descartarToken: 0
    property int resetToken: 0
    property int revisarAvisoToken: 0
    property int aplicarToken: 0

    onDescartarTokenChanged: appCtrl.descartarCambiosNave()
    onResetTokenChanged: appCtrl.resetNaves()
    onRevisarAvisoTokenChanged: appCtrl.ocultarAvisoNave()
    onAplicarTokenChanged: appCtrl.aplicarCambiosNave()

    signal requestApply(var cambiosTexto)
    signal requestBack(bool hayCambios)
    signal reviewAviso(string tituloDiag, var detallesDiag)

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Banner amarillo por invernadero
        Rectangle {
            visible: root.naveData ? root.naveData.avisoActivo : false
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            color: Tema.aviso

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 22
                anchors.rightMargin: 16
                spacing: 12

                Text {
                    text: root.naveData ? root.naveData.avisoTexto : ""
                    font.pixelSize: 17
                    font.bold: true
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }

                Rectangle {
                    Layout.preferredWidth: 140
                    Layout.preferredHeight: 38
                    radius: 12
                    color: Tema.accion
                    Text { anchors.centerIn: parent; text: "REVISAR"; font.pixelSize: 14; font.bold: true; color: Tema.sobreOscuro }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.reviewAviso("DIAGNÓSTICO · " + root.naveCorta, root.naveData.avisoDetalles)
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 38
                    Layout.preferredHeight: 38
                    color: "transparent"
                    Text { anchors.centerIn: parent; text: "✕"; font.pixelSize: 22; font.bold: true; color: Tema.texto }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.ocultarAvisoNave() }
                }
            }
        }

        CabeceraNave { Layout.fillWidth: true; onVolver: root.requestBack(appCtrl.hayCambios) }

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
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                spacing: 10

                RowLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    spacing: 16

                    // CLIMA
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 1
                        Layout.fillHeight: true
                        radius: 26
                        color: Tema.superficie
                        border.color: appCtrl.cambioClima ? Tema.accion : Tema.borde
                        border.width: appCtrl.cambioClima ? 2.5 : 1.5

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 22
                            spacing: 8

                            RowLayout {
                                Layout.fillWidth: true
                                Text { text: "CLIMA"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                                Rectangle {
                                    visible: appCtrl.cambioClima
                                    Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                    color: Tema.accionSuave; border.color: Tema.accion; border.width: 1
                                    Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: Tema.accion }
                                }
                            }

                            Item { Layout.fillHeight: true }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 12

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Text { text: "Temperatura actual"; font.pixelSize: 15; color: Tema.textoSuave }
                                    Text {
                                        Layout.fillWidth: true
                                        readonly property var lectura: appCtrl.lecturasNaves[appCtrl.naveSeleccionada]
                                        text: lectura.tempTexto
                                        font.pixelSize: 52; fontSizeMode: Text.Fit; minimumPixelSize: 34; font.bold: true
                                        color: !lectura.tempOk ? Tema.avisoTexto : lectura.temp < 5 ? Tema.critico : Tema.texto
                                    }
                                }

                                ColumnLayout {
                                    spacing: 6
                                    Text { Layout.alignment: Qt.AlignHCenter; text: "Consigna mín."; font.pixelSize: 15; color: Tema.textoSuave }
                                    RowLayout {
                                        spacing: 8
                                        Rectangle {
                                            Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                            color: appCtrl.editConsigna > 8 ? Tema.accion : Tema.inactivo
                                            Text { anchors.centerIn: parent; text: "−"; font.pixelSize: 24; font.bold: true; color: Tema.sobreOscuro }
                                            MouseArea { anchors.fill: parent; enabled: appCtrl.editConsigna > 8; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditConsigna(appCtrl.editConsigna - 1) }
                                        }
                                        Text { Layout.preferredWidth: 54; horizontalAlignment: Text.AlignHCenter; text: appCtrl.editConsigna + "°C"; font.pixelSize: 22; font.bold: true }
                                        Rectangle {
                                            Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                            color: appCtrl.editConsigna < 35 ? Tema.accion : Tema.inactivo
                                            Text { anchors.centerIn: parent; text: "+"; font.pixelSize: 24; font.bold: true; color: Tema.sobreOscuro }
                                            MouseArea { anchors.fill: parent; enabled: appCtrl.editConsigna < 35; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditConsigna(appCtrl.editConsigna + 1) }
                                        }
                                    }
                                }
                            }

                            Item { Layout.fillHeight: true }
                        }
                    }

                    // ACTUADORES
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 1
                        Layout.fillHeight: true
                        radius: 26
                        color: Tema.superficie
                        border.color: appCtrl.cambioAct ? Tema.accion : Tema.borde
                        border.width: appCtrl.cambioAct ? 2.5 : 1.5

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 22
                            anchors.rightMargin: 22
                            anchors.topMargin: 12
                            anchors.bottomMargin: 12
                            spacing: 6

                            RowLayout {
                                Layout.fillWidth: true
                                Text { text: "ACTUADORES"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                                Rectangle {
                                    visible: appCtrl.cambioAct
                                    Layout.preferredWidth: 98; Layout.preferredHeight: 24; radius: 10
                                    color: Tema.accionSuave; border.color: Tema.accion; border.width: 1
                                    Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: Tema.accion }
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 42
                                radius: 14
                                color: Tema.hundido
                                border.color: Tema.borde
                                border.width: 1.5

                                RowLayout {
                                    anchors.fill: parent
                                    spacing: 0
                                    Rectangle {
                                        Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                                        color: !appCtrl.editManual ? Tema.accion : "transparent"
                                        Text { anchors.centerIn: parent; text: "AUTOMÁTICO"; font.pixelSize: 15; font.bold: true; color: !appCtrl.editManual ? Tema.sobreOscuro : Tema.texto }
                                        MouseArea {
                                            anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                            onClicked: appCtrl.setEditManual(false)
                                        }
                                    }
                                    Rectangle {
                                        Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                                        color: appCtrl.editManual ? Tema.accion : "transparent"
                                        Text { anchors.centerIn: parent; text: "MANUAL"; font.pixelSize: 15; font.bold: true; color: appCtrl.editManual ? Tema.sobreOscuro : Tema.texto }
                                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditManual(true) }
                                    }
                                }
                            }

                            // Ventanas
                            RowLayout {
                                Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                                Text { text: "Ventanas cenitales"; font.pixelSize: 18; Layout.fillWidth: true; elide: Text.ElideRight }
                                Rectangle {
                                    visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                    color: appCtrl.editVentanas > 0 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "−"; color: Tema.sobreOscuro; font.pixelSize: 22; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editVentanas > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditVentanas(appCtrl.editVentanas - 5) }
                                }
                                Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: appCtrl.editVentanas + "%"; font.pixelSize: 19; font.bold: appCtrl.editManual }
                                Rectangle {
                                    visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                    color: appCtrl.editVentanas < 100 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "+"; color: Tema.sobreOscuro; font.pixelSize: 22; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editVentanas < 100; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditVentanas(appCtrl.editVentanas + 5) }
                                }
                            }

                            // Calefacción
                            RowLayout {
                                Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                                Text { text: "Calefacción"; font.pixelSize: 18; Layout.fillWidth: true }
                                Rectangle {
                                    Layout.preferredWidth: appCtrl.editManual ? 98 : 56; Layout.preferredHeight: 44; radius: 12
                                    color: appCtrl.editManual ? (appCtrl.editCalefaccion ? Tema.accion : Tema.superficie) : "transparent"
                                    border.color: appCtrl.editManual ? Tema.accion : "transparent"; border.width: 1.5
                                    Text {
                                        anchors.centerIn:parent
                                        text: appCtrl.editCalefaccion ? "ON" : "OFF"
                                        font.pixelSize: 19; font.bold: appCtrl.editManual || appCtrl.editCalefaccion
                                        color: appCtrl.editManual ? (appCtrl.editCalefaccion ? Tema.sobreOscuro : Tema.accion) : (appCtrl.editCalefaccion ? Tema.ok : Tema.textoSuave)
                                    }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editManual; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.toggleEditCalefaccion() }
                                }
                            }

                            // Mallas
                            RowLayout {
                                Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                                Text { text: "Mallas"; font.pixelSize: 18; Layout.fillWidth: true }
                                Rectangle {
                                    visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                    color: appCtrl.editMallas > 0 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "−"; color: Tema.sobreOscuro; font.pixelSize: 22; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editMallas > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditMallas(appCtrl.editMallas - 10) }
                                }
                                Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: appCtrl.editMallas + "%"; font.pixelSize: 19; font.bold: appCtrl.editManual }
                                Rectangle {
                                    visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                    color: appCtrl.editMallas < 100 ? Tema.accion : Tema.inactivo
                                    Text { anchors.centerIn: parent; text: "+"; color: Tema.sobreOscuro; font.pixelSize: 22; font.bold: true }
                                    MouseArea { anchors.fill: parent; enabled: appCtrl.editMallas < 100; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditMallas(appCtrl.editMallas + 10) }
                                }
                            }
                        }
                    }
                }

                // Barra global común (Gestalt)
                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 58

                    Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: Tema.borde }

                    Text {
                        anchors.left: parent.left; anchors.right: btnAplicar.left; anchors.rightMargin: 16
                        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                        text: appCtrl.resumenCambios
                        font.pixelSize: 15; font.bold: appCtrl.hayCambios
                        color: appCtrl.hayCambios ? Tema.texto : Tema.textoSuave
                        elide: Text.ElideRight
                    }

                    Rectangle {
                        id: btnAplicar
                        width: 268; height: 48
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                        radius: 24
                        color: appCtrl.hayCambios ? Tema.accion : Tema.inactivo
                        Text { anchors.centerIn: parent; text: "APLICAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: appCtrl.hayCambios ? Tema.sobreOscuro : Tema.textoInactivo }
                        MouseArea {
                            anchors.fill:parent
                            enabled: appCtrl.hayCambios
                            cursorShape: Qt.PointingHandCursor
                            onClicked: appCtrl.solicitarAplicarCambiosNave()
                        }
                    }

                    Rectangle {
                        visible: appCtrl.hayCambios
                        width: 148; height: 44
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                        radius: 22
                        color: Tema.superficie; border.color: Tema.accion; border.width: 2
                        Text { color: Tema.accion; anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.descartarCambiosNave() }
                    }
                }
            }
        }
    }
}
