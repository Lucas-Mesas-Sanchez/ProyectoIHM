import QtQuick
import QtQuick.Layouts

Rectangle{
    id:root
    color:Tema.fondo

    // PIN también desde teclado físico (fila superior y teclado numérico):
    // dígitos, Retroceso borra, Supr/Esc limpia, Intro entra. Mismas acciones que los botones.
    focus: visible
    onVisibleChanged: if (visible) forceActiveFocus()
    Keys.onPressed: (event) => {
        if (event.text.length === 1 && event.text >= "0" && event.text <= "9") {
            appCtrl.agregarDigitoPin(event.text)
        } else if (event.key === Qt.Key_Backspace) {
            appCtrl.borrarDigitoPin()
        } else if (event.key === Qt.Key_Delete || event.key === Qt.Key_Escape) {
            appCtrl.limpiarPin()
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            appCtrl.intentarLogin()
        } else {
            return
        }
        event.accepted = true
    }

    ColumnLayout{
        anchors.fill:parent
        anchors.margins:20
        anchors.bottomMargin: 10
        spacing: 10

        RowLayout{
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 28

            //Operarios disponibles
            Rectangle{
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 30
                color: Tema.superficie
                border.color: Tema.borde
                border.width: 1.5

                ColumnLayout{
                    anchors.fill:parent
                    anchors.margins: 26
                    spacing: 18

                    Text{
                        text: "OPERARIOS"
                        font.pixelSize: 26
                        font.bold: true
                        Layout.alignment: Qt.AlignCenter
                    }

                    Repeater{
                        model: appCtrl.operarios

                        Rectangle{
                            required property int index
                            required property string modelData
                            property bool sel: appCtrl.operarioIndex === index

                            Layout.fillWidth: true
                            Layout.preferredHeight: 82
                            radius: 16
                            color: sel ? Tema.accionSuave : Tema.superficie
                            border.color: sel ? Tema.accion : Tema.bordeControl
                            border.width: sel ? 3 : 1.5

                            RowLayout{
                                anchors.fill: parent
                                anchors.margins: 20
                                spacing: 14

                                Rectangle{
                                    Layout.preferredWidth: 40
                                    Layout.preferredHeight: 40
                                    radius: 20
                                    color: sel ? Tema.accion : Tema.bordeControl
                                    Text{
                                        anchors.centerIn: parent
                                        text: modelData.charAt(0)
                                        color: Tema.sobreOscuro
                                        font.pixelSize: 20
                                        font.bold: true
                                    }
                                }

                                Text{
                                    text: modelData
                                    font.pixelSize: 23
                                    font.weight: Font.Medium
                                    color: Tema.texto
                                    Layout.fillWidth: true
                                    horizontalAlignment: Text.AlignHCenter
                                }

                                Item{ Layout.preferredWidth: 40}
                            }

                            MouseArea{
                                anchors.fill:parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: appCtrl.operarioIndex = index
                            }
                        }
                    }

                    Item{ Layout.fillHeight: true}
                }
            }

            //PIN
            Rectangle{
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 30
                color: Tema.superficie
                border.color: Tema.borde
                border.width: 1.5

                ColumnLayout{
                    anchors.fill:parent
                    anchors.margins: 22
                    spacing: 12

                    Text{
                        text: "PIN"
                        font.pixelSize: 26
                        font.bold: true
                        Layout.alignment: Qt.AlignHCenter
                    }

                    RowLayout{
                        Layout.alignment: Qt.AlignHCenter
                        spacing: 14

                        Repeater{
                            model: 4
                            Rectangle{
                                required property int index
                                Layout.preferredWidth: 74
                                Layout.preferredHeight: 64
                                radius: 10
                                color: Tema.hundido
                                border.color: appCtrl.codigoPin.length === index ? Tema.accion : Tema.bordeControl
                                border.width: appCtrl.codigoPin.length === index ? 2.5: 1.5
                                Rectangle{
                                    anchors.centerIn: parent
                                    width: 22
                                    height: 22
                                    radius: 11
                                    color: Tema.texto
                                    visible: index < appCtrl.codigoPin.length
                                }
                            }
                        }
                    }

                    Text{
                        Layout.alignment: Qt.AlignHCenter
                        text: "Prototipo: cualquier PIN de 4 dígitos"
                        font.pixelSize: 13
                        color: Tema.textoSuave
                    }

                    GridLayout{
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        columns: 3
                        rowSpacing: 10
                        columnSpacing: 14

                        Repeater{
                            model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "BORRAR", "0", "OK"]

                            Rectangle{
                                required property string modelData
                                property bool esOk: modelData == "OK"
                                property bool esBorrar: modelData == "BORRAR"
                                property bool okActivo: !esOk ||appCtrl.codigoPin.length === 4

                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.minimumHeight: 54
                                radius: 16
                                border.color: esOk ? "transparent" : Tema.bordeControl
                                border.width: km.pressed ? 2.5 : 1.5
                                color: esOk ? (okActivo ? Tema.accion : Tema.inactivo) : km.pressed ? Tema.accionPulsada : esBorrar ? Tema.superficie : Tema.accionSuave

                                Text{
                                   anchors.centerIn: parent
                                   text: modelData
                                   font.pixelSize: esBorrar ? 16 : 24
                                   font.bold: true
                                   color: esOk ? (okActivo ? Tema.sobreOscuro : Tema.textoInactivo) : Tema.texto
                                }

                                MouseArea{
                                    id: km
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    enabled: okActivo
                                    onClicked: {
                                        if(esBorrar){
                                            appCtrl.borrarDigitoPin()
                                        }else if (esOk){
                                            appCtrl.intentarLogin()
                                        }else{
                                            appCtrl.agregarDigitoPin(modelData)
                                        }
                                    }
                                    onPressAndHold: if(esBorrar) appCtrl.limpiarPin()
                                }
                            }
                        }
                    }
                }
            }
        }

        RowLayout{
            Layout.fillWidth: true
            Layout.preferredHeight: 36

            Rectangle{
                Layout.preferredWidth: 180
                Layout.preferredHeight: 34
                radius: 12
                color: "transparent"
                border.color: Tema.bordeControl
                border.width: 1.5

                Text{
                    anchors.centerIn: parent
                    text: "TEST: Simular Alarma"
                    font.pixelSize: 13
                    font.bold: true
                    color: Tema.textoSuave
                }

                MouseArea{
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: appCtrl.dispararAlarmaTest()
                }
            }

            Item{ Layout.fillWidth: true}
            Text{text: "BORRAR: -1 dígito · Mantén: Limpiar"; font.pixelSize: 12; color: Tema.textoSuave}
        }
    }
}
