import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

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

    signal requestSwitchNave(int index, bool hayCambios)
    signal requestSelectSector(int sectorIndex, bool hayCambios)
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
            color: "#FFF200"
            border.color: "#111111"
            border.width: 2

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
                    color: "#1C5CF2"
                    border.color: "#111111"
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "REVISAR"; font.pixelSize: 14; font.bold: true; color: "#FFFFFF" }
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
                    Text { anchors.centerIn: parent; text: "✕"; font.pixelSize: 22; font.bold: true; color: "#111111" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.ocultarAvisoNave() }
                }
            }
        }

        // Cabecera con pestañas
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 72
            color: "#696969"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 26
                anchors.rightMargin: 16
                spacing: 12

                Text {
                    text: root.naveCorta.replace("INV ", "INV. ") + " - " + (root.naveData ? root.naveData.cultivo : "")
                    font.pixelSize: 21
                    font.bold: true
                    color: "#FFFFFF"
                    Layout.preferredWidth: 210
                    elide: Text.ElideRight
                }

                Item { Layout.fillWidth: true }

                RowLayout {
                    Layout.alignment: Qt.AlignBottom
                    spacing: 10
                    Repeater {
                        model: appCtrl.navesList
                        Item {
                            required property int index
                            required property var modelData
                            property bool activa: appCtrl.naveSeleccionada === index
                            Layout.preferredWidth: activa ? 156 : 122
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
                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.corto + (modelData.avisoActivo ? " !" : "")
                                    font.pixelSize: activa ? 21 : 17
                                    font.bold: true
                                }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestSwitchNave(index, appCtrl.hayCambios) }
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    Layout.preferredWidth: 160
                    Layout.preferredHeight: 48
                    radius: 14
                    color: "#1C5CF2"
                    border.color: "#111111"
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "< VOLVER"; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestBack(appCtrl.hayCambios) }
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
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 24

                // CLIMA
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 26
                    color: "#FFFFFF"
                    border.color: appCtrl.cambioClima ? "#D97706" : "#111111"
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
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12

                            ColumnLayout {
                                Layout.fillWidth: true
                                Text { text: "Temperatura actual"; font.pixelSize: 15; color: "#555555" }
                                Text {
                                    Layout.fillWidth: true
                                    readonly property var lectura: appCtrl.lecturasNaves[appCtrl.naveSeleccionada]
                                    text: lectura.tempTexto
                                    font.pixelSize: 52; fontSizeMode: Text.Fit; minimumPixelSize: 34; font.bold: true
                                    color: !lectura.tempOk ? "#92400E" : lectura.temp < 5 ? "#C92A18" : "#111111"
                                }
                            }

                            ColumnLayout {
                                spacing: 6
                                Text { Layout.alignment: Qt.AlignHCenter; text: "Consigna mín."; font.pixelSize: 15; color: "#555555" }
                                RowLayout {
                                    spacing: 8
                                    Rectangle {
                                        Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                        color: appCtrl.editConsigna > 8 ? "#1C5CF2" : "#A8B8E0"
                                        border.color: "#111111"; border.width: 1.5
                                        Text { anchors.centerIn: parent; text: "−"; font.pixelSize: 24; font.bold: true; color: "#FFFFFF" }
                                        MouseArea { anchors.fill: parent; enabled: appCtrl.editConsigna > 8; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditConsigna(appCtrl.editConsigna - 1) }
                                    }
                                    Text { Layout.preferredWidth: 54; horizontalAlignment: Text.AlignHCenter; text: appCtrl.editConsigna + "°C"; font.pixelSize: 22; font.bold: true }
                                    Rectangle {
                                        Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                        color: appCtrl.editConsigna < 35 ? "#1C5CF2" : "#A8B8E0"
                                        border.color: "#111111"; border.width: 1.5
                                        Text { anchors.centerIn: parent; text: "+"; font.pixelSize: 24; font.bold: true; color: "#FFFFFF" }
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
                    Layout.fillHeight: true
                    radius: 26
                    color: "#FFFFFF"
                    border.color: appCtrl.cambioAct ? "#D97706" : "#111111"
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
                                color: "#FDE68A"; border.color: "#B45309"; border.width: 1
                                Text { anchors.centerIn: parent; text: "Modificado"; font.pixelSize: 12; font.bold: true; color: "#78350F" }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 42
                            radius: 14
                            color: "#C4C4C4"
                            border.color: "#111111"
                            border.width: 1.5

                            RowLayout {
                                anchors.fill: parent
                                spacing: 0
                                Rectangle {
                                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                                    color: !appCtrl.editManual ? "#34C759" : "transparent"
                                    border.color: !appCtrl.editManual ? "#111111" : "transparent"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "AUTOMÁTICO"; font.pixelSize: 15; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                        onClicked: appCtrl.setEditManual(false)
                                    }
                                }
                                Rectangle {
                                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                                    color: appCtrl.editManual ? "#FBB03B" : "transparent"
                                    border.color: appCtrl.editManual ? "#111111" : "transparent"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "MANUAL"; font.pixelSize: 15; font.bold: true }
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
                                color: appCtrl.editVentanas > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editVentanas > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditVentanas(appCtrl.editVentanas - 5) }
                            }
                            Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: appCtrl.editVentanas + "%"; font.pixelSize: 19; font.bold: appCtrl.editManual }
                            Rectangle {
                                visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: appCtrl.editVentanas < 100 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editVentanas < 100; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditVentanas(appCtrl.editVentanas + 5) }
                            }
                        }

                        // Calefacción
                        RowLayout {
                            Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                            Text { text: "Calefacción"; font.pixelSize: 18; Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: appCtrl.editManual ? 98 : 56; Layout.preferredHeight: 44; radius: 12
                                color: appCtrl.editManual ? (appCtrl.editCalefaccion ? "#34C759" : "#EE4B3C") : "transparent"
                                border.color: appCtrl.editManual ? "#111111" : "transparent"; border.width: 1.5
                                Text {
                                    anchors.centerIn:parent
                                    text: appCtrl.editCalefaccion ? "ON" : "OFF"
                                    font.pixelSize: 19; font.bold: appCtrl.editManual || appCtrl.editCalefaccion
                                    color: appCtrl.editManual ? "#111111" : (appCtrl.editCalefaccion ? "#2FA84F" : "#C92A18")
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
                                color: appCtrl.editMallas > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editMallas > 0; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditMallas(appCtrl.editMallas - 10) }
                            }
                            Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: appCtrl.editMallas + "%"; font.pixelSize: 19; font.bold: appCtrl.editManual }
                            Rectangle {
                                visible: appCtrl.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: appCtrl.editMallas < 100 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: appCtrl.editMallas < 100; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.setEditMallas(appCtrl.editMallas + 10) }
                            }
                        }
                    }
                }
            }

            // SECTORES
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 96
                radius: 24
                color: "#FFFFFF"
                border.color: "#111111"
                border.width: 1.5

                ColumnLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 28
                    anchors.rightMargin: 28
                    anchors.topMargin: 8
                    anchors.bottomMargin: 10
                    spacing: 6

                    Text { text: "SECTORES"; font.pixelSize: 19; font.bold: true }
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 28
                        Repeater {
                            model: root.naveData ? root.naveData.sectores : []
                            Rectangle {
                                required property int index
                                required property string modelData
                                Layout.fillWidth: true
                                Layout.preferredHeight: 46
                                radius: 14
                                color: "#1C5CF2"
                                border.color: "#111111"
                                border.width: 1.5
                                Text { anchors.centerIn: parent; text: modelData; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestSelectSector(index, appCtrl.hayCambios) }
                            }
                        }
                    }
                }
            }

            // Barra global común (Gestalt)
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 58

                Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: "#8E8E8E" }

                Text {
                    anchors.left: parent.left; anchors.right: btnAplicar.left; anchors.rightMargin: 16
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    text: appCtrl.resumenCambios
                    font.pixelSize: 15; font.bold: appCtrl.hayCambios
                    color: appCtrl.hayCambios ? "#111111" : "#444444"
                    elide: Text.ElideRight
                }

                Rectangle {
                    id: btnAplicar
                    width: 268; height: 48
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 24
                    color: appCtrl.hayCambios ? "#34C759" : "#B8D9BF"
                    border.color: appCtrl.hayCambios ? "#111111" : "#555555"
                    border.width: appCtrl.hayCambios ? 2 : 1.5
                    Text { anchors.centerIn: parent; text: "APLICAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: appCtrl.hayCambios ? "#111111" : "#4A5D4E" }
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
                    color: "#DCDCDC"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.descartarCambiosNave() }
                }
            }
        }
    }
}