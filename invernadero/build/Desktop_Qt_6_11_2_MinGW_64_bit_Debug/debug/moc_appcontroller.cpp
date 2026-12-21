/****************************************************************************
** Meta object code from reading C++ file 'appcontroller.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.11.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../appcontroller.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'appcontroller.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.11.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN13AppControllerE_t {};
} // unnamed namespace

template <> constexpr inline auto AppController::qt_create_metaobjectdata<qt_meta_tag_ZN13AppControllerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "AppController",
        "loginChanged",
        "",
        "sesionChanged",
        "pantallaChanged",
        "fechaHoraChanged",
        "toastChanged",
        "navesChanged",
        "naveChanged",
        "editChanged",
        "sectorChanged",
        "sectorEditChanged",
        "recomendacionesChanged",
        "alarmaChanged",
        "modalChanged",
        "resetInactividad",
        "logout",
        "agregarDigitoPin",
        "digito",
        "borrarDigitoPin",
        "limpiarPin",
        "intentarLogin",
        "setEditConsigna",
        "valor",
        "setEditManual",
        "manual",
        "setEditVentanas",
        "toggleEditCalefaccion",
        "setEditMallas",
        "descartarCambiosNave",
        "aplicarCambiosNave",
        "resetNaves",
        "ocultarAvisoNave",
        "solicitarCambiarNave",
        "index",
        "solicitarIrASector",
        "sectorIndex",
        "solicitarVolverAGeneral",
        "revisarAvisoNave",
        "solicitarAplicarCambiosNave",
        "toggleEditValvula",
        "setEditRiego",
        "setEditCosecha",
        "descartarCambiosSector",
        "solicitarCambiarSector",
        "solicitarGuardarCambiosSector",
        "solicitarVolverANave",
        "configurarRecomendacion",
        "naveIdx",
        "secIdx",
        "destino",
        "marcarRecomendacionAplicada",
        "origIndex",
        "solicitarDescartarRecomendacion",
        "restaurarRecomendacion",
        "dispararAlarmaTest",
        "silenciarAlarma",
        "cerrarVentanasAlarma",
        "encenderCalefaccionAlarma",
        "resolverAlarma",
        "confirmarModal",
        "cancelarModal",
        "operarios",
        "operarioIndex",
        "codigoPin",
        "operarioActivo",
        "pantallaActual",
        "fechaHora",
        "toastTexto",
        "tempExt",
        "humExt",
        "radExt",
        "navesList",
        "QVariantList",
        "naveSeleccionada",
        "naveActual",
        "QVariantMap",
        "editConsigna",
        "editManual",
        "editVentanas",
        "editCalefaccion",
        "editMallas",
        "cambioClima",
        "cambioAct",
        "hayCambios",
        "resumenCambios",
        "sectorSeleccionado",
        "sectoresList",
        "sectorActual",
        "editValvula",
        "editRiego",
        "editCosecha",
        "cambioRiego",
        "cambioCosecha",
        "hayCambiosSector",
        "resumenCambiosSector",
        "soloPendientes",
        "pendientesCount",
        "recomendacionesVisibles",
        "alarmaActiva",
        "alarmaSilenciada",
        "alarmaVentanasCerradas",
        "alarmaCalefaccionEncendida",
        "puedeResolverAlarma",
        "mostrarConfirmacion",
        "tituloConfirmacion",
        "detallesConfirmacion",
        "textoConfirmar",
        "textoCancelar",
        "esDestructivo"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'loginChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'sesionChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'pantallaChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'fechaHoraChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'toastChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'navesChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'naveChanged'
        QtMocHelpers::SignalData<void()>(8, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'editChanged'
        QtMocHelpers::SignalData<void()>(9, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'sectorChanged'
        QtMocHelpers::SignalData<void()>(10, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'sectorEditChanged'
        QtMocHelpers::SignalData<void()>(11, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'recomendacionesChanged'
        QtMocHelpers::SignalData<void()>(12, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'alarmaChanged'
        QtMocHelpers::SignalData<void()>(13, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'modalChanged'
        QtMocHelpers::SignalData<void()>(14, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'resetInactividad'
        QtMocHelpers::MethodData<void()>(15, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'logout'
        QtMocHelpers::MethodData<void()>(16, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'agregarDigitoPin'
        QtMocHelpers::MethodData<void(const QString &)>(17, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 18 },
        }}),
        // Method 'borrarDigitoPin'
        QtMocHelpers::MethodData<void()>(19, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'limpiarPin'
        QtMocHelpers::MethodData<void()>(20, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'intentarLogin'
        QtMocHelpers::MethodData<void()>(21, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'setEditConsigna'
        QtMocHelpers::MethodData<void(int)>(22, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'setEditManual'
        QtMocHelpers::MethodData<void(bool)>(24, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Bool, 25 },
        }}),
        // Method 'setEditVentanas'
        QtMocHelpers::MethodData<void(int)>(26, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'toggleEditCalefaccion'
        QtMocHelpers::MethodData<void()>(27, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'setEditMallas'
        QtMocHelpers::MethodData<void(int)>(28, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'descartarCambiosNave'
        QtMocHelpers::MethodData<void()>(29, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'aplicarCambiosNave'
        QtMocHelpers::MethodData<void()>(30, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'resetNaves'
        QtMocHelpers::MethodData<void()>(31, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'ocultarAvisoNave'
        QtMocHelpers::MethodData<void()>(32, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'solicitarCambiarNave'
        QtMocHelpers::MethodData<void(int)>(33, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 34 },
        }}),
        // Method 'solicitarIrASector'
        QtMocHelpers::MethodData<void(int)>(35, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 36 },
        }}),
        // Method 'solicitarVolverAGeneral'
        QtMocHelpers::MethodData<void()>(37, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'revisarAvisoNave'
        QtMocHelpers::MethodData<void()>(38, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'solicitarAplicarCambiosNave'
        QtMocHelpers::MethodData<void()>(39, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'toggleEditValvula'
        QtMocHelpers::MethodData<void()>(40, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'setEditRiego'
        QtMocHelpers::MethodData<void(int)>(41, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'setEditCosecha'
        QtMocHelpers::MethodData<void(int)>(42, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'descartarCambiosSector'
        QtMocHelpers::MethodData<void()>(43, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'solicitarCambiarSector'
        QtMocHelpers::MethodData<void(int)>(44, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 34 },
        }}),
        // Method 'solicitarGuardarCambiosSector'
        QtMocHelpers::MethodData<void()>(45, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'solicitarVolverANave'
        QtMocHelpers::MethodData<void()>(46, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'configurarRecomendacion'
        QtMocHelpers::MethodData<void(int, int, int)>(47, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 48 }, { QMetaType::Int, 49 }, { QMetaType::Int, 50 },
        }}),
        // Method 'marcarRecomendacionAplicada'
        QtMocHelpers::MethodData<void(int)>(51, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 52 },
        }}),
        // Method 'solicitarDescartarRecomendacion'
        QtMocHelpers::MethodData<void(int)>(53, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 52 },
        }}),
        // Method 'restaurarRecomendacion'
        QtMocHelpers::MethodData<void(int)>(54, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 52 },
        }}),
        // Method 'dispararAlarmaTest'
        QtMocHelpers::MethodData<void()>(55, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'silenciarAlarma'
        QtMocHelpers::MethodData<void()>(56, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'cerrarVentanasAlarma'
        QtMocHelpers::MethodData<void()>(57, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'encenderCalefaccionAlarma'
        QtMocHelpers::MethodData<void()>(58, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'resolverAlarma'
        QtMocHelpers::MethodData<void()>(59, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'confirmarModal'
        QtMocHelpers::MethodData<void()>(60, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'cancelarModal'
        QtMocHelpers::MethodData<void()>(61, 2, QMC::AccessPublic, QMetaType::Void),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'operarios'
        QtMocHelpers::PropertyData<QStringList>(62, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'operarioIndex'
        QtMocHelpers::PropertyData<int>(63, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 0),
        // property 'codigoPin'
        QtMocHelpers::PropertyData<QString>(64, QMetaType::QString, QMC::DefaultPropertyFlags, 0),
        // property 'operarioActivo'
        QtMocHelpers::PropertyData<QString>(65, QMetaType::QString, QMC::DefaultPropertyFlags, 1),
        // property 'pantallaActual'
        QtMocHelpers::PropertyData<int>(66, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 2),
        // property 'fechaHora'
        QtMocHelpers::PropertyData<QString>(67, QMetaType::QString, QMC::DefaultPropertyFlags, 3),
        // property 'toastTexto'
        QtMocHelpers::PropertyData<QString>(68, QMetaType::QString, QMC::DefaultPropertyFlags, 4),
        // property 'tempExt'
        QtMocHelpers::PropertyData<double>(69, QMetaType::Double, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'humExt'
        QtMocHelpers::PropertyData<int>(70, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'radExt'
        QtMocHelpers::PropertyData<int>(71, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'navesList'
        QtMocHelpers::PropertyData<QVariantList>(72, 0x80000000 | 73, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 5),
        // property 'naveSeleccionada'
        QtMocHelpers::PropertyData<int>(74, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 6),
        // property 'naveActual'
        QtMocHelpers::PropertyData<QVariantMap>(75, 0x80000000 | 76, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 6),
        // property 'editConsigna'
        QtMocHelpers::PropertyData<int>(77, QMetaType::Int, QMC::DefaultPropertyFlags, 7),
        // property 'editManual'
        QtMocHelpers::PropertyData<bool>(78, QMetaType::Bool, QMC::DefaultPropertyFlags, 7),
        // property 'editVentanas'
        QtMocHelpers::PropertyData<int>(79, QMetaType::Int, QMC::DefaultPropertyFlags, 7),
        // property 'editCalefaccion'
        QtMocHelpers::PropertyData<bool>(80, QMetaType::Bool, QMC::DefaultPropertyFlags, 7),
        // property 'editMallas'
        QtMocHelpers::PropertyData<int>(81, QMetaType::Int, QMC::DefaultPropertyFlags, 7),
        // property 'cambioClima'
        QtMocHelpers::PropertyData<bool>(82, QMetaType::Bool, QMC::DefaultPropertyFlags, 7),
        // property 'cambioAct'
        QtMocHelpers::PropertyData<bool>(83, QMetaType::Bool, QMC::DefaultPropertyFlags, 7),
        // property 'hayCambios'
        QtMocHelpers::PropertyData<bool>(84, QMetaType::Bool, QMC::DefaultPropertyFlags, 7),
        // property 'resumenCambios'
        QtMocHelpers::PropertyData<QString>(85, QMetaType::QString, QMC::DefaultPropertyFlags, 7),
        // property 'sectorSeleccionado'
        QtMocHelpers::PropertyData<int>(86, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 8),
        // property 'sectoresList'
        QtMocHelpers::PropertyData<QVariantList>(87, 0x80000000 | 73, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 8),
        // property 'sectorActual'
        QtMocHelpers::PropertyData<QVariantMap>(88, 0x80000000 | 76, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 8),
        // property 'editValvula'
        QtMocHelpers::PropertyData<bool>(89, QMetaType::Bool, QMC::DefaultPropertyFlags, 9),
        // property 'editRiego'
        QtMocHelpers::PropertyData<int>(90, QMetaType::Int, QMC::DefaultPropertyFlags, 9),
        // property 'editCosecha'
        QtMocHelpers::PropertyData<int>(91, QMetaType::Int, QMC::DefaultPropertyFlags, 9),
        // property 'cambioRiego'
        QtMocHelpers::PropertyData<bool>(92, QMetaType::Bool, QMC::DefaultPropertyFlags, 9),
        // property 'cambioCosecha'
        QtMocHelpers::PropertyData<bool>(93, QMetaType::Bool, QMC::DefaultPropertyFlags, 9),
        // property 'hayCambiosSector'
        QtMocHelpers::PropertyData<bool>(94, QMetaType::Bool, QMC::DefaultPropertyFlags, 9),
        // property 'resumenCambiosSector'
        QtMocHelpers::PropertyData<QString>(95, QMetaType::QString, QMC::DefaultPropertyFlags, 9),
        // property 'soloPendientes'
        QtMocHelpers::PropertyData<bool>(96, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 10),
        // property 'pendientesCount'
        QtMocHelpers::PropertyData<int>(97, QMetaType::Int, QMC::DefaultPropertyFlags, 10),
        // property 'recomendacionesVisibles'
        QtMocHelpers::PropertyData<QVariantList>(98, 0x80000000 | 73, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 10),
        // property 'alarmaActiva'
        QtMocHelpers::PropertyData<bool>(99, QMetaType::Bool, QMC::DefaultPropertyFlags, 11),
        // property 'alarmaSilenciada'
        QtMocHelpers::PropertyData<bool>(100, QMetaType::Bool, QMC::DefaultPropertyFlags, 11),
        // property 'alarmaVentanasCerradas'
        QtMocHelpers::PropertyData<bool>(101, QMetaType::Bool, QMC::DefaultPropertyFlags, 11),
        // property 'alarmaCalefaccionEncendida'
        QtMocHelpers::PropertyData<bool>(102, QMetaType::Bool, QMC::DefaultPropertyFlags, 11),
        // property 'puedeResolverAlarma'
        QtMocHelpers::PropertyData<bool>(103, QMetaType::Bool, QMC::DefaultPropertyFlags, 11),
        // property 'mostrarConfirmacion'
        QtMocHelpers::PropertyData<bool>(104, QMetaType::Bool, QMC::DefaultPropertyFlags, 12),
        // property 'tituloConfirmacion'
        QtMocHelpers::PropertyData<QString>(105, QMetaType::QString, QMC::DefaultPropertyFlags, 12),
        // property 'detallesConfirmacion'
        QtMocHelpers::PropertyData<QStringList>(106, QMetaType::QStringList, QMC::DefaultPropertyFlags, 12),
        // property 'textoConfirmar'
        QtMocHelpers::PropertyData<QString>(107, QMetaType::QString, QMC::DefaultPropertyFlags, 12),
        // property 'textoCancelar'
        QtMocHelpers::PropertyData<QString>(108, QMetaType::QString, QMC::DefaultPropertyFlags, 12),
        // property 'esDestructivo'
        QtMocHelpers::PropertyData<bool>(109, QMetaType::Bool, QMC::DefaultPropertyFlags, 12),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<AppController, qt_meta_tag_ZN13AppControllerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject AppController::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN13AppControllerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN13AppControllerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN13AppControllerE_t>.metaTypes,
    nullptr
} };

void AppController::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<AppController *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->loginChanged(); break;
        case 1: _t->sesionChanged(); break;
        case 2: _t->pantallaChanged(); break;
        case 3: _t->fechaHoraChanged(); break;
        case 4: _t->toastChanged(); break;
        case 5: _t->navesChanged(); break;
        case 6: _t->naveChanged(); break;
        case 7: _t->editChanged(); break;
        case 8: _t->sectorChanged(); break;
        case 9: _t->sectorEditChanged(); break;
        case 10: _t->recomendacionesChanged(); break;
        case 11: _t->alarmaChanged(); break;
        case 12: _t->modalChanged(); break;
        case 13: _t->resetInactividad(); break;
        case 14: _t->logout(); break;
        case 15: _t->agregarDigitoPin((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 16: _t->borrarDigitoPin(); break;
        case 17: _t->limpiarPin(); break;
        case 18: _t->intentarLogin(); break;
        case 19: _t->setEditConsigna((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 20: _t->setEditManual((*reinterpret_cast<std::add_pointer_t<bool>>(_a[1]))); break;
        case 21: _t->setEditVentanas((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 22: _t->toggleEditCalefaccion(); break;
        case 23: _t->setEditMallas((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 24: _t->descartarCambiosNave(); break;
        case 25: _t->aplicarCambiosNave(); break;
        case 26: _t->resetNaves(); break;
        case 27: _t->ocultarAvisoNave(); break;
        case 28: _t->solicitarCambiarNave((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 29: _t->solicitarIrASector((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 30: _t->solicitarVolverAGeneral(); break;
        case 31: _t->revisarAvisoNave(); break;
        case 32: _t->solicitarAplicarCambiosNave(); break;
        case 33: _t->toggleEditValvula(); break;
        case 34: _t->setEditRiego((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 35: _t->setEditCosecha((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 36: _t->descartarCambiosSector(); break;
        case 37: _t->solicitarCambiarSector((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 38: _t->solicitarGuardarCambiosSector(); break;
        case 39: _t->solicitarVolverANave(); break;
        case 40: _t->configurarRecomendacion((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[3]))); break;
        case 41: _t->marcarRecomendacionAplicada((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 42: _t->solicitarDescartarRecomendacion((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 43: _t->restaurarRecomendacion((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 44: _t->dispararAlarmaTest(); break;
        case 45: _t->silenciarAlarma(); break;
        case 46: _t->cerrarVentanasAlarma(); break;
        case 47: _t->encenderCalefaccionAlarma(); break;
        case 48: _t->resolverAlarma(); break;
        case 49: _t->confirmarModal(); break;
        case 50: _t->cancelarModal(); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::loginChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::sesionChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::pantallaChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::fechaHoraChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::toastChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::navesChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::naveChanged, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::editChanged, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::sectorChanged, 8))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::sectorEditChanged, 9))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::recomendacionesChanged, 10))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::alarmaChanged, 11))
            return;
        if (QtMocHelpers::indexOfMethod<void (AppController::*)()>(_a, &AppController::modalChanged, 12))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QStringList*>(_v) = _t->operarios(); break;
        case 1: *reinterpret_cast<int*>(_v) = _t->operarioIndex(); break;
        case 2: *reinterpret_cast<QString*>(_v) = _t->codigoPin(); break;
        case 3: *reinterpret_cast<QString*>(_v) = _t->operarioActivo(); break;
        case 4: *reinterpret_cast<int*>(_v) = _t->pantallaActual(); break;
        case 5: *reinterpret_cast<QString*>(_v) = _t->fechaHora(); break;
        case 6: *reinterpret_cast<QString*>(_v) = _t->toastTexto(); break;
        case 7: *reinterpret_cast<double*>(_v) = _t->tempExt(); break;
        case 8: *reinterpret_cast<int*>(_v) = _t->humExt(); break;
        case 9: *reinterpret_cast<int*>(_v) = _t->radExt(); break;
        case 10: *reinterpret_cast<QVariantList*>(_v) = _t->navesList(); break;
        case 11: *reinterpret_cast<int*>(_v) = _t->naveSeleccionada(); break;
        case 12: *reinterpret_cast<QVariantMap*>(_v) = _t->naveActual(); break;
        case 13: *reinterpret_cast<int*>(_v) = _t->editConsigna(); break;
        case 14: *reinterpret_cast<bool*>(_v) = _t->editManual(); break;
        case 15: *reinterpret_cast<int*>(_v) = _t->editVentanas(); break;
        case 16: *reinterpret_cast<bool*>(_v) = _t->editCalefaccion(); break;
        case 17: *reinterpret_cast<int*>(_v) = _t->editMallas(); break;
        case 18: *reinterpret_cast<bool*>(_v) = _t->cambioClima(); break;
        case 19: *reinterpret_cast<bool*>(_v) = _t->cambioAct(); break;
        case 20: *reinterpret_cast<bool*>(_v) = _t->hayCambios(); break;
        case 21: *reinterpret_cast<QString*>(_v) = _t->resumenCambios(); break;
        case 22: *reinterpret_cast<int*>(_v) = _t->sectorSeleccionado(); break;
        case 23: *reinterpret_cast<QVariantList*>(_v) = _t->sectoresList(); break;
        case 24: *reinterpret_cast<QVariantMap*>(_v) = _t->sectorActual(); break;
        case 25: *reinterpret_cast<bool*>(_v) = _t->editValvula(); break;
        case 26: *reinterpret_cast<int*>(_v) = _t->editRiego(); break;
        case 27: *reinterpret_cast<int*>(_v) = _t->editCosecha(); break;
        case 28: *reinterpret_cast<bool*>(_v) = _t->cambioRiego(); break;
        case 29: *reinterpret_cast<bool*>(_v) = _t->cambioCosecha(); break;
        case 30: *reinterpret_cast<bool*>(_v) = _t->hayCambiosSector(); break;
        case 31: *reinterpret_cast<QString*>(_v) = _t->resumenCambiosSector(); break;
        case 32: *reinterpret_cast<bool*>(_v) = _t->soloPendientes(); break;
        case 33: *reinterpret_cast<int*>(_v) = _t->pendientesCount(); break;
        case 34: *reinterpret_cast<QVariantList*>(_v) = _t->recomendacionesVisibles(); break;
        case 35: *reinterpret_cast<bool*>(_v) = _t->alarmaActiva(); break;
        case 36: *reinterpret_cast<bool*>(_v) = _t->alarmaSilenciada(); break;
        case 37: *reinterpret_cast<bool*>(_v) = _t->alarmaVentanasCerradas(); break;
        case 38: *reinterpret_cast<bool*>(_v) = _t->alarmaCalefaccionEncendida(); break;
        case 39: *reinterpret_cast<bool*>(_v) = _t->puedeResolverAlarma(); break;
        case 40: *reinterpret_cast<bool*>(_v) = _t->mostrarConfirmacion(); break;
        case 41: *reinterpret_cast<QString*>(_v) = _t->tituloConfirmacion(); break;
        case 42: *reinterpret_cast<QStringList*>(_v) = _t->detallesConfirmacion(); break;
        case 43: *reinterpret_cast<QString*>(_v) = _t->textoConfirmar(); break;
        case 44: *reinterpret_cast<QString*>(_v) = _t->textoCancelar(); break;
        case 45: *reinterpret_cast<bool*>(_v) = _t->esDestructivo(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 1: _t->setOperarioIndex(*reinterpret_cast<int*>(_v)); break;
        case 4: _t->setPantallaActual(*reinterpret_cast<int*>(_v)); break;
        case 11: _t->setNaveSeleccionada(*reinterpret_cast<int*>(_v)); break;
        case 22: _t->setSectorSeleccionado(*reinterpret_cast<int*>(_v)); break;
        case 32: _t->setSoloPendientes(*reinterpret_cast<bool*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *AppController::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *AppController::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN13AppControllerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int AppController::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 51)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 51;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 51)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 51;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 46;
    }
    return _id;
}

// SIGNAL 0
void AppController::loginChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void AppController::sesionChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void AppController::pantallaChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void AppController::fechaHoraChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void AppController::toastChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void AppController::navesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void AppController::naveChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void AppController::editChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void AppController::sectorChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void AppController::sectorEditChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void AppController::recomendacionesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 10, nullptr);
}

// SIGNAL 11
void AppController::alarmaChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 11, nullptr);
}

// SIGNAL 12
void AppController::modalChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 12, nullptr);
}
QT_WARNING_POP
