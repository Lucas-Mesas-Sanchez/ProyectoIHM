#ifndef MODELO_H
#define MODELO_H

#include <QDateTime>

// Modelo físico simplificado de los 3 invernaderos. Calcula el valor "real" de
// cada magnitud; los sensores (sensor.h) lo miden después con ruido y fallos.
//
// Escala de tiempo acelerada: las constantes térmicas son de ~1 minuto en lugar
// de ~30 para que una helada o un riego se vean en una demo de pocos minutos.
class ModeloInvernadero
{
public:
    static constexpr int NumNaves = 3;
    static constexpr int NumSectores = 3;

    // Índices de las variables (mismo orden que los sensores del simulador).
    enum { TempExt = 0, HumExt = 1, Radiacion = 2, PrimeraNave = 3, PorNave = 5 };
    static constexpr int NumVariables = PrimeraNave + NumNaves * PorNave; // 18
    static int tempInt(int nave) { return PrimeraNave + nave * PorNave; }
    static int humInt(int nave) { return PrimeraNave + nave * PorNave + 1; }
    static int humSuelo(int nave, int sector) { return PrimeraNave + nave * PorNave + 2 + sector; }
    static bool esExterior(int var) { return var < PrimeraNave; }

    struct Nave {
        int ventanas = 0;          // % apertura
        bool calefaccion = false;  // orden del operario (ON/OFF)
        int mallas = 0;            // % sombreo
        double consigna = 14;      // °C; el calefactor tiene termostato propio
        bool valvula[NumSectores] = {false, false, false};
        bool bombaAveriada = false;
        bool calentando = false;   // calefactor quemando ahora mismo (histéresis)
    };

    ModeloInvernadero();

    void avanzar(double dt, const QDateTime &ahora);
    // Pone las variables interiores en su equilibrio para arrancar sin saltos.
    void equilibrar(const QDateTime &ahora);

    double valor(int var) const { return m_real[var]; }
    bool regando(int nave, int sector) const;

    // Cambio brusco: el valor salta `delta` al instante.
    void cambioBrusco(int var, double delta, const QDateTime &ahora);
    // Cambio progresivo: lleva la variable linealmente a `objetivo` en `segundos`.
    void cambioProgresivo(int var, double objetivo, double segundos);
    void cancelarRampa(int var) { m_rampa[var].activa = false; }
    bool rampaActiva(int var) const { return m_rampa[var].activa; }
    double rampaObjetivo(int var) const { return m_rampa[var].objetivo; }
    double rampaRestante(int var) const { return m_rampa[var].restante; }
    // Quita desplazamientos y rampas del clima exterior: vuelve a la curva diaria.
    void restablecerExterior();

    Nave naves[NumNaves];
    bool corteAgua = false;

private:
    double curvaTempExt(const QDateTime &t) const;
    double curvaRadiacion(const QDateTime &t) const;
    double humExtDesdeTemp(double tempExt) const;
    double tempEquilibrio(int nave) const;
    double humEquilibrio(int nave) const;
    void calcularExterior(const QDateTime &ahora, double dt = 0.0);
    bool avanzarRampa(int var, double dt, const QDateTime &ahora);

    struct Rampa { bool activa = false; double objetivo = 0; double restante = 0; };

    double m_real[NumVariables] = {};
    double m_offset[PrimeraNave] = {}; // desplazamiento sobre la curva diaria exterior
    Rampa m_rampa[NumVariables];
};

#endif // MODELO_H
