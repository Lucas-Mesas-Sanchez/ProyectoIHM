# Pruebas unitarias del simulador (Qt Test). Compilar y ejecutar:
#   qmake tst_simulador.pro && make && ./tst_simulador   (en Windows: mingw32-make)
QT += testlib
QT -= gui
CONFIG += console testcase c++17
CONFIG -= app_bundle
TEMPLATE = app
TARGET = tst_simulador

INCLUDEPATH += ..
HEADERS += ../sensor.h ../modelo.h ../simulador.h
SOURCES += tst_simulador.cpp ../sensor.cpp ../modelo.cpp ../simulador.cpp
