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

    Rectangle {
        anchors.fill: parent
        color: "#F2F4F7"

        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            // Barra de navegación superior común (C-O1 a C-O5)
            Rectangle {
                visible: officeCtrl.vista > 0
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
                        model: officeCtrl.tabs
                        Rectangle {
                            required property int index
                            required property string modelData
                            property bool activa: officeCtrl.vista === index + 1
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
                                onClicked: officeCtrl.vista = index + 1
                            }
                        }
                    }

                    Item { Layout.fillWidth: true }

                    Text { text: officeCtrl.usuario + " · Técnica"; font.pixelSize: 13; color: "#4B5563"; Layout.rightMargin: 8 }

                    Rectangle {
                        Layout.preferredWidth: 108; Layout.preferredHeight: 32; radius: 6
                        color: "#F3F4F6"; border.color: "#D1D5DB"
                        Text { anchors.centerIn: parent; text: "Cerrar sesión"; font.pixelSize: 13; color: "#111827" }
                        MouseArea {
                            anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                            onClicked: officeCtrl.cerrarSesion()
                        }
                    }
                }

                Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; height: 1; color: "#D1D5DB" }
            }

            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: officeCtrl.vista

                // 0: C-O0
                LoginView { }

                // 1: C-O1
                DashboardView {
                    onOpenHistory: (nave) => { officeCtrl.histNaveSel = nave; officeCtrl.vista = 2 }
                    onOpenComparator: (nave) => { officeCtrl.compNaveSel = nave; officeCtrl.vista = 3 }
                    onOpenAlarms: officeCtrl.vista = 4
                    onOpenNewRec: { officeCtrl.recOrigenNota = ""; officeCtrl.vista = 5 }
                }

                // 2: C-O2
                HistoryView {
                    onNotify: (msg) => officeCtrl.mostrarToast(msg)
                }

                // 3: C-O3
                ComparatorView {
                    onOpenAlarms: officeCtrl.vista = 4
                    onSendRec: (nave, sector) => {
                        officeCtrl.recNaveIdx = nave
                        officeCtrl.recSectorIdx = sector
                        officeCtrl.recOrigenNota = "Nave y sector rellenados desde el Comparador"
                        officeCtrl.vista = 5
                    }
                }

                // 4: C-O4
                AlarmsView {
                    onNotify: (msg) => officeCtrl.mostrarToast(msg)
                    onSendRecFromAlarm: (nave, sector) => {
                        officeCtrl.recNaveIdx = nave
                        officeCtrl.recSectorIdx = sector
                        officeCtrl.recOrigenNota = "Nave y sector rellenados desde Alarmas"
                        officeCtrl.vista = 5
                    }
                }

                // 5: C-O5
                RecommendationsView { }
            }
        }

        // Toast global
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 18
            z: 50
            visible: officeCtrl.toastMsg !== ""
            width: toastTxt.implicitWidth + 32
            height: 36
            radius: 18
            color: "#111827"
            Text { id: toastTxt; anchors.centerIn: parent; text: officeCtrl.toastMsg; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
        }
    }
}