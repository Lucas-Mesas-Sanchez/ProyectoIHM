#include <QSignalSpy>
#include <QTest>
#include <cmath>

#include "sensor.h"
#include "simulador.h"

class TstSimulador : public QObject
{
    Q_OBJECT

private:
    // Simulador parado (sin temporizador), con semilla fija y sin ruido en `ids`.
    static void preparar(Simulador &sim, const QStringList &ids = {})
    {
        sim.setEnMarcha(false);
        sim.setSemilla(1234);
        for (const QString &id : ids) sim.setRuido(id, 0);
    }

private slots:
    void arrancaConTodosLosSensoresCorrectos()
    {
        Simulador sim;
        preparar(sim);
        QCOMPARE(sim.sensores().size(), 18);
        for (const QVariant &v : sim.sensores()) {
            const QVariantMap s = v.toMap();
            QCOMPARE(s["estado"].toString(), QString("OK"));
            QVERIFY(s["valor"].toDouble() >= s["min"].toDouble());
            QVERIFY(s["valor"].toDouble() <= s["max"].toDouble());
        }
        QVERIFY(sim.disponible("S-H2B"));
        QVERIFY(std::isnan(sim.lectura("NO-EXISTE")));
        QVERIFY(sim.estadoSensor("NO-EXISTE").isEmpty());
    }

    void ruidoAcotadoYSaturacionEnRango()
    {
        Simulador sim;
        preparar(sim);
        QVERIFY(sim.setRango("S-T1", 0, 5)); // más estrecho que el valor real
        for (int i = 0; i < 20; ++i) {
            sim.avanzar(1);
            QVERIFY(sim.lectura("S-T1") <= 5.0);
            QCOMPARE(sim.estadoSensor("S-T1"), QString("OK"));
        }
        QVERIFY(!sim.setRango("S-T1", 10, 10)); // mínimo >= máximo se rechaza
        QVERIFY(!sim.setRango("S-T1", 10, 2));
    }

    void sinRuidoLaLecturaEsElValorReal()
    {
        Simulador sim;
        preparar(sim, {"S-T1"});
        sim.avanzar(1);
        const QVariantMap s = sim.sensor("S-T1");
        QCOMPARE(s["valor"].toDouble(), std::round(s["real"].toDouble() * 10) / 10);
    }

    void modoManualYValorFueraDeRango()
    {
        Simulador sim;
        preparar(sim);
        sim.setModoManual("S-T2", true);
        sim.setValorManual("S-T2", 25.0);
        QCOMPARE(sim.lectura("S-T2"), 25.0);
        QVERIFY(sim.disponible("S-T2"));

        QSignalSpy spy(&sim, &Simulador::estadoSensorCambiado);
        sim.setValorManual("S-T2", 80.0); // rango de S-T2: -10..50
        QCOMPARE(sim.estadoSensor("S-T2"), QString("ANOMALO"));
        QVERIFY(!sim.disponible("S-T2"));
        QCOMPARE(spy.count(), 1);
        QCOMPARE(spy.at(0).at(0).toString(), QString("S-T2"));

        sim.setModoManual("S-T2", false);
        QCOMPARE(sim.estadoSensor("S-T2"), QString("OK"));
    }

    void desconexionDesactivacionYAnomalia()
    {
        Simulador sim;
        preparar(sim);
        const double antes = sim.lectura("S-H2B");

        sim.setDesconectado("S-H2B", true);
        QCOMPARE(sim.estadoSensor("S-H2B"), QString("SIN_DATOS"));
        QVERIFY(std::isnan(sim.lectura("S-H2B")));
        QCOMPARE(sim.sensor("S-H2B")["ultimaValida"].toDouble(), antes); // se conserva la última buena
        QCOMPARE(sim.sensor("S-H2B")["valorTexto"].toString(), QString("Sin datos"));
        sim.setDesconectado("S-H2B", false);
        QVERIFY(sim.disponible("S-H2B"));

        sim.setActivo("S-RAD", false);
        QCOMPARE(sim.estadoSensor("S-RAD"), QString("DESACTIVADO"));
        QVERIFY(std::isnan(sim.lectura("S-RAD")));
        sim.setActivo("S-RAD", true);

        sim.setAnomalia("S-HR1", true);
        QCOMPARE(sim.estadoSensor("S-HR1"), QString("ANOMALO"));
        QVERIFY(sim.lectura("S-HR1") > 100.0);
    }

    void frecuenciaDeActualizacion()
    {
        Sensor s("X", "Prueba", "G", "u", 0, 10, 0, 500, 1);
        int publicaciones = 0;
        for (int i = 0; i < 50; ++i) publicaciones += s.avanzar(100) ? 1 : 0; // 5 s
        QCOMPARE(publicaciones, 10);
        s.setPeriodoMs(10); // se recorta al mínimo
        QCOMPARE(s.periodoMs(), Sensor::PeriodoMinMs);
        s.setPeriodoMs(999999);
        QCOMPARE(s.periodoMs(), Sensor::PeriodoMaxMs);
    }

    void cambioBruscoExterior()
    {
        Simulador sim;
        preparar(sim, {"S-TE"});
        const double antes = sim.sensor("S-TE")["real"].toDouble();
        sim.cambioBrusco("S-TE", -6.0);
        QVERIFY(qAbs(sim.lectura("S-TE") - (antes - 6.0)) < 0.2);
    }

    void cambioProgresivoInterior()
    {
        Simulador sim;
        preparar(sim, {"S-H1A"});
        sim.setValvula(0, 0, false);
        const double inicio = sim.sensor("S-H1A")["real"].toDouble();
        sim.cambioProgresivo("S-H1A", 90.0, 10.0);
        sim.avanzar(5);
        const double mitad = sim.lectura("S-H1A");
        QVERIFY(mitad > inicio + 10 && mitad < 90.0);
        QVERIFY(sim.sensor("S-H1A")["rampaActiva"].toBool());
        sim.avanzar(6);
        QVERIFY(!sim.sensor("S-H1A")["rampaActiva"].toBool());
        QVERIFY(qAbs(sim.lectura("S-H1A") - 90.0) <= 1.0);
    }

    void heladaYRespuestaDeLosActuadores()
    {
        Simulador sim;
        preparar(sim, {"S-T1", "S-T2"});
        // Nave 2: sin calefacción y ventanas al 35 %; nave 1: calefacción a 18 °C.
        sim.setCalefaccion(1, false);
        sim.setVentanas(1, 35);
        sim.provocarHelada();
        sim.avanzar(300);
        QVERIFY2(sim.lectura("S-T2") < 3.0, qPrintable(QString::number(sim.lectura("S-T2"))));
        QVERIFY(sim.lectura("S-T1") > 3.0);

        // Lo que haría el operario: cerrar ventanas y encender calefacción.
        sim.setVentanas(1, 0);
        sim.setCalefaccion(1, true);
        sim.setConsigna(1, 14);
        sim.avanzar(300);
        QVERIFY2(sim.lectura("S-T2") > 3.5, qPrintable(QString::number(sim.lectura("S-T2"))));

        sim.restablecerClima();
        QVERIFY(!sim.sensor("S-TE")["rampaActiva"].toBool());
    }

    void riegoBombaAveriadaYCorteDeAgua()
    {
        Simulador sim;
        preparar(sim, {"S-H1A", "S-H1B", "S-H3A"});
        sim.setValvula(0, 0, true);
        const double a0 = sim.lectura("S-H1A");
        sim.avanzar(60);
        QVERIFY(sim.lectura("S-H1A") > a0 + 3); // regando sube
        QVERIFY(sim.regando(0, 0));

        sim.setBombaAveriada(0, true);
        QVERIFY(!sim.regando(0, 0));
        const double a1 = sim.lectura("S-H1A");
        sim.avanzar(60);
        QVERIFY(sim.lectura("S-H1A") <= a1); // con la bomba averiada no sube

        sim.setBombaAveriada(0, false);
        sim.setCorteAgua(true);
        sim.setValvula(2, 0, true);
        QVERIFY(!sim.regando(0, 0));
        QVERIFY(!sim.regando(2, 0));
    }

    void entradasNoValidasNoRompenNada()
    {
        Simulador sim;
        preparar(sim);
        sim.setVentanas(7, 50);           // nave inexistente
        sim.setValvula(0, 9, true);       // sector inexistente
        sim.setValorManual("S-T1", qQNaN());
        sim.cambioBrusco("NO-EXISTE", 3);
        sim.setVentanas(0, 250);          // se recorta a 100
        QCOMPARE(sim.naves().at(0).toMap()["ventanas"].toInt(), 100);
        sim.avanzar(-5);                  // tiempo negativo: se ignora
        QCOMPARE(sim.sensores().size(), 18);
    }
};

QTEST_GUILESS_MAIN(TstSimulador)
#include "tst_simulador.moc"
