import QtQuick
import QtQuick.Layouts

// Cabecera común del invernadero y sus sectores: permite cambiar de invernadero desde ambas.
Rectangle {
    id: root
    implicitHeight: 72
    color: Tema.cabecera

    signal volver()

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 26
        anchors.rightMargin: 16
        spacing: 12

        Text {
            text: appCtrl.naveActual.corto.replace("INV ", "INV. ") + " - " + appCtrl.naveActual.cultivo
            font.pixelSize: 21
            font.bold: true
            color: Tema.sobreOscuro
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
                        color: Tema.fondo
                        border.color: activa ? Tema.fondo : Tema.texto
                        border.width: 1.5
                        Rectangle { visible: activa; anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 20; color: Tema.fondo }
                        Text {
                            anchors.centerIn: parent
                            text: modelData.corto + (modelData.avisoActivo ? " !" : "")
                            font.pixelSize: activa ? 21 : 17
                            font.bold: true
                        }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: appCtrl.solicitarCambiarNave(index) }
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }

        Rectangle {
            Layout.preferredWidth: 160
            Layout.preferredHeight: 48
            radius: 14
            color: Tema.superficie
            border.color: Tema.borde
            border.width: 1.5
            Text { anchors.centerIn: parent; text: "< VOLVER"; font.pixelSize: 17; font.bold: true; color: Tema.accion }
            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.volver() }
        }
    }
    Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 2; color: Tema.texto }
}
