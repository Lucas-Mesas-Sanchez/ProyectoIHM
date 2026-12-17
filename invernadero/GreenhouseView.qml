import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#C4C4C4"

    property int naveIndex: 1

    readonly property var navesIniciales: [
        { corto: "INV 1", cultivo: "Tomate",   temp: 20.3, consignaTemp: 18, modoManual: false, ventanas: 20, calefaccion: true,  mallas: 0, avisoActivo: false, avisoTexto: "", avisoDetalles: [], sectores: ["SECTOR A", "SECTOR B", "SECTOR C"] },
        { corto: "INV 2", cultivo: "Tomate",   temp: 2.4,  consignaTemp: 14, modoManual: false, ventanas: 35, calefaccion: false, mallas: 0, avisoActivo: true,  avisoTexto: "AVISO INV 2: SENSOR DE HUMEDAD SIN DATOS", avisoDetalles: ["Invernadero: INV 2 (Sector B)", "Sensor: S-H2", "Última lectura: 04:10 (44% HR)"], sectores: ["SECTOR A", "SECTOR B", "SECTOR C"] },
        { corto: "INV 3", cultivo: "Pimiento", temp: 20.3, consignaTemp: 19, modoManual: false, ventanas: 10, calefaccion: true,  mallas: 0, avisoActivo: false, avisoTexto: "", avisoDetalles: [], sectores: ["SECTOR A", "SECTOR B", "SECTOR C"] }
    ]

    property var naves: navesIniciales.slice()
    readonly property var naveData: naves[naveIndex]
    readonly property string naveCorta: naveData ? naveData.corto : ""

    property int editConsigna: 14
    property bool editManual: false
    property int editVentanas: 35
    property bool editCalefaccion: false
    property int editMallas: 0
    property var pendiente: null

    property int descartarToken: 0
    property int resetToken: 0
    property int revisarAvisoToken: 0
    property int aplicarToken: 0

    readonly property bool cambioClima: naveData && editConsigna !== naveData.consignaTemp
    readonly property bool cambioAct: naveData && (editManual !== naveData.modoManual || editVentanas !== naveData.ventanas || editCalefaccion !== naveData.calefaccion || editMallas !== naveData.mallas)
    readonly property bool hayCambios: cambioClima || cambioAct

    readonly property string resumenCambios: {
        if (!naveData) return ""
        var p = []
        if (editConsigna !== naveData.consignaTemp) p.push("Consigna")
        if (editManual !== naveData.modoManual) p.push("Modo")
        if (editVentanas !== naveData.ventanas) p.push("Ventanas")
        if (editCalefaccion !== naveData.calefaccion) p.push("Calefacción")
        if (editMallas !== naveData.mallas) p.push("Mallas")
        return p.length ? "Pendiente: " + p.join(" · ") : "Sin cambios pendientes"
    }

    onNaveDataChanged: {
        if (!naveData) return
        editConsigna = naveData.consignaTemp
        editManual = naveData.modoManual
        editVentanas = naveData.ventanas
        editCalefaccion = naveData.calefaccion
        editMallas = naveData.mallas
    }

    onDescartarTokenChanged: {
        pendiente = null
        if (!naveData) return
        editConsigna = naveData.consignaTemp
        editManual = naveData.modoManual
        editVentanas = naveData.ventanas
        editCalefaccion = naveData.calefaccion
        editMallas = naveData.mallas
    }

    onResetTokenChanged: {
        pendiente = null
        naves = navesIniciales.slice()
        var d = naves[naveIndex]
        if (!d) return
        editConsigna = d.consignaTemp
        editManual = d.modoManual
        editVentanas = d.ventanas
        editCalefaccion = d.calefaccion
        editMallas = d.mallas
    }

    onRevisarAvisoTokenChanged: {
        if (!naveData) return
        var c = naves.slice()
        var o = c[naveIndex]
        c[naveIndex] = {
            corto: o.corto, cultivo: o.cultivo, temp: o.temp,
            consignaTemp: o.consignaTemp, modoManual: o.modoManual,
            ventanas: o.ventanas, calefaccion: o.calefaccion, mallas: o.mallas,
            avisoActivo: false, avisoTexto: o.avisoTexto, avisoDetalles: o.avisoDetalles,
            sectores: o.sectores
        }
        naves = c
    }

    onAplicarTokenChanged: {
        if (!pendiente || !naveData) return
        var c = naves.slice()
        var o = c[naveIndex]
        c[naveIndex] = {
            corto: o.corto, cultivo: o.cultivo, temp: o.temp,
            consignaTemp: pendiente.consignaTemp, modoManual: pendiente.modoManual,
            ventanas: pendiente.ventanas, calefaccion: pendiente.calefaccion, mallas: pendiente.mallas,
            avisoActivo: o.avisoActivo, avisoTexto: o.avisoTexto, avisoDetalles: o.avisoDetalles,
            sectores: o.sectores
        }
        pendiente = null
        naves = c
    }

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
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.revisarAvisoToken++ }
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
                        model: root.naves
                        Item {
                            required property int index
                            required property var modelData
                            property bool activa: root.naveIndex === index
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
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestSwitchNave(index, root.hayCambios) }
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
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestBack(root.hayCambios) }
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
                    border.color: root.cambioClima ? "#D97706" : "#111111"
                    border.width: root.cambioClima ? 2.5 : 1.5

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 22
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "CLIMA"; font.pixelSize: 22; font.bold: true; Layout.fillWidth: true }
                            Rectangle {
                                visible: root.cambioClima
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
                                    text: (root.naveData ? root.naveData.temp : 0).toFixed(1) + "°C"
                                    font.pixelSize: 52; fontSizeMode: Text.Fit; minimumPixelSize: 34; font.bold: true
                                    color: (root.naveData && root.naveData.temp < 5) ? "#C92A18" : "#111111"
                                }
                            }

                            ColumnLayout {
                                spacing: 6
                                Text { Layout.alignment: Qt.AlignHCenter; text: "Consigna mín."; font.pixelSize: 15; color: "#555555" }
                                RowLayout {
                                    spacing: 8
                                    Rectangle {
                                        Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                        color: root.editConsigna > 8 ? "#1C5CF2" : "#A8B8E0"
                                        border.color: "#111111"; border.width: 1.5
                                        Text { anchors.centerIn: parent; text: "−"; font.pixelSize: 24; font.bold: true; color: "#FFFFFF" }
                                        MouseArea { anchors.fill: parent; enabled: root.editConsigna > 8; cursorShape: Qt.PointingHandCursor; onClicked: root.editConsigna-- }
                                    }
                                    Text { Layout.preferredWidth: 54; horizontalAlignment: Text.AlignHCenter; text: root.editConsigna + "°C"; font.pixelSize: 22; font.bold: true }
                                    Rectangle {
                                        Layout.preferredWidth: 46; Layout.preferredHeight: 46; radius: 12
                                        color: root.editConsigna < 35 ? "#1C5CF2" : "#A8B8E0"
                                        border.color: "#111111"; border.width: 1.5
                                        Text { anchors.centerIn: parent; text: "+"; font.pixelSize: 24; font.bold: true; color: "#FFFFFF" }
                                        MouseArea { anchors.fill: parent; enabled: root.editConsigna < 35; cursorShape: Qt.PointingHandCursor; onClicked: root.editConsigna++ }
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
                    border.color: root.cambioAct ? "#D97706" : "#111111"
                    border.width: root.cambioAct ? 2.5 : 1.5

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
                                visible: root.cambioAct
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
                                    color: !root.editManual ? "#34C759" : "transparent"
                                    border.color: !root.editManual ? "#111111" : "transparent"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "AUTOMÁTICO"; font.pixelSize: 15; font.bold: true }
                                    MouseArea {
                                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            root.editManual = false
                                            root.editVentanas = root.naveData.ventanas
                                            root.editCalefaccion = root.naveData.calefaccion
                                            root.editMallas = root.naveData.mallas
                                        }
                                    }
                                }
                                Rectangle {
                                    Layout.fillWidth: true; Layout.fillHeight: true; radius: 12
                                    color: root.editManual ? "#FBB03B" : "transparent"
                                    border.color: root.editManual ? "#111111" : "transparent"; border.width: 1.5
                                    Text { anchors.centerIn: parent; text: "MANUAL"; font.pixelSize: 15; font.bold: true }
                                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.editManual = true }
                                }
                            }
                        }

                        // Ventanas
                        RowLayout {
                            Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                            Text { text: "Ventanas cenitales"; font.pixelSize: 18; Layout.fillWidth: true; elide: Text.ElideRight }
                            Rectangle {
                                visible: root.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: root.editVentanas > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editVentanas > 0; cursorShape: Qt.PointingHandCursor; onClicked: root.editVentanas = Math.max(0, root.editVentanas - 5) }
                            }
                            Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: root.editVentanas + "%"; font.pixelSize: 19; font.bold: root.editManual }
                            Rectangle {
                                visible: root.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: root.editVentanas < 100 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editVentanas < 100; cursorShape: Qt.PointingHandCursor; onClicked: root.editVentanas = Math.min(100, root.editVentanas + 5) }
                            }
                        }

                        // Calefacción
                        RowLayout {
                            Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                            Text { text: "Calefacción"; font.pixelSize: 18; Layout.fillWidth: true }
                            Rectangle {
                                Layout.preferredWidth: root.editManual ? 98 : 56; Layout.preferredHeight: 44; radius: 12
                                color: root.editManual ? (root.editCalefaccion ? "#34C759" : "#C6C6C6") : "transparent"
                                border.color: root.editManual ? "#111111" : "transparent"; border.width: 1.5
                                Text {
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.right: root.editManual ? undefined : parent.right
                                    anchors.horizontalCenter: root.editManual ? parent.horizontalCenter : undefined
                                    text: root.editCalefaccion ? "ON" : "OFF"
                                    font.pixelSize: 19; font.bold: root.editManual || root.editCalefaccion
                                    color: root.editManual ? "#111111" : (root.editCalefaccion ? "#2FA84F" : "#444444")
                                }
                                MouseArea { anchors.fill: parent; enabled: root.editManual; cursorShape: Qt.PointingHandCursor; onClicked: root.editCalefaccion = !root.editCalefaccion }
                            }
                        }

                        // Mallas
                        RowLayout {
                            Layout.fillWidth: true; Layout.preferredHeight: 44; spacing: 6
                            Text { text: "Mallas"; font.pixelSize: 18; Layout.fillWidth: true }
                            Rectangle {
                                visible: root.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: root.editMallas > 0 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "−"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editMallas > 0; cursorShape: Qt.PointingHandCursor; onClicked: root.editMallas = Math.max(0, root.editMallas - 10) }
                            }
                            Text { Layout.preferredWidth: 56; horizontalAlignment: Text.AlignRight; text: root.editMallas + "%"; font.pixelSize: 19; font.bold: root.editManual }
                            Rectangle {
                                visible: root.editManual; Layout.preferredWidth: 44; Layout.preferredHeight: 44; radius: 10
                                color: root.editMallas < 100 ? "#1C5CF2" : "#A8B8E0"; border.color: "#111111"; border.width: 1.5
                                Text { anchors.centerIn: parent; text: "+"; color: "#FFFFFF"; font.pixelSize: 22; font.bold: true }
                                MouseArea { anchors.fill: parent; enabled: root.editMallas < 100; cursorShape: Qt.PointingHandCursor; onClicked: root.editMallas = Math.min(100, root.editMallas + 10) }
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
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.requestSelectSector(index, root.hayCambios) }
                            }
                        }
                    }
                }
            }

            // Barra global común (Gestalt) fuera de CLIMA y ACTUADORES
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 58

                Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 1.5; color: "#8E8E8E" }

                Text {
                    anchors.left: parent.left; anchors.right: btnAplicar.left; anchors.rightMargin: 16
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    text: root.resumenCambios
                    font.pixelSize: 15; font.bold: root.hayCambios
                    color: root.hayCambios ? "#111111" : "#444444"
                    elide: Text.ElideRight
                }

                Rectangle {
                    id: btnAplicar
                    width: 268; height: 48
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 24
                    color: root.hayCambios ? "#34C759" : "#B8D9BF"
                    border.color: root.hayCambios ? "#111111" : "#555555"
                    border.width: root.hayCambios ? 2 : 1.5
                    Text { anchors.centerIn: parent; text: "APLICAR CAMBIOS"; font.pixelSize: 17; font.bold: true; color: root.hayCambios ? "#111111" : "#4A5D4E" }
                    MouseArea {
                        anchors.fill: parent; enabled: root.hayCambios; cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var lista = []
                            if (root.editConsigna !== root.naveData.consignaTemp) lista.push("Consigna: " + root.naveData.consignaTemp + "°C → " + root.editConsigna + "°C")
                            if (root.editManual !== root.naveData.modoManual) lista.push("Modo: " + (root.naveData.modoManual ? "MANUAL" : "AUTO") + " → " + (root.editManual ? "MANUAL" : "AUTO"))
                            if (root.editVentanas !== root.naveData.ventanas) lista.push("Ventanas: " + root.naveData.ventanas + "% → " + root.editVentanas + "%")
                            if (root.editCalefaccion !== root.naveData.calefaccion) lista.push("Calefacción: " + (root.naveData.calefaccion ? "ON" : "OFF") + " → " + (root.editCalefaccion ? "ON" : "OFF"))
                            if (root.editMallas !== root.naveData.mallas) lista.push("Mallas: " + root.naveData.mallas + "% → " + root.editMallas + "%")
                            root.pendiente = { consignaTemp: root.editConsigna, modoManual: root.editManual, ventanas: root.editVentanas, calefaccion: root.editCalefaccion, mallas: root.editMallas }
                            root.requestApply(lista)
                        }
                    }
                }

                Rectangle {
                    visible: root.hayCambios
                    width: 148; height: 44
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: 4
                    radius: 22
                    color: "#DCDCDC"; border.color: "#111111"; border.width: 1.5
                    Text { anchors.centerIn: parent; text: "DESCARTAR"; font.pixelSize: 15; font.bold: true }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.descartarToken++ }
                }
            }
        }
    }
}