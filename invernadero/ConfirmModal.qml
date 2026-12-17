import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#B8FFFFFF"

    property string titulo: "¿APLICAR NUEVA CONFIGURACIÓN?"
    property var detalles: []
    property string textoConfirmar: "CONFIRMAR Y\nAPLICAR"
    property string textoCancelar: "CANCELAR"
    property bool esDestructivo: false

    signal confirmed()
    signal cancelled()

    MouseArea { anchors.fill: parent }

    Rectangle {
        width: 620
        height: Math.min(460, Math.max(294, 218 + Math.max(76, detallesCol.implicitHeight)))
        anchors.centerIn: parent
        radius: 30
        color: "#FFFFFF"
        border.color: "#111111"
        border.width: 2.5

        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 74
                radius: 28
                color: root.esDestructivo ? "#C93629" : "#1C5CF2"
                border.color: "#111111"
                border.width: 2

                Text {
                    anchors.centerIn: parent
                    width: parent.width - 36
                    text: root.titulo
                    font.pixelSize: 20; fontSizeMode: Text.Fit; minimumPixelSize: 16; font.bold: true
                    color: "#FFFFFF"; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap
                }
            }

            ColumnLayout {
                Layout.fillWidth: true; Layout.fillHeight: true
                Layout.margins: 22; spacing: 18

                Rectangle {
                    Layout.fillWidth: true; Layout.fillHeight: true
                    radius: 16; color: "#C6C6C6"; border.color: "#111111"; border.width: 1.5
                    clip: true

                    Flickable {
                        id: flick
                        anchors.fill: parent; anchors.margins: 16
                        contentWidth: width
                        contentHeight: detallesCol.implicitHeight
                        boundsBehavior: Flickable.StopAtBounds
                        clip: true

                        ColumnLayout {
                            id: detallesCol
                            width: flick.width
                            spacing: 8
                            Repeater {
                                model: root.detalles
                                Text {
                                    required property string modelData
                                    Layout.fillWidth: true
                                    text: "•  " + modelData
                                    font.pixelSize: 17; font.bold: true; wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true; spacing: 20
                    Rectangle {
                        Layout.preferredWidth: 196; Layout.preferredHeight: 58; radius: 18
                        color: "#C6C6C6"; border.color: "#111111"; border.width: 2
                        Text { anchors.centerIn: parent; text: root.textoCancelar; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 16; font.bold: true }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.cancelled() }
                    }
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 58; radius: 22
                        color: root.esDestructivo ? "#EE4B3C" : "#34C759"
                        border.color: "#111111"; border.width: 2
                        Text { anchors.centerIn: parent; text: root.textoConfirmar; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 16; font.bold: true }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.confirmed() }
                    }
                }
            }
        }
    }
}