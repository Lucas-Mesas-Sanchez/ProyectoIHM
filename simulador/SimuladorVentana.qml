import QtQuick
import QtQuick.Layouts

// Ventana de control del simulador. Solo usa la interfaz pública de `simulador`
// (propiedades e invocables); no toca la lógica de la aplicación.
Window {
    id: win
    width: 1040; height: 680
    minimumWidth: 960; minimumHeight: 620
    visible: true
    title: "Simulador de sensores · " + simuladorOrigen
    color: "#F3F4F6"

    property var sensores: simulador.sensores
    property var naves: simulador.naves
    property int numSensores: 0
    property int sel: 0
    readonly property var d: sensores[sel]
    property string mensaje: ""

    Component.onCompleted: { numSensores = simulador.sensores.length; cargarCampos() }
    onSelChanged: cargarCampos()

    function num(t) { return parseFloat(String(t).replace(",", ".")) }
    function fmt(v, dec) { return isNaN(v) ? "—" : Number(v).toFixed(dec) }
    function cargarCampos() {
        var s = simulador.sensores[sel]
        fMin.text = s.min; fMax.text = s.max
        fPeriodo.text = s.periodoMs; fRuido.text = s.ruido
        fManual.text = Number(s.valorManual).toFixed(s.decimales)
        fDelta.text = ""; fObjetivo.text = ""; fSegundos.text = "30"
        mensaje = ""
    }
    // Estado con icono + texto + color (nunca solo color).
    function colorEstado(e) { return e === "OK" ? "#166534" : e === "SIN_DATOS" ? "#92400E" : e === "ANOMALO" ? "#991B1B" : "#374151" }
    function fondoEstado(e) { return e === "OK" ? "#DCFCE7" : e === "SIN_DATOS" ? "#FEF3C7" : e === "ANOMALO" ? "#FEE2E2" : "#E5E7EB" }
    function iconoEstado(e) { return e === "OK" ? "●" : e === "SIN_DATOS" ? "▲" : e === "ANOMALO" ? "■" : "○" }
    function resumenNave(grupo) {
        var n = parseInt(grupo.replace("INV ", "")) - 1
        if (isNaN(n) || !naves[n]) return ""
        var nv = naves[n], riego = []
        for (var s = 0; s < nv.valvulas.length; ++s)
            if (nv.valvulas[s]) riego.push(String.fromCharCode(65 + s) + (nv.regando[s] ? "" : " (sin agua)"))
        return "Vent. " + nv.ventanas + "% · Calef. " + (nv.calefaccion ? (nv.calentando ? "ON (calentando)" : "ON") : "OFF")
               + " · Mallas " + nv.mallas + "% · Riego: " + (riego.length ? riego.join(", ") : "—")
    }

    component Boton: Rectangle {
        id: b
        property string texto
        property bool marcado: false
        property bool peligro: false
        property bool habilitado: true
        signal pulsado()
        implicitWidth: Math.max(64, lbl.implicitWidth + 22); implicitHeight: 32; radius: 7
        color: !habilitado ? "#E5E7EB" : marcado ? (peligro ? "#DC2626" : "#1C5CF2") : "#FFFFFF"
        border.color: marcado && habilitado ? color : "#9CA3AF"; border.width: 1
        Text {
            id: lbl; anchors.centerIn: parent; text: b.texto; font.pixelSize: 13; font.bold: true
            color: !b.habilitado ? "#9CA3AF" : b.marcado ? "#FFFFFF" : "#111827"
        }
        MouseArea { anchors.fill: parent; enabled: b.habilitado; cursorShape: Qt.PointingHandCursor; onClicked: b.pulsado() }
    }

    component Campo: Rectangle {
        property alias text: inp.text
        implicitWidth: 76; implicitHeight: 30; radius: 6; color: "#FFFFFF"
        border.color: inp.activeFocus ? "#1C5CF2" : "#9CA3AF"; border.width: 1
        TextInput {
            id: inp; anchors.fill: parent; anchors.leftMargin: 7; anchors.rightMargin: 7
            verticalAlignment: TextInput.AlignVCenter; font.pixelSize: 14; selectByMouse: true; clip: true
            validator: RegularExpressionValidator { regularExpression: /-?\d{0,5}([.,]\d{0,3})?/ }
        }
    }

    component Titulo: Text { font.pixelSize: 13; font.bold: true; color: "#374151"; Layout.topMargin: 6 }

    component Chip: Rectangle {
        property string estado
        property string texto
        implicitWidth: chipTxt.implicitWidth + 14; implicitHeight: 22; radius: 11
        color: win.fondoEstado(estado)
        Text { id: chipTxt; anchors.centerIn: parent; text: win.iconoEstado(parent.estado) + " " + parent.texto; font.pixelSize: 11; font.bold: true; color: win.colorEstado(parent.estado) }
    }

    ColumnLayout {
        anchors.fill: parent; anchors.margins: 12; spacing: 10

        // Cabecera
        RowLayout {
            Layout.fillWidth: true; spacing: 10
            Text { text: "SIMULADOR DE SENSORES"; font.pixelSize: 18; font.bold: true }
            Text { text: "· " + simuladorOrigen; font.pixelSize: 15; color: "#6B7280" }
            Item { Layout.fillWidth: true }
            Text { text: "Hora " + simulador.hora; font.pixelSize: 14; font.bold: true; color: simulador.enMarcha ? "#111827" : "#92400E" }
            Text { visible: !simulador.enMarcha; text: "▲ PAUSADO"; font.pixelSize: 13; font.bold: true; color: "#92400E" }
            Boton { texto: simulador.enMarcha ? "❚❚ Pausar" : "▶ Reanudar"; onPulsado: simulador.enMarcha = !simulador.enMarcha }
        }

        // Escenarios y fallos de planta (enunciado: helada, bomba averiada, corte de agua)
        Rectangle {
            Layout.fillWidth: true; implicitHeight: fallos.implicitHeight + 20; radius: 10
            color: "#FFFFFF"; border.color: "#D1D5DB"
            RowLayout {
                id: fallos
                anchors.fill: parent; anchors.margins: 10; spacing: 8
                Text { text: "Escenarios"; font.pixelSize: 13; font.bold: true }
                Boton { texto: "Provocar helada"; onPulsado: simulador.provocarHelada() }
                Boton { texto: "Restablecer clima"; onPulsado: simulador.restablecerClima() }
                Rectangle { width: 1; Layout.fillHeight: true; color: "#D1D5DB" }
                Text { text: "Fallos"; font.pixelSize: 13; font.bold: true }
                Boton {
                    texto: simulador.corteAgua ? "■ Corte de agua: SÍ" : "Corte de agua: no"
                    marcado: simulador.corteAgua; peligro: true
                    onPulsado: simulador.corteAgua = !simulador.corteAgua
                }
                Repeater {
                    model: simulador.numNaves
                    Boton {
                        required property int index
                        readonly property bool averiada: win.naves[index] ? win.naves[index].bombaAveriada : false
                        texto: "Bomba INV " + (index + 1) + (averiada ? ": ■ AVERIADA" : ": ok")
                        marcado: averiada; peligro: true
                        onPulsado: simulador.setBombaAveriada(index, !averiada)
                    }
                }
                Item { Layout.fillWidth: true }
            }
        }

        RowLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 10

            // Lista de sensores
            Rectangle {
                Layout.preferredWidth: 470; Layout.fillHeight: true; radius: 10
                color: "#FFFFFF"; border.color: "#D1D5DB"

                ListView {
                    id: lista
                    anchors.fill: parent; anchors.margins: 6; clip: true
                    model: win.numSensores // entero constante: los delegados no se recrean en cada lectura
                    delegate: Column {
                        id: fila
                        required property int index
                        readonly property var s: win.sensores[index]
                        readonly property bool cabecera: index === 0 || win.sensores[index - 1].grupo !== s.grupo
                        width: lista.width

                        Rectangle {
                            visible: fila.cabecera; width: parent.width; height: visible ? 30 : 0; color: "#F9FAFB"
                            Text {
                                anchors.verticalCenter: parent.verticalCenter; x: 6; width: parent.width - 12; elide: Text.ElideRight
                                text: "<b>" + fila.s.grupo + "</b>  <font color='#6B7280'>" + win.resumenNave(fila.s.grupo) + "</font>"
                                textFormat: Text.StyledText; font.pixelSize: 12
                            }
                        }
                        Rectangle {
                            width: parent.width; height: 34; radius: 6
                            color: win.sel === fila.index ? "#DBEAFE" : "transparent"
                            RowLayout {
                                anchors.fill: parent; anchors.leftMargin: 6; anchors.rightMargin: 8; spacing: 8
                                Chip { estado: fila.s.estado; texto: fila.s.estadoTexto; Layout.preferredWidth: 116 }
                                Text { text: fila.s.id; font.pixelSize: 13; font.bold: true; Layout.preferredWidth: 52 }
                                Text { text: fila.s.nombre; font.pixelSize: 13; elide: Text.ElideRight; Layout.fillWidth: true }
                                Text { visible: fila.s.manual; text: "MAN"; font.pixelSize: 10; font.bold: true; color: "#1C5CF2" }
                                Text { visible: fila.s.rampaActiva; text: "RAMPA"; font.pixelSize: 10; font.bold: true; color: "#B45309" }
                                Text { text: fila.s.valorTexto; font.pixelSize: 13; font.bold: true; horizontalAlignment: Text.AlignRight; Layout.preferredWidth: 96; color: win.colorEstado(fila.s.estado) }
                            }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: win.sel = fila.index }
                        }
                    }
                }
            }

            // Detalle del sensor seleccionado
            Rectangle {
                Layout.fillWidth: true; Layout.fillHeight: true; radius: 10
                color: "#FFFFFF"; border.color: "#D1D5DB"

                Flickable {
                    anchors.fill: parent; anchors.margins: 14; clip: true
                    contentHeight: detalle.implicitHeight

                    ColumnLayout {
                        id: detalle
                        width: parent.width; spacing: 6

                        RowLayout {
                            spacing: 10
                            Text { text: win.d.id + " · " + win.d.nombre; font.pixelSize: 17; font.bold: true }
                            Text { text: win.d.grupo; font.pixelSize: 13; color: "#6B7280" }
                        }
                        RowLayout {
                            spacing: 14
                            Chip { estado: win.d.estado; texto: win.d.estadoTexto }
                            Text { text: "Lectura: <b>" + win.d.valorTexto + "</b>"; textFormat: Text.StyledText; font.pixelSize: 14 }
                            Text { text: "Valor real: " + win.fmt(win.d.real, win.d.decimales) + " " + win.d.unidad; font.pixelSize: 13; color: "#6B7280" }
                        }
                        Text {
                            font.pixelSize: 12; color: "#6B7280"
                            text: "Última lectura válida: " + (isNaN(win.d.ultimaValida) ? "ninguna"
                                  : win.fmt(win.d.ultimaValida, win.d.decimales) + " " + win.d.unidad + " a las " + win.d.horaUltimaValida)
                        }

                        Titulo { text: "Estado del sensor" }
                        RowLayout {
                            spacing: 8
                            Boton { texto: win.d.activo ? "Activado" : "Desactivado"; marcado: win.d.activo; onPulsado: simulador.setActivo(win.d.id, !win.d.activo) }
                            Boton { texto: win.d.desconectado ? "▲ Desconectado" : "Conectado"; marcado: win.d.desconectado; peligro: true; onPulsado: simulador.setDesconectado(win.d.id, !win.d.desconectado) }
                            Boton { texto: win.d.anomalia ? "■ Lectura anómala: SÍ" : "Lectura anómala: no"; marcado: win.d.anomalia; peligro: true; onPulsado: simulador.setAnomalia(win.d.id, !win.d.anomalia) }
                        }

                        Titulo { text: "Generación de la lectura" }
                        RowLayout {
                            spacing: 8
                            Boton { texto: "AUTOMÁTICA"; marcado: !win.d.manual; onPulsado: simulador.setModoManual(win.d.id, false) }
                            Boton { texto: "MANUAL"; marcado: win.d.manual; onPulsado: { simulador.setModoManual(win.d.id, true); fManual.text = Number(simulador.sensor(win.d.id).valorManual).toFixed(win.d.decimales) } }
                            Item { width: 10 }
                            Boton { texto: "−"; habilitado: win.d.manual; onPulsado: { fManual.text = (win.num(fManual.text) - 1).toFixed(win.d.decimales); simulador.setValorManual(win.d.id, win.num(fManual.text)) } }
                            Campo { id: fManual }
                            Boton { texto: "+"; habilitado: win.d.manual; onPulsado: { fManual.text = (win.num(fManual.text) + 1).toFixed(win.d.decimales); simulador.setValorManual(win.d.id, win.num(fManual.text)) } }
                            Text { text: win.d.unidad; font.pixelSize: 13 }
                            Boton {
                                texto: "Fijar valor"; habilitado: win.d.manual
                                onPulsado: {
                                    var v = win.num(fManual.text)
                                    if (isNaN(v)) { win.mensaje = "Escribe un número para el valor manual."; return }
                                    simulador.setValorManual(win.d.id, v); win.mensaje = ""
                                }
                            }
                        }
                        Text { font.pixelSize: 12; color: "#6B7280"; text: "En manual se puede fijar un valor fuera de rango para probar cómo responde la aplicación." }

                        Titulo { text: "Configuración" }
                        GridLayout {
                            columns: 6; columnSpacing: 8; rowSpacing: 6
                            Text { text: "Rango mín."; font.pixelSize: 13 }
                            Campo { id: fMin }
                            Text { text: "máx."; font.pixelSize: 13 }
                            Campo { id: fMax }
                            Text { text: win.d.unidad; font.pixelSize: 13 }
                            Boton {
                                texto: "Aplicar rango"
                                onPulsado: win.mensaje = simulador.setRango(win.d.id, win.num(fMin.text), win.num(fMax.text))
                                           ? "" : "Rango no válido: el mínimo debe ser menor que el máximo."
                            }
                            Text { text: "Periodo"; font.pixelSize: 13 }
                            Campo { id: fPeriodo }
                            Text { text: "ms"; font.pixelSize: 13 }
                            Boton {
                                texto: "Aplicar"; Layout.columnSpan: 2
                                onPulsado: {
                                    var v = parseInt(fPeriodo.text)
                                    if (isNaN(v)) { win.mensaje = "Escribe el periodo en milisegundos."; return }
                                    simulador.setPeriodo(win.d.id, v); fPeriodo.text = simulador.sensor(win.d.id).periodoMs
                                    win.mensaje = (v < 100 || v > 60000) ? "El periodo se ha ajustado al intervalo 100–60000 ms." : ""
                                }
                            }
                            Item { width: 1 }
                            Text { text: "Ruido (σ)"; font.pixelSize: 13 }
                            Campo { id: fRuido }
                            Text { text: win.d.unidad; font.pixelSize: 13 }
                            Boton {
                                texto: "Aplicar"; Layout.columnSpan: 2
                                onPulsado: {
                                    var v = win.num(fRuido.text)
                                    if (isNaN(v) || v < 0) { win.mensaje = "El ruido debe ser un número ≥ 0."; return }
                                    simulador.setRuido(win.d.id, v); fRuido.text = simulador.sensor(win.d.id).ruido; win.mensaje = ""
                                }
                            }
                            Item { width: 1 }
                        }
                        Text { font.pixelSize: 12; color: "#6B7280"; text: "Frecuencia actual: una lectura cada " + win.d.periodoMs + " ms. En automático la lectura satura en los límites del rango." }

                        Titulo { text: "Cambios en la magnitud medida" }
                        RowLayout {
                            spacing: 8
                            Text { text: "Cambio brusco  Δ"; font.pixelSize: 13 }
                            Campo { id: fDelta }
                            Text { text: win.d.unidad; font.pixelSize: 13 }
                            Boton {
                                texto: "Aplicar salto"
                                onPulsado: {
                                    var v = win.num(fDelta.text)
                                    if (isNaN(v)) { win.mensaje = "Escribe cuánto debe saltar el valor (puede ser negativo)."; return }
                                    simulador.cambioBrusco(win.d.id, v); win.mensaje = ""
                                }
                            }
                        }
                        RowLayout {
                            spacing: 8
                            Text { text: "Cambio progresivo hasta"; font.pixelSize: 13 }
                            Campo { id: fObjetivo }
                            Text { text: win.d.unidad + "  en"; font.pixelSize: 13 }
                            Campo { id: fSegundos; implicitWidth: 56 }
                            Text { text: "s"; font.pixelSize: 13 }
                            Boton {
                                texto: "Iniciar"
                                onPulsado: {
                                    var o = win.num(fObjetivo.text), t = win.num(fSegundos.text)
                                    if (isNaN(o) || isNaN(t) || t <= 0) { win.mensaje = "Indica el valor objetivo y una duración en segundos mayor que 0."; return }
                                    simulador.cambioProgresivo(win.d.id, o, t); win.mensaje = ""
                                }
                            }
                        }
                        RowLayout {
                            visible: win.d.rampaActiva; spacing: 8
                            Text {
                                font.pixelSize: 13; font.bold: true; color: "#B45309"
                                text: "En curso: hacia " + win.fmt(win.d.rampaObjetivo, win.d.decimales) + " " + win.d.unidad
                                      + " (quedan " + Math.ceil(win.d.rampaRestante) + " s)"
                            }
                            Boton { texto: "Cancelar"; onPulsado: simulador.cancelarCambio(win.d.id) }
                        }
                        Text { font.pixelSize: 12; color: "#6B7280"; wrapMode: Text.WordWrap; Layout.fillWidth: true
                               text: "Los cambios actúan sobre el modelo físico: si baja la temperatura exterior, las naves se enfrían según sus ventanas y calefacción." }

                        Text {
                            visible: win.mensaje !== ""; text: "▲ " + win.mensaje
                            font.pixelSize: 13; font.bold: true; color: "#92400E"; Layout.topMargin: 6
                            wrapMode: Text.WordWrap; Layout.fillWidth: true
                        }
                    }
                }
            }
        }
    }
}
