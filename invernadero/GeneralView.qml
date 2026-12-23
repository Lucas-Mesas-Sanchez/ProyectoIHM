import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: Tema.fondo

    property int pendientesRec: 0

    signal selectNave(int index)
    signal openRecommendations()
    signal logout()

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 72
            color: Tema.cabecera

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                anchors.rightMargin: 18
                spacing: 12

                Text {
                    text: appCtrl.operarioActivo
                    font.pixelSize: 20
                    font.bold: true
                    color: Tema.sobreOscuro
                    elide: Text.ElideRight
                    Layout.maximumWidth: 160
                }

                Rectangle {
                    Layout.preferredHeight: 46
                    Layout.preferredWidth: recTxt.implicitWidth + 28
                    radius: 14
                    color: root.pendientesRec > 0 ? Tema.aviso : Tema.superficie
                    border.color: Tema.borde
                    border.width: 1.5
                    Text {
                        id: recTxt
                        anchors.centerIn: parent
                        text: "Recomendaciones (" + root.pendientesRec + ")"
                        font.pixelSize: 15
                        font.bold: true
                        color: Tema.texto
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openRecommendations() }
                }

                Item { Layout.fillWidth: true }
                Text { text: appCtrl.fechaHora; font.pixelSize: 15; font.bold: true; color: Tema.sobreOscuro }

                Rectangle {
                    Layout.preferredWidth: 130
                    Layout.preferredHeight: 46
                    radius: 14
                    color: "transparent"
                    border.color: Tema.borde
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "TEST ALARMA"; font.pixelSize: 14; font.bold: true; color: Tema.sobreOscuro }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.dispararAlarmaTest() }
                }

                Rectangle {
                    Layout.preferredWidth: 160
                    Layout.preferredHeight: 48
                    radius: 14
                    color: Tema.superficie
                    border.color: Tema.borde
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "CERRAR SESIÓN"; font.pixelSize: 15; font.bold: true; color: Tema.accion }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.logout() }
                }
            }
            Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 2; color: Tema.texto }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 42
            color: Tema.franja
            Text {
                anchors.centerIn: parent
                text: appCtrl.exteriorTexto
                font.pixelSize: 18
                font.bold: true
                color: appCtrl.tempExt <= 0 ? Tema.aviso : Tema.sobreOscuro
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 20
            spacing: 20

            Repeater {
                model: appCtrl.navesList

                Rectangle {
                    required property int index
                    required property var modelData
                    property bool aviso: modelData.estado === "AVISO"

                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 28
                    color: Tema.superficie
                    border.color: aviso ? Tema.aviso : Tema.borde
                    border.width: aviso ? 4 : 1.5

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 12

                        RowLayout {
                            Layout.fillWidth: true
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 2
                                Text {
                                    Layout.fillWidth: true
                                    text: modelData.nombre
                                    font.pixelSize: 18
                                    fontSizeMode: Text.Fit
                                    minimumPixelSize: 14
                                    font.bold: true
                                }
                                Text { text: "(" + modelData.cultivo + ")"; font.pixelSize: 16; color: Tema.textoSuave }
                            }
                            Rectangle {
                                Layout.preferredWidth: 74
                                Layout.preferredHeight: 34
                                radius: 12
                                color: aviso ? Tema.aviso : Tema.okSuave
                                Text { anchors.centerIn: parent; text: modelData.estado; font.pixelSize: 14; font.bold: true }
                            }
                        }

                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1.5; color: Tema.borde }

                        Text { text: "Interior"; font.pixelSize: 16; color: Tema.textoSuave }
                        Text {
                            Layout.fillWidth: true
                            readonly property var lectura: appCtrl.lecturasNaves[index]
                            text: lectura.tempTexto
                            font.pixelSize: 52
                            fontSizeMode: Text.Fit
                            minimumPixelSize: 36
                            font.bold: true
                            color: !lectura.tempOk ? Tema.avisoTexto : lectura.temp < 5 ? Tema.critico : Tema.texto
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Calefacción"; font.pixelSize: 18; Layout.fillWidth: true }
                            Text { text: modelData.calefaccion ? "ON" : "OFF"; font.pixelSize: 19; font.bold: true; color: modelData.calefaccion ? Tema.ok : Tema.textoSuave }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Mallas"; font.pixelSize: 18; Layout.fillWidth: true }
                            Text { text: modelData.mallas + "%"; font.pixelSize: 19; font.bold: true }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 48
                            radius: 14
                            color: Tema.accion
                            Text { anchors.centerIn: parent; text: "DETALLES"; font.pixelSize: 17; font.bold: true; color: Tema.sobreOscuro }
                        }
                    }

                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.selectNave(index) }
                }
            }
        }
    }
}