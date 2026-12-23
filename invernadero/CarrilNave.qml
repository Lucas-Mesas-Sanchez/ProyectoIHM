import QtQuick

// Carril común del invernadero: vista general y sectores, siempre accesibles.
// El elemento activo toma el color del fondo y se une a su contenido.
Rectangle {
    id: root
    implicitWidth: 148
    color: Tema.carril

    readonly property bool enSector: appCtrl.pantallaActual === 3

    component Pestana: Rectangle {
        property string texto
        property bool activa
        signal pulsada()

        width: activa ? 138 : 128
        height: 72
        topLeftRadius: 14; bottomLeftRadius: 14
        topRightRadius: activa ? 0 : 14; bottomRightRadius: activa ? 0 : 14
        color: activa ? Tema.fondo : Tema.superficie
        border.color: Tema.bordeControl
        border.width: activa ? 0 : 1.5

        Rectangle { visible: activa; x: 8; width: 5; height: 40; radius: 2.5; anchors.verticalCenter: parent.verticalCenter; color: Tema.accion }
        Text {
            anchors.centerIn: parent
            text: texto; horizontalAlignment: Text.AlignHCenter
            font.pixelSize: activa ? 18 : 16; font.bold: true
            color: activa ? Tema.texto : Tema.accion
        }
        MouseArea { anchors.fill: parent; enabled: !activa; cursorShape: Qt.PointingHandCursor; onClicked: pulsada() }
    }

    Column {
        anchors.fill: parent
        anchors.topMargin: 16
        anchors.leftMargin: 10
        spacing: 10

        Pestana { texto: "GENERAL"; activa: !root.enSector; onPulsada: appCtrl.solicitarVolverANave() }

        Text { text: "SECTORES"; font.pixelSize: 15; font.bold: true; color: Tema.textoSuave; leftPadding: 6; topPadding: 6 }

        Repeater {
            model: appCtrl.sectoresList
            Pestana {
                required property int index
                required property var modelData
                texto: modelData.nombre
                activa: root.enSector && appCtrl.sectorSeleccionado === index
                onPulsada: root.enSector ? appCtrl.solicitarCambiarSector(index) : appCtrl.solicitarIrASector(index)
            }
        }
    }
}
