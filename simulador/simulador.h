#ifndef SIMULADOR_H
#define SIMULADOR_H

#include <QDateTime>
#include <QElapsedTimer>
#include <QHash>
#include <QObject>
#include <QRandomGenerator>
#include <QTimer>
#include <QVariantList>
#include <QVariantMap>
#include <QVector>

#include "modelo.h"
#include "sensor.h"

// Simulador de sensores y actuadores del invernadero.
//
// Es la única puerta entre la aplicación y los "datos de campo": los
// controladores (AppController, OfficeController) y la ventana de control QML
// solo usan esta interfaz pública (propiedades, señales e invocables), igual
// que harían con el simulador que entrega el profesor.
//
// Sensores (18), identificados como en el panel:
//   S-TE, S-HRE, S-RAD          temperatura, humedad y radiación exteriores
//   S-T<n>, S-HR<n>             temperatura y humedad interior de la nave n (1..3)
//   S-H<n><X>                   humedad del suelo del sector X (A..C) de la nave n
class Simulador : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool enMarcha READ enMarcha WRITE setEnMarcha NOTIFY enMarchaChanged)
    Q_PROPERTY(bool corteAgua READ corteAgua WRITE setCorteAgua NOTIFY estadoNavesChanged)
    Q_PROPERTY(QString hora READ hora NOTIFY lecturasActualizadas)
    Q_PROPERTY(QVariantList sensores READ sensores NOTIFY lecturasActualizadas)
    Q_PROPERTY(QVariantList naves READ naves NOTIFY estadoNavesChanged)
    Q_PROPERTY(int numNaves READ numNaves CONSTANT)
    Q_PROPERTY(int numSectores READ numSectores CONSTANT)

public:
    static constexpr int NumNaves = ModeloInvernadero::NumNaves;
    static constexpr int NumSectores = ModeloInvernadero::NumSectores;
    static constexpr int TickMs = 100;

    explicit Simulador(QObject *parent = nullptr);

    // Identificadores de sensor (nave y sector empiezan en 0).
    static QString idTempExterior() { return "S-TE"; }
    static QString idHumExterior() { return "S-HRE"; }
    static QString idRadiacion() { return "S-RAD"; }
    static QString idTempInterior(int nave) { return QString("S-T%1").arg(nave + 1); }
    static QString idHumInterior(int nave) { return QString("S-HR%1").arg(nave + 1); }
    static QString idHumSuelo(int nave, int sector) { return QString("S-H%1%2").arg(nave + 1).arg(QChar('A' + sector)); }
    static QStringList idsNave(int nave);

    bool enMarcha() const { return m_enMarcha; }
    void setEnMarcha(bool enMarcha);
    bool corteAgua() const { return m_modelo.corteAgua; }
    void setCorteAgua(bool corte);
    QDateTime ahora() const { return m_ahora; }
    QString hora() const { return m_ahora.toString("hh:mm:ss"); }
    QVariantList sensores() const;
    QVariantList naves() const;
    int numNaves() const { return NumNaves; }
    int numSectores() const { return NumSectores; }

    // --- Lecturas (lo que ve la aplicación) ---
    Q_INVOKABLE double lectura(const QString &id) const;      // NaN si no hay dato
    Q_INVOKABLE bool disponible(const QString &id) const;     // true solo si estado OK
    Q_INVOKABLE QString estadoSensor(const QString &id) const; // OK | SIN_DATOS | ANOMALO | DESACTIVADO
    Q_INVOKABLE QVariantMap sensor(const QString &id) const;  // lectura + configuración

    // --- Configuración de cada sensor ---
    Q_INVOKABLE void setActivo(const QString &id, bool activo);
    Q_INVOKABLE void setDesconectado(const QString &id, bool desconectado);
    Q_INVOKABLE void setAnomalia(const QString &id, bool anomalia);
    Q_INVOKABLE void setModoManual(const QString &id, bool manual);
    Q_INVOKABLE void setValorManual(const QString &id, double valor);
    Q_INVOKABLE bool setRango(const QString &id, double min, double max);
    Q_INVOKABLE void setPeriodo(const QString &id, int ms);
    Q_INVOKABLE void setRuido(const QString &id, double sigma);
    // Cambios de la magnitud medida (afectan al modelo, no solo a la lectura).
    Q_INVOKABLE void cambioBrusco(const QString &id, double delta);
    Q_INVOKABLE void cambioProgresivo(const QString &id, double objetivo, double segundos);
    Q_INVOKABLE void cancelarCambio(const QString &id);

    // --- Actuadores (los manda la aplicación) ---
    Q_INVOKABLE void setVentanas(int nave, int porcentaje);
    Q_INVOKABLE void setCalefaccion(int nave, bool encendida);
    Q_INVOKABLE void setMallas(int nave, int porcentaje);
    Q_INVOKABLE void setConsigna(int nave, double grados);
    Q_INVOKABLE void setValvula(int nave, int sector, bool abierta);

    // --- Fallos y escenarios del enunciado ---
    Q_INVOKABLE void setBombaAveriada(int nave, bool averiada);
    Q_INVOKABLE bool bombaAveriada(int nave) const;
    Q_INVOKABLE bool regando(int nave, int sector) const;
    Q_INVOKABLE void provocarHelada();   // el exterior baja a -4 °C en 45 s, de noche
    Q_INVOKABLE void restablecerClima(); // vuelve a la curva diaria exterior

    // Avanza la simulación `segundos` (lo usa el temporizador y las pruebas).
    Q_INVOKABLE void avanzar(double segundos);
    void setSemilla(quint32 semilla) { m_rng.seed(semilla); }

signals:
    void lecturasActualizadas();                          // algún sensor publicó lectura
    void estadoSensorCambiado(const QString &id, const QString &estado);
    void estadoNavesChanged();                            // actuadores, bombas o agua
    void enMarchaChanged();

private:
    int indice(const QString &id) const { return m_indice.value(id, -1); }
    bool naveValida(int nave) const { return nave >= 0 && nave < NumNaves; }
    void republicar(int i);
    QVariantMap mapaSensor(int i) const;

    ModeloInvernadero m_modelo;
    QVector<Sensor> m_sensores; // mismo orden que las variables del modelo
    QHash<QString, int> m_indice;
    QRandomGenerator m_rng;
    QDateTime m_ahora;
    QTimer m_timer;
    QElapsedTimer m_reloj;
    bool m_enMarcha = false;
};

#endif // SIMULADOR_H
