import QtQuick
import QtQuick.Layouts

Window {
    id: app
    width: 1366
    height: 768
    minimumWidth: 1180
    minimumHeight: 680
    visible: true
    title: qsTr("Invernaderos Oficina")

    property string usuario: ""
    property int vista: 0 // 0:Login, 1:Inicio, 2:Histórico, 3:Comparador, 4:Alarmas, 5:Recomendaciones
    property string toastMsg: ""

    readonly property var tabs: ["Inicio", "Histórico", "Comparador", "Alarmas", "Recomendaciones"]

    Timer { id: toastTimer; interval: 2500; onTriggered: app.toastMsg = "" }

    Rectangle {
        anchors.fill: parent
        color: "#F2F4F7"

        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            // Barra de navegación superior común (C-O1 a C-O5)
            Rectangle {
                visible: app.vista > 0
                Layout.fillWidth: true
                Layout.preferredHeight: 54
                color: "#FFFFFF"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 20
                    anchors.rightMargin: 20
                    spacing: 8

                    Text { text: "Invernaderos Oficina"; font.pixelSize: 17; font.bold: true; color: "#111827"; Layout.rightMargin: 18 }

                    Repeater {
                        model: app.tabs
                        Rectangle {
                            required property int index
                            required property string modelData
                            property bool activa: app.vista === index + 1
                            Layout.preferredHeight: 34
                            Layout.preferredWidth: tabTxt.implicitWidth + 24
                            radius: 6
                            color: activa ? "#1D4ED8" : "transparent"

                            Text {
                                id: tabTxt
                                anchors.centerIn: parent
                                text: modelData
                                font.pixelSize: 14
                                font.bold: activa
                                color: activa ? "#FFFFFF" : "#374151"
                            }
                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: app.vista = index + 1
                            }
                        }
                    }

                    Item { Layout.fillWidth: true }

                    Text { text: app.usuario + " · Técnica"; font.pixelSize: 13; color: "#4B5563"; Layout.rightMargin: 8 }

                    Rectangle {
                        Layout.preferredWidth: 108; Layout.preferredHeight: 32; radius: 6
                        color: "#F3F4F6"; border.color: "#D1D5DB"
                        Text { anchors.centerIn: parent; text: "Cerrar sesión"; font.pixelSize: 13; color: "#111827" }
                        MouseArea {
                            anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                            onClicked: { app.usuario = ""; app.vista = 0 }
                        }
                    }
                }

                Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 1; color: "#D1D5DB" }
            }

            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: app.vista

                // 0: C-O0
                LoginView {
                    onLoginOk: (nombre) => { app.usuario = nombre; app.vista = 1 }
                }

                // 1: C-O1
                DashboardView {
                    onOpenHistory: (nave) => { histView.naveSel = nave; app.vista = 2 }
                    onOpenComparator: (nave) => { compView.naveSel = nave; app.vista = 3 }
                    onOpenAlarms: app.vista = 4
                    onOpenNewRec: { recView.origenNota = ""; app.vista = 5 }
                }

                // 2: C-O2
                HistoryView {
                    id: histView
                    onNotify: (msg) => { app.toastMsg = msg; toastTimer.restart() }
                }

                // 3: C-O3
                ComparatorView {
                    id: compView
                    onOpenAlarms: app.vista = 4
                    onSendRec: (nave, sector) => {
                        recView.naveIdx = nave
                        recView.sectorIdx = sector
                        recView.origenNota = "Nave y sector rellenados desde el Comparador"
                        app.vista = 5
                    }
                }

                // 4: C-O4
                AlarmsView {
                    onNotify: (msg) => { app.toastMsg = msg; toastTimer.restart() }
                    onSendRecFromAlarm: (nave, sector) => {
                        recView.naveIdx = nave
                        recView.sectorIdx = sector
                        recView.origenNota = "Nave y sector rellenados desde Alarmas"
                        app.vista = 5
                    }
                }

                // 5: C-O5
                RecommendationsView {
                    id: recView
                    onNotify: (msg) => { app.toastMsg = msg; toastTimer.restart() }
                }
            }
        }

        // Toast global
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 18
            z: 50
            visible: app.toastMsg !== ""
            width: toastTxt.implicitWidth + 32
            height: 36
            radius: 18
            color: "#111827"
            Text { id: toastTxt; anchors.centerIn: parent; text: app.toastMsg; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
        }
    }
}