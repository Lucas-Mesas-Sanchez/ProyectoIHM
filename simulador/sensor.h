#ifndef SENSOR_H
#define SENSOR_H

#include <QDateTime>
#include <QRandomGenerator>
#include <QString>

// Un sensor simulado. No conoce el invernadero: recibe el valor "real" de la
// magnitud que mide y produce la lectura que verá la aplicación, aplicando
// ruido, rango de medida, frecuencia de muestreo, modo manual y fallos.
class Sensor
{
public:
    enum class Estado { Ok, SinDatos, Anomalo, Desactivado };

    Sensor(const QString &id, const QString &nombre, const QString &grupo,
           const QString &unidad, double min, double max,
           double ruido, int periodoMs, int decimales);

    // Avanza el reloj del sensor; true si en este paso toca publicar lectura.
    bool avanzar(int ms);
    // Genera la lectura a partir del valor real. Devuelve true si cambió el estado.
    bool medir(double valorReal, QRandomGenerator &rng, const QDateTime &ahora);
    // Fuerza que la siguiente llamada a avanzar() publique (tras un cambio de configuración).
    void publicarYa() { m_acumMs = m_periodoMs; }

    // --- Lectura publicada ---
    Estado estado() const { return m_estado; }
    bool disponible() const { return m_estado == Estado::Ok; }
    double valor() const { return m_valor; }               // NaN si no hay lectura
    double ultimaValida() const { return m_ultimaValida; } // NaN si nunca la hubo
    QDateTime horaUltimaValida() const { return m_horaUltimaValida; }
    QString textoValor() const;                            // "20.3 °C" o "Sin datos"
    static QString codigoEstado(Estado e);                 // "OK", "SIN_DATOS", ...
    static QString textoEstado(Estado e);                  // "Correcto", "Sin datos", ...

    // --- Configuración (validada: valores fuera de límites se recortan o se rechazan) ---
    bool setRango(double min, double max);
    void setPeriodoMs(int ms);
    void setRuido(double sigma);
    void setActivo(bool activo) { m_activo = activo; publicarYa(); }
    void setDesconectado(bool d) { m_desconectado = d; publicarYa(); }
    void setAnomalia(bool a) { m_anomalia = a; publicarYa(); }
    void setManual(bool manual) { m_manual = manual; publicarYa(); }
    void setValorManual(double v) { m_valorManual = v; publicarYa(); }

    QString id, nombre, grupo, unidad;
    int decimales;
    double min() const { return m_min; }
    double max() const { return m_max; }
    double ruido() const { return m_ruido; }
    int periodoMs() const { return m_periodoMs; }
    bool activo() const { return m_activo; }
    bool desconectado() const { return m_desconectado; }
    bool anomalia() const { return m_anomalia; }
    bool manual() const { return m_manual; }
    double valorManual() const { return m_valorManual; }

    static constexpr int PeriodoMinMs = 100;
    static constexpr int PeriodoMaxMs = 60000;

private:
    double m_min, m_max, m_ruido;
    int m_periodoMs;
    int m_acumMs;
    bool m_activo = true;
    bool m_desconectado = false;
    bool m_anomalia = false;
    bool m_manual = false;
    double m_valorManual = 0;

    Estado m_estado = Estado::SinDatos;
    double m_valor;
    double m_ultimaValida;
    QDateTime m_horaUltimaValida;
};

#endif // SENSOR_H
