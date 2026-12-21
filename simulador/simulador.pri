# Simulador de sensores compartido por el panel (invernadero/) y la oficina (oficina/).
# Uso en el .pro:  include(../simulador/simulador.pri)

INCLUDEPATH += $$PWD

HEADERS += \
    $$PWD/sensor.h \
    $$PWD/modelo.h \
    $$PWD/simulador.h

SOURCES += \
    $$PWD/sensor.cpp \
    $$PWD/modelo.cpp \
    $$PWD/simulador.cpp

RESOURCES += $$PWD/simulador.qrc
