/****************************************************************************
** Meta object code from reading C++ file 'simulador.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.12.0)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../simulador/simulador.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'simulador.h' doesn't include <QObject>."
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
struct qt_meta_tag_ZN9SimuladorE_t {};
} // unnamed namespace

template <> constexpr inline auto Simulador::qt_create_metaobjectdata<qt_meta_tag_ZN9SimuladorE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "Simulador",
        "lecturasActualizadas",
        "",
        "estadoSensorCambiado",
        "id",
        "estado",
        "estadoNavesChanged",
        "enMarchaChanged",
        "lectura",
        "disponible",
        "estadoSensor",
        "sensor",
        "QVariantMap",
        "setActivo",
        "activo",
        "setDesconectado",
        "desconectado",
        "setAnomalia",
        "anomalia",
        "setModoManual",
        "manual",
        "setValorManual",
        "valor",
        "setRango",
        "min",
        "max",
        "setPeriodo",
        "ms",
        "setRuido",
        "sigma",
        "cambioBrusco",
        "delta",
        "cambioProgresivo",
        "objetivo",
        "segundos",
        "cancelarCambio",
        "setVentanas",
        "nave",
        "porcentaje",
        "setCalefaccion",
        "encendida",
        "setMallas",
        "setConsigna",
        "grados",
        "setValvula",
        "sector",
        "abierta",
        "setBombaAveriada",
        "averiada",
        "bombaAveriada",
        "regando",
        "provocarHelada",
        "restablecerClima",
        "avanzar",
        "enMarcha",
        "corteAgua",
        "hora",
        "sensores",
        "QVariantList",
        "naves",
        "numNaves",
        "numSectores"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'lecturasActualizadas'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'estadoSensorCambiado'
        QtMocHelpers::SignalData<void(const QString &, const QString &)>(3, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::QString, 5 },
        }}),
        // Signal 'estadoNavesChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'enMarchaChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'lectura'
        QtMocHelpers::MethodData<double(const QString &) const>(8, 2, QMC::AccessPublic, QMetaType::Double, {{
            { QMetaType::QString, 4 },
        }}),
        // Method 'disponible'
        QtMocHelpers::MethodData<bool(const QString &) const>(9, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 4 },
        }}),
        // Method 'estadoSensor'
        QtMocHelpers::MethodData<QString(const QString &) const>(10, 2, QMC::AccessPublic, QMetaType::QString, {{
            { QMetaType::QString, 4 },
        }}),
        // Method 'sensor'
        QtMocHelpers::MethodData<QVariantMap(const QString &) const>(11, 2, QMC::AccessPublic, 0x80000000 | 12, {{
            { QMetaType::QString, 4 },
        }}),
        // Method 'setActivo'
        QtMocHelpers::MethodData<void(const QString &, bool)>(13, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Bool, 14 },
        }}),
        // Method 'setDesconectado'
        QtMocHelpers::MethodData<void(const QString &, bool)>(15, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Bool, 16 },
        }}),
        // Method 'setAnomalia'
        QtMocHelpers::MethodData<void(const QString &, bool)>(17, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Bool, 18 },
        }}),
        // Method 'setModoManual'
        QtMocHelpers::MethodData<void(const QString &, bool)>(19, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Bool, 20 },
        }}),
        // Method 'setValorManual'
        QtMocHelpers::MethodData<void(const QString &, double)>(21, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Double, 22 },
        }}),
        // Method 'setRango'
        QtMocHelpers::MethodData<bool(const QString &, double, double)>(23, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 4 }, { QMetaType::Double, 24 }, { QMetaType::Double, 25 },
        }}),
        // Method 'setPeriodo'
        QtMocHelpers::MethodData<void(const QString &, int)>(26, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Int, 27 },
        }}),
        // Method 'setRuido'
        QtMocHelpers::MethodData<void(const QString &, double)>(28, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Double, 29 },
        }}),
        // Method 'cambioBrusco'
        QtMocHelpers::MethodData<void(const QString &, double)>(30, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Double, 31 },
        }}),
        // Method 'cambioProgresivo'
        QtMocHelpers::MethodData<void(const QString &, double, double)>(32, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 }, { QMetaType::Double, 33 }, { QMetaType::Double, 34 },
        }}),
        // Method 'cancelarCambio'
        QtMocHelpers::MethodData<void(const QString &)>(35, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 4 },
        }}),
        // Method 'setVentanas'
        QtMocHelpers::MethodData<void(int, int)>(36, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Int, 38 },
        }}),
        // Method 'setCalefaccion'
        QtMocHelpers::MethodData<void(int, bool)>(39, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Bool, 40 },
        }}),
        // Method 'setMallas'
        QtMocHelpers::MethodData<void(int, int)>(41, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Int, 38 },
        }}),
        // Method 'setConsigna'
        QtMocHelpers::MethodData<void(int, double)>(42, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Double, 43 },
        }}),
        // Method 'setValvula'
        QtMocHelpers::MethodData<void(int, int, bool)>(44, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Int, 45 }, { QMetaType::Bool, 46 },
        }}),
        // Method 'setBombaAveriada'
        QtMocHelpers::MethodData<void(int, bool)>(47, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 37 }, { QMetaType::Bool, 48 },
        }}),
        // Method 'bombaAveriada'
        QtMocHelpers::MethodData<bool(int) const>(49, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 37 },
        }}),
        // Method 'regando'
        QtMocHelpers::MethodData<bool(int, int) const>(50, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 37 }, { QMetaType::Int, 45 },
        }}),
        // Method 'provocarHelada'
        QtMocHelpers::MethodData<void()>(51, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'restablecerClima'
        QtMocHelpers::MethodData<void()>(52, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'avanzar'
        QtMocHelpers::MethodData<void(double)>(53, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Double, 34 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'enMarcha'
        QtMocHelpers::PropertyData<bool>(54, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 3),
        // property 'corteAgua'
        QtMocHelpers::PropertyData<bool>(55, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 2),
        // property 'hora'
        QtMocHelpers::PropertyData<QString>(56, QMetaType::QString, QMC::DefaultPropertyFlags, 0),
        // property 'sensores'
        QtMocHelpers::PropertyData<QVariantList>(57, 0x80000000 | 58, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 0),
        // property 'naves'
        QtMocHelpers::PropertyData<QVariantList>(59, 0x80000000 | 58, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 2),
        // property 'numNaves'
        QtMocHelpers::PropertyData<int>(60, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'numSectores'
        QtMocHelpers::PropertyData<int>(61, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Constant),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<Simulador, qt_meta_tag_ZN9SimuladorE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject Simulador::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9SimuladorE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9SimuladorE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN9SimuladorE_t>.metaTypes,
    nullptr
} };

void Simulador::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<Simulador *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->lecturasActualizadas(); break;
        case 1: _t->estadoSensorCambiado((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 2: _t->estadoNavesChanged(); break;
        case 3: _t->enMarchaChanged(); break;
        case 4: { double _r = _t->lectura((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<double*>(_a[0]) = std::move(_r); }  break;
        case 5: { bool _r = _t->disponible((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 6: { QString _r = _t->estadoSensor((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 7: { QVariantMap _r = _t->sensor((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 8: _t->setActivo((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 9: _t->setDesconectado((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 10: _t->setAnomalia((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 11: _t->setModoManual((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 12: _t->setValorManual((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2]))); break;
        case 13: { bool _r = _t->setRango((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[3])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 14: _t->setPeriodo((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2]))); break;
        case 15: _t->setRuido((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2]))); break;
        case 16: _t->cambioBrusco((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2]))); break;
        case 17: _t->cambioProgresivo((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[3]))); break;
        case 18: _t->cancelarCambio((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 19: _t->setVentanas((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2]))); break;
        case 20: _t->setCalefaccion((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 21: _t->setMallas((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2]))); break;
        case 22: _t->setConsigna((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2]))); break;
        case 23: _t->setValvula((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[3]))); break;
        case 24: _t->setBombaAveriada((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 25: { bool _r = _t->bombaAveriada((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 26: { bool _r = _t->regando((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 27: _t->provocarHelada(); break;
        case 28: _t->restablecerClima(); break;
        case 29: _t->avanzar((*reinterpret_cast<std::add_pointer_t<double>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (Simulador::*)()>(_a, &Simulador::lecturasActualizadas, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (Simulador::*)(const QString & , const QString & )>(_a, &Simulador::estadoSensorCambiado, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (Simulador::*)()>(_a, &Simulador::estadoNavesChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (Simulador::*)()>(_a, &Simulador::enMarchaChanged, 3))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<bool*>(_v) = _t->enMarcha(); break;
        case 1: *reinterpret_cast<bool*>(_v) = _t->corteAgua(); break;
        case 2: *reinterpret_cast<QString*>(_v) = _t->hora(); break;
        case 3: *reinterpret_cast<QVariantList*>(_v) = _t->sensores(); break;
        case 4: *reinterpret_cast<QVariantList*>(_v) = _t->naves(); break;
        case 5: *reinterpret_cast<int*>(_v) = _t->numNaves(); break;
        case 6: *reinterpret_cast<int*>(_v) = _t->numSectores(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: _t->setEnMarcha(*reinterpret_cast<bool*>(_v)); break;
        case 1: _t->setCorteAgua(*reinterpret_cast<bool*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *Simulador::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Simulador::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9SimuladorE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Simulador::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 30)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 30;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 30)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 30;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 7;
    }
    return _id;
}

// SIGNAL 0
void Simulador::lecturasActualizadas()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void Simulador::estadoSensorCambiado(const QString & _t1, const QString & _t2)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 1, nullptr, _t1, _t2);
}

// SIGNAL 2
void Simulador::estadoNavesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void Simulador::enMarchaChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}
QT_WARNING_POP
