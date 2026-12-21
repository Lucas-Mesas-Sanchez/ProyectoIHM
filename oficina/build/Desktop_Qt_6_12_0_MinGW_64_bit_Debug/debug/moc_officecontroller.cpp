/****************************************************************************
** Meta object code from reading C++ file 'officecontroller.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.12.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../officecontroller.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'officecontroller.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.12.0. It"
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
struct qt_meta_tag_ZN16OfficeControllerE_t {};
} // unnamed namespace

template <> constexpr inline auto OfficeController::qt_create_metaobjectdata<qt_meta_tag_ZN16OfficeControllerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "OfficeController",
        "usuarioChanged",
        "",
        "vistaChanged",
        "toastMsgChanged",
        "loginErrorVisibleChanged",
        "histChanged",
        "compChanged",
        "alarmChanged",
        "recChanged",
        "recEnviadasChanged",
        "navesChanged",
        "horaActualizacionChanged",
        "enviarRecomendacion",
        "esReintento",
        "cancelarRecomendacion",
        "mostrarToast",
        "msg",
        "intentarLogin",
        "user",
        "pass",
        "cerrarSesion",
        "toggleHistVar",
        "idx",
        "ajustarZoomHist",
        "delta",
        "toggleCompChip",
        "usuario",
        "vista",
        "toastMsg",
        "tabs",
        "loginErrorVisible",
        "naves",
        "QVariantList",
        "temp24h",
        "incidenciasActivas",
        "exteriorTexto",
        "horaActualizacion",
        "recsResumen",
        "histNaveSel",
        "histSectorSel",
        "histSoloTabla",
        "histZoom",
        "histHoverIdx",
        "histVTemp",
        "histVHum",
        "histVSuelo",
        "histNavesNames",
        "histSectoresNames",
        "histPuntos",
        "histFilas",
        "compModoNaves",
        "compNaveSel",
        "compA0",
        "compA1",
        "compA2",
        "compVerTempRad",
        "compFechas",
        "compTempRad",
        "compItems",
        "alarmFiltroSev",
        "alarmSelIndex",
        "alarmIncidencias",
        "alarmCurvaTemp",
        "alarmActual",
        "QVariantMap",
        "recNaveIdx",
        "recSectorIdx",
        "recValorPropuesto",
        "recOrigenNota",
        "recFiltroEstado",
        "recSimularFallo",
        "recEstadoEnvio",
        "recNavesNames",
        "recSectoresNames",
        "recEnviadas"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'usuarioChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'vistaChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'toastMsgChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'loginErrorVisibleChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'histChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'compChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'alarmChanged'
        QtMocHelpers::SignalData<void()>(8, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'recChanged'
        QtMocHelpers::SignalData<void()>(9, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'recEnviadasChanged'
        QtMocHelpers::SignalData<void()>(10, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'navesChanged'
        QtMocHelpers::SignalData<void()>(11, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'horaActualizacionChanged'
        QtMocHelpers::SignalData<void()>(12, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'enviarRecomendacion'
        QtMocHelpers::MethodData<void(bool)>(13, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Bool, 14 },
        }}),
        // Method 'enviarRecomendacion'
        QtMocHelpers::MethodData<void()>(13, 2, QMC::AccessPublic | QMC::MethodCloned, QMetaType::Void),
        // Method 'cancelarRecomendacion'
        QtMocHelpers::MethodData<void()>(15, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'mostrarToast'
        QtMocHelpers::MethodData<void(const QString &)>(16, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 17 },
        }}),
        // Method 'intentarLogin'
        QtMocHelpers::MethodData<void(const QString &, const QString &)>(18, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 19 }, { QMetaType::QString, 20 },
        }}),
        // Method 'cerrarSesion'
        QtMocHelpers::MethodData<void()>(21, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'toggleHistVar'
        QtMocHelpers::MethodData<void(int)>(22, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
        // Method 'ajustarZoomHist'
        QtMocHelpers::MethodData<void(double)>(24, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Double, 25 },
        }}),
        // Method 'toggleCompChip'
        QtMocHelpers::MethodData<void(int)>(26, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 23 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'usuario'
        QtMocHelpers::PropertyData<QString>(27, QMetaType::QString, QMC::DefaultPropertyFlags, 0),
        // property 'vista'
        QtMocHelpers::PropertyData<int>(28, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 1),
        // property 'toastMsg'
        QtMocHelpers::PropertyData<QString>(29, QMetaType::QString, QMC::DefaultPropertyFlags, 2),
        // property 'tabs'
        QtMocHelpers::PropertyData<QStringList>(30, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'loginErrorVisible'
        QtMocHelpers::PropertyData<bool>(31, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 3),
        // property 'naves'
        QtMocHelpers::PropertyData<QVariantList>(32, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 9),
        // property 'temp24h'
        QtMocHelpers::PropertyData<QVariantList>(34, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'incidenciasActivas'
        QtMocHelpers::PropertyData<QVariantList>(35, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 9),
        // property 'exteriorTexto'
        QtMocHelpers::PropertyData<QString>(36, QMetaType::QString, QMC::DefaultPropertyFlags, 9),
        // property 'horaActualizacion'
        QtMocHelpers::PropertyData<QString>(37, QMetaType::QString, QMC::DefaultPropertyFlags, 10),
        // property 'recsResumen'
        QtMocHelpers::PropertyData<QVariantList>(38, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'histNaveSel'
        QtMocHelpers::PropertyData<int>(39, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histSectorSel'
        QtMocHelpers::PropertyData<int>(40, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histSoloTabla'
        QtMocHelpers::PropertyData<bool>(41, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histZoom'
        QtMocHelpers::PropertyData<double>(42, QMetaType::Double, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histHoverIdx'
        QtMocHelpers::PropertyData<int>(43, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histVTemp'
        QtMocHelpers::PropertyData<bool>(44, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histVHum'
        QtMocHelpers::PropertyData<bool>(45, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histVSuelo'
        QtMocHelpers::PropertyData<bool>(46, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 4),
        // property 'histNavesNames'
        QtMocHelpers::PropertyData<QStringList>(47, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'histSectoresNames'
        QtMocHelpers::PropertyData<QStringList>(48, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'histPuntos'
        QtMocHelpers::PropertyData<QVariantList>(49, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'histFilas'
        QtMocHelpers::PropertyData<QVariantList>(50, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'compModoNaves'
        QtMocHelpers::PropertyData<bool>(51, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compNaveSel'
        QtMocHelpers::PropertyData<int>(52, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compA0'
        QtMocHelpers::PropertyData<bool>(53, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compA1'
        QtMocHelpers::PropertyData<bool>(54, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compA2'
        QtMocHelpers::PropertyData<bool>(55, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compVerTempRad'
        QtMocHelpers::PropertyData<bool>(56, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 5),
        // property 'compFechas'
        QtMocHelpers::PropertyData<QStringList>(57, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'compTempRad'
        QtMocHelpers::PropertyData<QVariantList>(58, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'compItems'
        QtMocHelpers::PropertyData<QVariantList>(59, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 5),
        // property 'alarmFiltroSev'
        QtMocHelpers::PropertyData<QString>(60, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 6),
        // property 'alarmSelIndex'
        QtMocHelpers::PropertyData<int>(61, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 6),
        // property 'alarmIncidencias'
        QtMocHelpers::PropertyData<QVariantList>(62, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'alarmCurvaTemp'
        QtMocHelpers::PropertyData<QVariantList>(63, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'alarmActual'
        QtMocHelpers::PropertyData<QVariantMap>(64, 0x80000000 | 65, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 6),
        // property 'recNaveIdx'
        QtMocHelpers::PropertyData<int>(66, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recSectorIdx'
        QtMocHelpers::PropertyData<int>(67, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recValorPropuesto'
        QtMocHelpers::PropertyData<int>(68, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recOrigenNota'
        QtMocHelpers::PropertyData<QString>(69, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recFiltroEstado'
        QtMocHelpers::PropertyData<QString>(70, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recSimularFallo'
        QtMocHelpers::PropertyData<bool>(71, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recEstadoEnvio'
        QtMocHelpers::PropertyData<QString>(72, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'recNavesNames'
        QtMocHelpers::PropertyData<QStringList>(73, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'recSectoresNames'
        QtMocHelpers::PropertyData<QStringList>(74, QMetaType::QStringList, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'recEnviadas'
        QtMocHelpers::PropertyData<QVariantList>(75, 0x80000000 | 33, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 8),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<OfficeController, qt_meta_tag_ZN16OfficeControllerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject OfficeController::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16OfficeControllerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16OfficeControllerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN16OfficeControllerE_t>.metaTypes,
    nullptr
} };

void OfficeController::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<OfficeController *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->usuarioChanged(); break;
        case 1: _t->vistaChanged(); break;
        case 2: _t->toastMsgChanged(); break;
        case 3: _t->loginErrorVisibleChanged(); break;
        case 4: _t->histChanged(); break;
        case 5: _t->compChanged(); break;
        case 6: _t->alarmChanged(); break;
        case 7: _t->recChanged(); break;
        case 8: _t->recEnviadasChanged(); break;
        case 9: _t->navesChanged(); break;
        case 10: _t->horaActualizacionChanged(); break;
        case 11: _t->enviarRecomendacion((*reinterpret_cast<std::add_pointer_t<bool>>(_a[1]))); break;
        case 12: _t->enviarRecomendacion(); break;
        case 13: _t->cancelarRecomendacion(); break;
        case 14: _t->mostrarToast((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 15: _t->intentarLogin((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 16: _t->cerrarSesion(); break;
        case 17: _t->toggleHistVar((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 18: _t->ajustarZoomHist((*reinterpret_cast<std::add_pointer_t<double>>(_a[1]))); break;
        case 19: _t->toggleCompChip((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::usuarioChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::vistaChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::toastMsgChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::loginErrorVisibleChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::histChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::compChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::alarmChanged, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::recChanged, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::recEnviadasChanged, 8))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::navesChanged, 9))
            return;
        if (QtMocHelpers::indexOfMethod<void (OfficeController::*)()>(_a, &OfficeController::horaActualizacionChanged, 10))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QString*>(_v) = _t->usuario(); break;
        case 1: *reinterpret_cast<int*>(_v) = _t->vista(); break;
        case 2: *reinterpret_cast<QString*>(_v) = _t->toastMsg(); break;
        case 3: *reinterpret_cast<QStringList*>(_v) = _t->tabs(); break;
        case 4: *reinterpret_cast<bool*>(_v) = _t->loginErrorVisible(); break;
        case 5: *reinterpret_cast<QVariantList*>(_v) = _t->naves(); break;
        case 6: *reinterpret_cast<QVariantList*>(_v) = _t->temp24h(); break;
        case 7: *reinterpret_cast<QVariantList*>(_v) = _t->incidenciasActivas(); break;
        case 8: *reinterpret_cast<QString*>(_v) = _t->exteriorTexto(); break;
        case 9: *reinterpret_cast<QString*>(_v) = _t->horaActualizacion(); break;
        case 10: *reinterpret_cast<QVariantList*>(_v) = _t->recsResumen(); break;
        case 11: *reinterpret_cast<int*>(_v) = _t->histNaveSel(); break;
        case 12: *reinterpret_cast<int*>(_v) = _t->histSectorSel(); break;
        case 13: *reinterpret_cast<bool*>(_v) = _t->histSoloTabla(); break;
        case 14: *reinterpret_cast<double*>(_v) = _t->histZoom(); break;
        case 15: *reinterpret_cast<int*>(_v) = _t->histHoverIdx(); break;
        case 16: *reinterpret_cast<bool*>(_v) = _t->histVTemp(); break;
        case 17: *reinterpret_cast<bool*>(_v) = _t->histVHum(); break;
        case 18: *reinterpret_cast<bool*>(_v) = _t->histVSuelo(); break;
        case 19: *reinterpret_cast<QStringList*>(_v) = _t->histNavesNames(); break;
        case 20: *reinterpret_cast<QStringList*>(_v) = _t->histSectoresNames(); break;
        case 21: *reinterpret_cast<QVariantList*>(_v) = _t->histPuntos(); break;
        case 22: *reinterpret_cast<QVariantList*>(_v) = _t->histFilas(); break;
        case 23: *reinterpret_cast<bool*>(_v) = _t->compModoNaves(); break;
        case 24: *reinterpret_cast<int*>(_v) = _t->compNaveSel(); break;
        case 25: *reinterpret_cast<bool*>(_v) = _t->compA0(); break;
        case 26: *reinterpret_cast<bool*>(_v) = _t->compA1(); break;
        case 27: *reinterpret_cast<bool*>(_v) = _t->compA2(); break;
        case 28: *reinterpret_cast<bool*>(_v) = _t->compVerTempRad(); break;
        case 29: *reinterpret_cast<QStringList*>(_v) = _t->compFechas(); break;
        case 30: *reinterpret_cast<QVariantList*>(_v) = _t->compTempRad(); break;
        case 31: *reinterpret_cast<QVariantList*>(_v) = _t->compItems(); break;
        case 32: *reinterpret_cast<QString*>(_v) = _t->alarmFiltroSev(); break;
        case 33: *reinterpret_cast<int*>(_v) = _t->alarmSelIndex(); break;
        case 34: *reinterpret_cast<QVariantList*>(_v) = _t->alarmIncidencias(); break;
        case 35: *reinterpret_cast<QVariantList*>(_v) = _t->alarmCurvaTemp(); break;
        case 36: *reinterpret_cast<QVariantMap*>(_v) = _t->alarmActual(); break;
        case 37: *reinterpret_cast<int*>(_v) = _t->recNaveIdx(); break;
        case 38: *reinterpret_cast<int*>(_v) = _t->recSectorIdx(); break;
        case 39: *reinterpret_cast<int*>(_v) = _t->recValorPropuesto(); break;
        case 40: *reinterpret_cast<QString*>(_v) = _t->recOrigenNota(); break;
        case 41: *reinterpret_cast<QString*>(_v) = _t->recFiltroEstado(); break;
        case 42: *reinterpret_cast<bool*>(_v) = _t->recSimularFallo(); break;
        case 43: *reinterpret_cast<QString*>(_v) = _t->recEstadoEnvio(); break;
        case 44: *reinterpret_cast<QStringList*>(_v) = _t->recNavesNames(); break;
        case 45: *reinterpret_cast<QStringList*>(_v) = _t->recSectoresNames(); break;
        case 46: *reinterpret_cast<QVariantList*>(_v) = _t->recEnviadas(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 1: _t->setVista(*reinterpret_cast<int*>(_v)); break;
        case 4: _t->setLoginErrorVisible(*reinterpret_cast<bool*>(_v)); break;
        case 11: _t->setHistNaveSel(*reinterpret_cast<int*>(_v)); break;
        case 12: _t->setHistSectorSel(*reinterpret_cast<int*>(_v)); break;
        case 13: _t->setHistSoloTabla(*reinterpret_cast<bool*>(_v)); break;
        case 14: _t->setHistZoom(*reinterpret_cast<double*>(_v)); break;
        case 15: _t->setHistHoverIdx(*reinterpret_cast<int*>(_v)); break;
        case 16: _t->setHistVTemp(*reinterpret_cast<bool*>(_v)); break;
        case 17: _t->setHistVHum(*reinterpret_cast<bool*>(_v)); break;
        case 18: _t->setHistVSuelo(*reinterpret_cast<bool*>(_v)); break;
        case 23: _t->setCompModoNaves(*reinterpret_cast<bool*>(_v)); break;
        case 24: _t->setCompNaveSel(*reinterpret_cast<int*>(_v)); break;
        case 25: _t->setCompA0(*reinterpret_cast<bool*>(_v)); break;
        case 26: _t->setCompA1(*reinterpret_cast<bool*>(_v)); break;
        case 27: _t->setCompA2(*reinterpret_cast<bool*>(_v)); break;
        case 28: _t->setCompVerTempRad(*reinterpret_cast<bool*>(_v)); break;
        case 32: _t->setAlarmFiltroSev(*reinterpret_cast<QString*>(_v)); break;
        case 33: _t->setAlarmSelIndex(*reinterpret_cast<int*>(_v)); break;
        case 37: _t->setRecNaveIdx(*reinterpret_cast<int*>(_v)); break;
        case 38: _t->setRecSectorIdx(*reinterpret_cast<int*>(_v)); break;
        case 39: _t->setRecValorPropuesto(*reinterpret_cast<int*>(_v)); break;
        case 40: _t->setRecOrigenNota(*reinterpret_cast<QString*>(_v)); break;
        case 41: _t->setRecFiltroEstado(*reinterpret_cast<QString*>(_v)); break;
        case 42: _t->setRecSimularFallo(*reinterpret_cast<bool*>(_v)); break;
        case 43: _t->setRecEstadoEnvio(*reinterpret_cast<QString*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *OfficeController::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *OfficeController::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16OfficeControllerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int OfficeController::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 20)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 20;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 20)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 20;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 47;
    }
    return _id;
}

// SIGNAL 0
void OfficeController::usuarioChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void OfficeController::vistaChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void OfficeController::toastMsgChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void OfficeController::loginErrorVisibleChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void OfficeController::histChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void OfficeController::compChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void OfficeController::alarmChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void OfficeController::recChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void OfficeController::recEnviadasChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void OfficeController::navesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void OfficeController::horaActualizacionChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 10, nullptr);
}
QT_WARNING_POP
