#ifndef APPCONTROLLER_H
#define APPCONTROLLER_H

#include <QObject>
#include <QTimer>
#include <QStringList>
#include <QVariantList>
#include <QVariantMap>

#include "simulador.h"

struct SectorData {
    QString id;
    QString nombre;
    int humMin;
    int humMax;
    bool valvulaAbierta;
    QString proximoRiego;
    int riegoMin;
    int cosechaKg;
};

struct NaveData {
    QString nombre;
    QString tituloSector;
    QString corto;
    QString cultivo;
    QString estado;
    int consignaTemp;
    bool modoManual;
    int ventanas;
    bool calefaccion;
    int mallas;
    bool avisoActivo;
    QString avisoTexto;
    QStringList avisoDetalles;
    QList<SectorData> sectores;
    QString firmaAviso{}; // sensores con incidencia que generaron el aviso actual
};

struct RecomendacionData {
    QString autor;
    QString texto;
    int naveIndex;
    int sectorIndex;
    int destino;
    QString estado; // "PENDIENTE", "APLICADA", "DESCARTADA"
};

class AppController : public QObject
{
    Q_OBJECT
    // --- Login y Sesión ---
    Q_PROPERTY(QStringList operarios READ operarios CONSTANT)
    Q_PROPERTY(int operarioIndex READ operarioIndex WRITE setOperarioIndex NOTIFY loginChanged)
    Q_PROPERTY(QString codigoPin READ codigoPin NOTIFY loginChanged)
    Q_PROPERTY(QString operarioActivo READ operarioActivo NOTIFY sesionChanged)
    Q_PROPERTY(int pantallaActual READ pantallaActual WRITE setPantallaActual NOTIFY pantallaChanged)
    Q_PROPERTY(QString fechaHora READ fechaHora NOTIFY fechaHoraChanged)
    Q_PROPERTY(QString toastTexto READ toastTexto NOTIFY toastChanged)

    // --- Exterior (GeneralView) ---
    // Lecturas en vivo del simulador. Sin dato -> texto "Sin datos", nunca 0.
    Q_PROPERTY(double tempExt READ tempExt NOTIFY lecturasChanged)
    Q_PROPERTY(QString exteriorTexto READ exteriorTexto NOTIFY lecturasChanged)
    Q_PROPERTY(QVariantList lecturasNaves READ lecturasNaves NOTIFY lecturasChanged)
    Q_PROPERTY(QVariantMap lecturaSector READ lecturaSector NOTIFY lecturasChanged)
    Q_PROPERTY(QVariantList navesList READ navesList NOTIFY navesChanged)

    // --- Invernadero y Edición (GreenhouseView) ---
    Q_PROPERTY(int naveSeleccionada READ naveSeleccionada WRITE setNaveSeleccionada NOTIFY naveChanged)
    Q_PROPERTY(QVariantMap naveActual READ naveActual NOTIFY naveChanged)
    Q_PROPERTY(int editConsigna READ editConsigna NOTIFY editChanged)
    Q_PROPERTY(bool editManual READ editManual NOTIFY editChanged)
    Q_PROPERTY(int editVentanas READ editVentanas NOTIFY editChanged)
    Q_PROPERTY(bool editCalefaccion READ editCalefaccion NOTIFY editChanged)
    Q_PROPERTY(int editMallas READ editMallas NOTIFY editChanged)
    Q_PROPERTY(bool cambioClima READ cambioClima NOTIFY editChanged)
    Q_PROPERTY(bool cambioAct READ cambioAct NOTIFY editChanged)
    Q_PROPERTY(bool hayCambios READ hayCambios NOTIFY editChanged)
    Q_PROPERTY(QString resumenCambios READ resumenCambios NOTIFY editChanged)

    // --- Sector y Edición (SectorView) ---
    Q_PROPERTY(int sectorSeleccionado READ sectorSeleccionado WRITE setSectorSeleccionado NOTIFY sectorChanged)
    Q_PROPERTY(QVariantList sectoresList READ sectoresList NOTIFY sectorChanged)
    Q_PROPERTY(QVariantMap sectorActual READ sectorActual NOTIFY sectorChanged)
    Q_PROPERTY(bool editValvula READ editValvula NOTIFY sectorEditChanged)
    Q_PROPERTY(int editRiego READ editRiego NOTIFY sectorEditChanged)
    Q_PROPERTY(int editCosecha READ editCosecha NOTIFY sectorEditChanged)
    Q_PROPERTY(bool cambioRiego READ cambioRiego NOTIFY sectorEditChanged)
    Q_PROPERTY(bool cambioCosecha READ cambioCosecha NOTIFY sectorEditChanged)
    Q_PROPERTY(bool hayCambiosSector READ hayCambiosSector NOTIFY sectorEditChanged)
    Q_PROPERTY(QString resumenCambiosSector READ resumenCambiosSector NOTIFY sectorEditChanged)

    // --- Recomendaciones ---
    Q_PROPERTY(bool soloPendientes READ soloPendientes WRITE setSoloPendientes NOTIFY recomendacionesChanged)
    Q_PROPERTY(int pendientesCount READ pendientesCount NOTIFY recomendacionesChanged)
    Q_PROPERTY(QVariantList recomendacionesVisibles READ recomendacionesVisibles NOTIFY recomendacionesChanged)

    // --- Alarma Crítica ---
    Q_PROPERTY(bool alarmaActiva READ alarmaActiva NOTIFY alarmaChanged)
    Q_PROPERTY(bool alarmaSilenciada READ alarmaSilenciada NOTIFY alarmaChanged)
    Q_PROPERTY(bool alarmaVentanasCerradas READ alarmaVentanasCerradas NOTIFY alarmaChanged)
    Q_PROPERTY(bool alarmaCalefaccionEncendida READ alarmaCalefaccionEncendida NOTIFY alarmaChanged)
    Q_PROPERTY(bool puedeResolverAlarma READ puedeResolverAlarma NOTIFY alarmaChanged)
    Q_PROPERTY(QString alarmaTipo READ alarmaTipo NOTIFY alarmaChanged)
    Q_PROPERTY(QString alarmaTitulo READ alarmaTitulo NOTIFY alarmaChanged)
    Q_PROPERTY(QString alarmaEstado READ alarmaEstado NOTIFY lecturasChanged)
    Q_PROPERTY(QString alarmaCausa READ alarmaCausa NOTIFY lecturasChanged)

    // --- Modal de Confirmación ---
    Q_PROPERTY(bool mostrarConfirmacion READ mostrarConfirmacion NOTIFY modalChanged)
    Q_PROPERTY(QString tituloConfirmacion READ tituloConfirmacion NOTIFY modalChanged)
    Q_PROPERTY(QStringList detallesConfirmacion READ detallesConfirmacion NOTIFY modalChanged)
    Q_PROPERTY(QString textoConfirmar READ textoConfirmar NOTIFY modalChanged)
    Q_PROPERTY(QString textoCancelar READ textoCancelar NOTIFY modalChanged)
    Q_PROPERTY(bool esDestructivo READ esDestructivo NOTIFY modalChanged)

public:
    explicit AppController(Simulador *simulador, QObject *parent = nullptr);

    // Getters Login y Sesión
    QStringList operarios() const { return m_operarios; }
    int operarioIndex() const { return m_operarioIndex; }
    void setOperarioIndex(int index);
    QString codigoPin() const { return m_codigoPin; }
    QString operarioActivo() const { return m_operarioActivo; }
    int pantallaActual() const { return m_pantallaActual; }
    void setPantallaActual(int pantalla);
    QString fechaHora() const { return m_fechaHora; }
    QString toastTexto() const { return m_toastTexto; }

    // Getters GeneralView
    double tempExt() const;
    QString exteriorTexto() const;
    QVariantList lecturasNaves() const;
    QVariantMap lecturaSector() const;
    QVariantList navesList() const;

    // Getters GreenhouseView
    int naveSeleccionada() const { return m_naveSeleccionada; }
    void setNaveSeleccionada(int index);
    QVariantMap naveActual() const;
    int editConsigna() const { return m_editConsigna; }
    bool editManual() const { return m_editManual; }
    int editVentanas() const { return m_editVentanas; }
    bool editCalefaccion() const { return m_editCalefaccion; }
    int editMallas() const { return m_editMallas; }
    bool cambioClima() const;
    bool cambioAct() const;
    bool hayCambios() const { return cambioClima() || cambioAct(); }
    QString resumenCambios() const;

    // Getters SectorView
    int sectorSeleccionado() const { return m_sectorSeleccionado; }
    void setSectorSeleccionado(int index);
    QVariantList sectoresList() const;
    QVariantMap sectorActual() const;
    bool editValvula() const { return m_editValvula; }
    int editRiego() const { return m_editRiego; }
    int editCosecha() const { return m_editCosecha; }
    bool cambioRiego() const;
    bool cambioCosecha() const;
    bool hayCambiosSector() const { return cambioRiego() || cambioCosecha(); }
    QString resumenCambiosSector() const;

    // Getters Recomendaciones
    bool soloPendientes() const { return m_soloPendientes; }
    void setSoloPendientes(bool solo);
    int pendientesCount() const;
    QVariantList recomendacionesVisibles() const;

    // Getters Alarma
    bool alarmaActiva() const { return m_alarmaActiva; }
    bool alarmaSilenciada() const { return m_alarmaSilenciada; }
    bool alarmaVentanasCerradas() const { return m_alarmaVentanasCerradas; }
    bool alarmaCalefaccionEncendida() const { return m_alarmaCalefaccionEncendida; }
    bool puedeResolverAlarma() const {
        return m_alarmaSilenciada || m_alarmaVentanasCerradas || m_alarmaCalefaccionEncendida;
    }
    QString alarmaTipo() const { return m_alarmaClave.section(':', 0, 0); }
    QString alarmaTitulo() const;
    QString alarmaEstado() const;
    QString alarmaCausa() const;

    // Getters Modal
    bool mostrarConfirmacion() const { return m_mostrarConfirmacion; }
    QString tituloConfirmacion() const { return m_tituloConfirmacion; }
    QStringList detallesConfirmacion() const { return m_detallesConfirmacion; }
    QString textoConfirmar() const { return m_textoConfirmar; }
    QString textoCancelar() const { return m_textoCancelar; }
    bool esDestructivo() const { return m_esDestructivo; }

    // Invocables Globales / Sesión
    Q_INVOKABLE void resetInactividad();
    Q_INVOKABLE void logout();

    // Invocables Login
    Q_INVOKABLE void agregarDigitoPin(const QString &digito);
    Q_INVOKABLE void borrarDigitoPin();
    Q_INVOKABLE void limpiarPin();
    Q_INVOKABLE void intentarLogin();

    // Invocables General / GreenhouseView
    Q_INVOKABLE void setEditConsigna(int valor);
    Q_INVOKABLE void setEditManual(bool manual);
    Q_INVOKABLE void setEditVentanas(int valor);
    Q_INVOKABLE void toggleEditCalefaccion();
    Q_INVOKABLE void setEditMallas(int valor);
    Q_INVOKABLE void descartarCambiosNave();
    Q_INVOKABLE void aplicarCambiosNave();
    Q_INVOKABLE void resetNaves();
    Q_INVOKABLE void ocultarAvisoNave();
    Q_INVOKABLE void solicitarCambiarNave(int index);
    Q_INVOKABLE void solicitarIrASector(int sectorIndex);
    Q_INVOKABLE void solicitarVolverAGeneral();
    Q_INVOKABLE void revisarAvisoNave();
    Q_INVOKABLE void solicitarAplicarCambiosNave();

    // Invocables SectorView
    Q_INVOKABLE void toggleEditValvula();
    Q_INVOKABLE void setEditRiego(int valor);
    Q_INVOKABLE void setEditCosecha(int valor);
    Q_INVOKABLE void descartarCambiosSector();
    Q_INVOKABLE void solicitarCambiarSector(int index);
    Q_INVOKABLE void solicitarGuardarCambiosSector();
    Q_INVOKABLE void solicitarVolverANave();

    // Invocables Recomendaciones
    Q_INVOKABLE void configurarRecomendacion(int naveIdx, int secIdx, int destino);
    Q_INVOKABLE void marcarRecomendacionAplicada(int origIndex);
    Q_INVOKABLE void solicitarDescartarRecomendacion(int origIndex);
    Q_INVOKABLE void restaurarRecomendacion(int origIndex);

    // Invocables Alarma
    Q_INVOKABLE void dispararAlarmaTest();
    Q_INVOKABLE void silenciarAlarma();
    Q_INVOKABLE void cerrarVentanasAlarma();
    Q_INVOKABLE void encenderCalefaccionAlarma();
    Q_INVOKABLE void resolverAlarma();

    // Invocables Modal
    Q_INVOKABLE void confirmarModal();
    Q_INVOKABLE void cancelarModal();

signals:
    void loginChanged();
    void sesionChanged();
    void pantallaChanged();
    void fechaHoraChanged();
    void toastChanged();
    void navesChanged();
    void naveChanged();
    void editChanged();
    void sectorChanged();
    void sectorEditChanged();
    void recomendacionesChanged();
    void alarmaChanged();
    void modalChanged();
    void lecturasChanged();

private:
    void initDatos();
    // --- Integración con el simulador ---
    void onLecturasSimulador();
    void sincronizarActuadores(int nave);
    void sincronizarTodasLasNaves();
    void evaluarAvisos();
    void evaluarAlarmas();
    void mostrarSiguienteAlarma();
    QString textoLectura(const QString &id, int decimales, const QString &unidad) const;
    void actualizarFechaHora();
    void mostrarToast(const QString &mensaje);
    void cargarEdicionDesdeNave();
    void cargarEdicionDesdeSector();
    void abrirModal(const QString &titulo, const QStringList &detalles,
                    const QString &txtConfirmar, const QString &txtCancelar,
                    bool destructivo, const QString &accion, int paramA = -1);

    static constexpr double UmbralHelada = 3.0; // °C, requisito de la alarma de helada

    Simulador *m_sim;
    QStringList m_condicionesActivas; // fallos presentes ahora ("helada:1", "bomba:0", "agua")
    QStringList m_alarmasPendientes;  // fallos nuevos que aún no se han mostrado
    QString m_alarmaClave;            // fallo que muestra la alarma actual
    QDateTime m_alarmaHora;

    QTimer m_loginTimer;
    QTimer m_relojTimer;
    QTimer m_inactividadTimer;
    QTimer m_toastTimer;

    QStringList m_operarios = {"CARLOS G.", "CARMEN S.", "VICENT"};
    int m_operarioIndex = 0;
    QString m_codigoPin;
    QString m_operarioActivo;
    int m_pantallaActual = 0;
    int m_pantallaPreAlarma = 1;
    int m_segundosInactividad = 900;
    QString m_fechaHora;
    QString m_toastTexto;

    QList<NaveData> m_navesIniciales;
    QList<NaveData> m_naves;
    int m_naveSeleccionada = 1;
    int m_editConsigna = 14;
    bool m_editManual = false;
    int m_editVentanas = 35;
    bool m_editCalefaccion = false;
    int m_editMallas = 0;

    int m_sectorSeleccionado = 1;
    bool m_editValvula = true;
    int m_editRiego = 25;
    int m_editCosecha = 1200;

    QList<RecomendacionData> m_recomendaciones;
    bool m_soloPendientes = false;

    bool m_alarmaActiva = false;
    bool m_alarmaSilenciada = false;
    bool m_alarmaVentanasCerradas = false;
    bool m_alarmaCalefaccionEncendida = false;

    bool m_mostrarConfirmacion = false;
    QString m_tituloConfirmacion;
    QStringList m_detallesConfirmacion;
    QString m_textoConfirmar = "CONFIRMAR Y\nAPLICAR";
    QString m_textoCancelar = "CANCELAR";
    bool m_esDestructivo = false;
    QString m_accionModal;
    int m_modalParamA = -1;
};

#endif // APPCONTROLLER_H