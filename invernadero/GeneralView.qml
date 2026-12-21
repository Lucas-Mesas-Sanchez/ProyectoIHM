import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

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
            color: "#696969"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                anchors.rightMargin: 18
                spacing: 12

                Text {
                    text: appCtrl.operarioActivo
                    font.pixelSize: 20
                    font.bold: true
                    color: "#FFFFFF"
                    elide: Text.ElideRight
                    Layout.maximumWidth: 160
                }

                Rectangle {
                    Layout.preferredHeight: 46
                    Layout.preferredWidth: recTxt.implicitWidth + 28
                    radius: 14
                    color: root.pendientesRec > 0 ? "#FBB03B" : "#C6C6C6"
                    border.color: "#111111"
                    border.width: 1.5
                    Text {
                        id: recTxt
                        anchors.centerIn: parent
                        text: "Recomendaciones (" + root.pendientesRec + ")"
                        font.pixelSize: 15
                        font.bold: true
                        color: "#111111"
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.openRecommendations() }
                }

                Item { Layout.fillWidth: true }
                Text { text: appCtrl.fechaHora; font.pixelSize: 15; font.bold: true; color: "#FFFFFF" }

                Rectangle {
                    Layout.preferredWidth: 130
                    Layout.preferredHeight: 46
                    radius: 14
                    color: "#E02410"
                    border.color: "#111111"
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "TEST ALARMA"; font.pixelSize: 14; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.dispararAlarmaTest() }
                }

                Rectangle {
                    Layout.preferredWidth: 160
                    Layout.preferredHeight: 48
                    radius: 14
                    color: "#1C5CF2"
                    border.color: "#111111"
                    border.width: 1.5
                    Text { anchors.centerIn: parent; text: "CERRAR SESIÓN"; font.pixelSize: 15; font.bold: true; color: "#FFFFFF" }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.logout() }
                }
            }
            Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 2; color: "#111111" }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 42
            color: "#3A3A3A"
            Text {
                anchors.centerIn: parent
                text: "EXTERIOR:  " + appCtrl.tempExt.toFixed(1) + "°C   |   " + appCtrl.humExt + "% HR   |   " + appCtrl.radExt + " W/m²"
                font.pixelSize: 18
                font.bold: true
                color: appCtrl.tempExt <= 0 ? "#FFF200" : "#FFFFFF"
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
                    color: "#FFFFFF"
                    border.color: "#111111"
                    border.width: aviso ? 3 : 1.5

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
                                Text { text: "(" + modelData.cultivo + ")"; font.pixelSize: 16; color: "#444444" }
                            }
                            Rectangle {
                                Layout.preferredWidth: 74
                                Layout.preferredHeight: 34
                                radius: 12
                                color: aviso ? "#FBB03B" : "#34C759"
                                border.color: "#111111"
                                border.width: 1.5
                                Text { anchors.centerIn: parent; text: modelData.estado; font.pixelSize: 14; font.bold: true }
                            }
                        }

                        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1.5; color: "#D0D0D0" }

                        Text { text: "Interior"; font.pixelSize: 16; color: "#333333" }
                        Text {
                            Layout.fillWidth: true
                            text: modelData.temp.toFixed(1) + "°C"
                            font.pixelSize: 52
                            fontSizeMode: Text.Fit
                            minimumPixelSize: 36
                            font.bold: true
                            color: aviso ? "#C92A18" : "#111111"
                        }

                        Item { Layout.fillHeight: true }

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "Calefacción"; font.pixelSize: 18; Layout.fillWidth: true }
                            Text { text: modelData.calefaccion ? "ON" : "OFF"; font.pixelSize: 19; font.bold: true; color: modelData.calefaccion ? "#2FA84F" : "#555555" }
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
                            color: "#1C5CF2"
                            border.color: "#111111"
                            border.width: 1.5
                            Text { anchors.centerIn: parent; text: "ENTRAR"; font.pixelSize: 17; font.bold: true; color: "#FFFFFF" }
                        }
                    }

                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.selectNave(index) }
                }
            }
        }
    }
}