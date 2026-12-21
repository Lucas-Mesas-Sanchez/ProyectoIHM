#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "appcontroller.h"
#include "simulador.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    Simulador simulador; // datos de campo; ver README.md, apartado «Simulador de sensores»
    AppController controller(&simulador);

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("appCtrl", &controller);
    engine.rootContext()->setContextProperty("simulador", &simulador);
    engine.rootContext()->setContextProperty("simuladorOrigen", QStringLiteral("Panel de la caseta"));

    const QUrl url(QStringLiteral("qrc:/main.qml"));
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreated,
        &app,
        [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);
    engine.load(url);
    engine.load(QUrl(QStringLiteral("qrc:/simulador/SimuladorVentana.qml")));

    return QGuiApplication::exec();
}