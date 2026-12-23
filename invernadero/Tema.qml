pragma Singleton
import QtQuick

// Paleta única del panel. Cada color tiene UNA función (leyes de Gestalt):
//  - Semejanza: petróleo = se puede tocar; verde/ámbar/rojo = solo estado, nunca decoración.
//  - Figura-fondo: tarjetas blancas sobre fondo claro; los bordes suaves no compiten con los datos.
//  - Región común: tarjeta, carril de sectores y cabecera son superficies distintas.
//  - Continuidad: la pestaña activa tiene el color del fondo y se funde con su contenido.
QtObject {
    // Superficies
    readonly property color fondo: "#EDF2F1"
    readonly property color carril: "#CBD7D9"
    readonly property color superficie: "#FFFFFF"
    readonly property color hundido: "#DCE5E6"
    readonly property color cabecera: "#12343F"
    readonly property color franja: "#1E4A57"
    readonly property color borde: "#A3B4B8"
    readonly property color bordeControl: "#5E7379"

    // Texto
    readonly property color texto: "#14262C"
    readonly property color textoSuave: "#465A60"
    readonly property color sobreOscuro: "#FFFFFF"

    // Acción: todo lo que se puede tocar
    readonly property color accion: "#0B6078"
    readonly property color accionPulsada: "#9CC8D5"
    readonly property color accionSuave: "#D3E8EE"
    readonly property color inactivo: "#C9D3D5"
    readonly property color textoInactivo: "#5A6B70"

    // Estado
    readonly property color ok: "#2B7A4B"
    readonly property color okSuave: "#BFE3CC"
    readonly property color okZona: "#74BF92"
    readonly property color aviso: "#FFC247"
    readonly property color avisoTexto: "#8A4B00"
    readonly property color critico: "#B3261E"
    readonly property color criticoOscuro: "#861B15"
}
