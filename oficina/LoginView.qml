import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#F2F4F7"

    signal loginOk(string nombre)
    property bool errorVisible: false

    Rectangle {
        width: 400
        height: col.implicitHeight + 56
        anchors.centerIn: parent
        radius: 10
        color: "#FFFFFF"
        border.color: "#D1D5DB"

        ColumnLayout {
            id: col
            anchors.fill: parent
            anchors.margins: 28
            spacing: 12

            Text { text: "Invernaderos Oficina"; font.pixelSize: 22; font.bold: true; color: "#111827"; Layout.alignment: Qt.AlignHCenter }
            Text { text: "Identifícate para continuar"; font.pixelSize: 13; color: "#6B7280"; Layout.alignment: Qt.AlignHCenter; Layout.bottomMargin: 8 }

            Text { text: "Usuario"; font.pixelSize: 13; font.bold: true; color: "#374151" }
            Rectangle {
                Layout.fillWidth: true; Layout.preferredHeight: 38; radius: 6
                color: "#FFFFFF"; border.color: userIn.activeFocus ? "#1D4ED8" : "#D1D5DB"
                TextInput {
                    id: userIn
                    anchors.fill: parent; anchors.leftMargin: 10; anchors.rightMargin: 10
                    verticalAlignment: TextInput.AlignVCenter
                    text: "mruiz"; font.pixelSize: 14
                    onTextEdited: root.errorVisible = false
                }
            }

            Text { text: "Contraseña"; font.pixelSize: 13; font.bold: true; color: "#374151" }
            Rectangle {
                Layout.fillWidth: true; Layout.preferredHeight: 38; radius: 6
                color: "#FFFFFF"; border.color: passIn.activeFocus ? "#1D4ED8" : "#D1D5DB"
                TextInput {
                    id: passIn
                    anchors.fill: parent; anchors.leftMargin: 10; anchors.rightMargin: 10
                    verticalAlignment: TextInput.AlignVCenter
                    text: "1234"; echoMode: TextInput.Password; font.pixelSize: 14
                    onTextEdited: root.errorVisible = false
                }
            }

            // Solo aparece si fallan las credenciales (CU11a: prueba con vacío o "error")
            Rectangle {
                visible: root.errorVisible
                Layout.fillWidth: true; Layout.preferredHeight: 34; radius: 6
                color: "#FEF2F2"; border.color: "#FCA5A5"
                Text {
                    anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10
                    text: "✕  Usuario o contraseña incorrectos."
                    font.pixelSize: 13; color: "#B91C1C"
                }
            }

            Rectangle {
                Layout.fillWidth: true; Layout.preferredHeight: 40; Layout.topMargin: 6; radius: 6
                color: "#1D4ED8"
                Text { anchors.centerIn: parent; text: "Entrar"; font.pixelSize: 14; font.bold: true; color: "#FFFFFF" }
                MouseArea {
                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (userIn.text.trim() === "" || passIn.text === "" || passIn.text === "error") {
                            root.errorVisible = true
                        } else {
                            root.errorVisible = false
                            root.loginOk(userIn.text === "mruiz" ? "Marta Ruiz" : userIn.text)
                        }
                    }
                }
            }

            Text {
                Layout.alignment: Qt.AlignHCenter; Layout.topMargin: 6
                text: "¿Problemas para entrar? Contacta con el administrador"
                font.pixelSize: 12; color: "#6B7280"
            }
        }
    }
}