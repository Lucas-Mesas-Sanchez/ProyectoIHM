QT += quick

CONFIG += c++17

SOURCES += \
        appcontroller.cpp \
        main.cpp

RESOURCES += qml.qrc

# Simulador de sensores compartido con la app de oficina
include(../simulador/simulador.pri)

# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH =

# Additional import path used to resolve QML modules just for Qt Quick Designer
QML_DESIGNER_IMPORT_PATH =

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

HEADERS += \
    appcontroller.h
