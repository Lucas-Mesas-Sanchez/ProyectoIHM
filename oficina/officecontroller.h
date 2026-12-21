#ifndef OFFICECONTROLLER_H
#define OFFICECONTROLLER_H

#include <QObject>
#include <QString>
#include <QStringList>
#include <QVariantList>
#include <QVariantMap>
#include <QTimer>
#include <QHash>
#include <QDateTime>

#include "simulador.h"

class OfficeController : public QObject
{
    Q_OBJECT

    // Estado global (main.qml)
    Q_PROPERTY(QString usuario READ usuario NOTIFY usuarioChanged)
    Q_PROPERTY(int vista READ vista WRITE setVista NOTIFY vistaChanged)
    Q_PROPERTY(QString toastMsg READ toastMsg NOTIFY toastMsgChanged)
    Q_PROPERTY(QStringList tabs READ tabs CONSTANT)

    // Login (LoginView.qml)
    Q_PROPERTY(bool loginErrorVisible READ loginErrorVisible WRITE setLoginErrorVisible NOTIFY loginErrorVisibleChanged)

    // Dashboard (DashboardView.qml)
    // Estado actual de las naves e incidencias activas: en vivo desde el simulador.
    Q_PROPERTY(QVariantList naves READ naves NOTIFY navesChanged)
    Q_PROPERTY(QVariantList temp24h READ temp24h CONSTANT)
    Q_PROPERTY(QVariantList incidenciasActivas READ incidenciasActivas NOTIFY navesChanged)
    Q_PROPERTY(QString exteriorTexto READ exteriorTexto NOTIFY navesChanged)
    Q_PROPERTY(QString horaActualizacion READ horaActualizacion NOTIFY horaActualizacionChanged)
    Q_PROPERTY(QVariantList recsResumen READ recsResumen CONSTANT)

    // History (HistoryView.qml)
    Q_PROPERTY(int histNaveSel READ histNaveSel WRITE setHistNaveSel NOTIFY histChanged)
    Q_PROPERTY(int histSectorSel READ histSectorSel WRITE setHistSectorSel NOTIFY histChanged)
    Q_PROPERTY(bool histSoloTabla READ histSoloTabla WRITE setHistSoloTabla NOTIFY histChanged)
    Q_PROPERTY(double histZoom READ histZoom WRITE setHistZoom NOTIFY histChanged)
    Q_PROPERTY(int histHoverIdx READ histHoverIdx WRITE setHistHoverIdx NOTIFY histChanged)
    Q_PROPERTY(bool histVTemp READ histVTemp WRITE setHistVTemp NOTIFY histChanged)
    Q_PROPERTY(bool histVHum READ histVHum WRITE setHistVHum NOTIFY histChanged)
    Q_PROPERTY(bool histVSuelo READ histVSuelo WRITE setHistVSuelo NOTIFY histChanged)
    Q_PROPERTY(QStringList histNavesNames READ histNavesNames CONSTANT)
    Q_PROPERTY(QStringList histSectoresNames READ histSectoresNames CONSTANT)
    Q_PROPERTY(QVariantList histPuntos READ histPuntos CONSTANT)
    Q_PROPERTY(QVariantList histFilas READ histFilas CONSTANT)

    // Comparator (ComparatorView.qml)
    Q_PROPERTY(bool compModoNaves READ compModoNaves WRITE setCompModoNaves NOTIFY compChanged)
    Q_PROPERTY(int compNaveSel READ compNaveSel WRITE setCompNaveSel NOTIFY compChanged)
    Q_PROPERTY(bool compA0 READ compA0 WRITE setCompA0 NOTIFY compChanged)
    Q_PROPERTY(bool compA1 READ compA1 WRITE setCompA1 NOTIFY compChanged)
    Q_PROPERTY(bool compA2 READ compA2 WRITE setCompA2 NOTIFY compChanged)
    Q_PROPERTY(bool compVerTempRad READ compVerTempRad WRITE setCompVerTempRad NOTIFY compChanged)
    Q_PROPERTY(QStringList compFechas READ compFechas CONSTANT)
    Q_PROPERTY(QVariantList compTempRad READ compTempRad CONSTANT)
    Q_PROPERTY(QVariantList compItems READ compItems NOTIFY compChanged)

    //ALarmas (AlarmView.qml)
    Q_PROPERTY(QString alarmFiltroSev READ alarmFiltroSev WRITE setAlarmFiltroSev NOTIFY alarmChanged)
    Q_PROPERTY(int alarmSelIndex READ alarmSelIndex WRITE setAlarmSelIndex NOTIFY alarmChanged)
    Q_PROPERTY(QVariantList alarmIncidencias READ alarmIncidencias CONSTANT)
    Q_PROPERTY(QVariantList alarmCurvaTemp READ alarmCurvaTemp CONSTANT)
    Q_PROPERTY(QVariantMap alarmActual READ alarmActual NOTIFY alarmChanged)

    // Recommendations (RecommendationsView.qml)
    Q_PROPERTY(int recNaveIdx READ recNaveIdx WRITE setRecNaveIdx NOTIFY recChanged)
    Q_PROPERTY(int recSectorIdx READ recSectorIdx WRITE setRecSectorIdx NOTIFY recChanged)
    Q_PROPERTY(int recValorPropuesto READ recValorPropuesto WRITE setRecValorPropuesto NOTIFY recChanged)
    Q_PROPERTY(QString recOrigenNota READ recOrigenNota WRITE setRecOrigenNota NOTIFY recChanged)
    Q_PROPERTY(QString recFiltroEstado READ recFiltroEstado WRITE setRecFiltroEstado NOTIFY recChanged)
    Q_PROPERTY(bool recSimularFallo READ recSimularFallo WRITE setRecSimularFallo NOTIFY recChanged)
    Q_PROPERTY(QString recEstadoEnvio READ recEstadoEnvio WRITE setRecEstadoEnvio NOTIFY recChanged)
    Q_PROPERTY(QStringList recNavesNames READ recNavesNames CONSTANT)
    Q_PROPERTY(QStringList recSectoresNames READ recSectoresNames CONSTANT)
    Q_PROPERTY(QVariantList recEnviadas READ recEnviadas NOTIFY recEnviadasChanged)

public:
    explicit OfficeController(Simulador *simulador, QObject *parent = nullptr);

    QString usuario() const { return m_usuario; }
    int vista() const { return m_vista; }
    void setVista(int v);
    QString toastMsg() const { return m_toastMsg; }
    QStringList tabs() const { return m_tabs; }
    bool loginErrorVisible() const { return m_loginErrorVisible; }
    void setLoginErrorVisible(bool v);

    QVariantList naves() const { return m_navesVivo; }
    QVariantList temp24h() const { return m_temp24h; }
    QVariantList incidenciasActivas() const { return m_incidenciasVivo; }
    QString exteriorTexto() const { return m_exteriorTexto; }
    QString horaActualizacion() const { return m_horaActualizacion; }
    QVariantList recsResumen() const { return m_recsResumen; }

    int histNaveSel() const { return m_histNaveSel; }
    void setHistNaveSel(int v);
    int histSectorSel() const { return m_histSectorSel; }
    void setHistSectorSel(int v);
    bool histSoloTabla() const { return m_histSoloTabla; }
    void setHistSoloTabla(bool v);
    double histZoom() const { return m_histZoom; }
    void setHistZoom(double v);
    int histHoverIdx() const { return m_histHoverIdx; }
    void setHistHoverIdx(int v);
    bool histVTemp() const { return m_histVTemp; }
    void setHistVTemp(bool v);
    bool histVHum() const { return m_histVHum; }
    void setHistVHum(bool v);
    bool histVSuelo() const { return m_histVSuelo; }
    void setHistVSuelo(bool v);
    QStringList histNavesNames() const { return m_navesNames; }
    QStringList histSectoresNames() const { return { "Todos", "Sector A", "Sector B", "Sector C" }; }
    QVariantList histPuntos() const { return m_histPuntos; }
    QVariantList histFilas() const { return m_histFilas; }

    bool compModoNaves() const { return m_compModoNaves; }
    void setCompModoNaves(bool v);
    int compNaveSel() const { return m_compNaveSel; }
    void setCompNaveSel(int v);
    bool compA0() const { return m_compA0; }
    void setCompA0(bool v);
    bool compA1() const { return m_compA1; }
    void setCompA1(bool v);
    bool compA2() const { return m_compA2; }
    void setCompA2(bool v);
    bool compVerTempRad() const { return m_compVerTempRad; }
    void setCompVerTempRad(bool v);
    QStringList compFechas() const { return m_compFechas; }
    QVariantList compTempRad() const { return m_compTempRad; }
    QVariantList compItems() const { return m_compModoNaves ? m_compItemsNaves : m_compItemsSectores; }

    QString alarmFiltroSev() const {return m_alarmFiltroSev;}
    void setAlarmFiltroSev(const QString &v);
    int alarmSelIndex() const {return m_alarmSelIndex;}
    void setAlarmSelIndex(int v);
    QVariantList alarmIncidencias() const {return m_alarmIncidencias;}
    QVariantList alarmCurvaTemp() const {return m_alarmCurvaTemp;}
    QVariantMap alarmActual() const;

    int recNaveIdx() const { return m_recNaveIdx; }
    void setRecNaveIdx(int v);
    int recSectorIdx() const { return m_recSectorIdx; }
    void setRecSectorIdx(int v);
    int recValorPropuesto() const { return m_recValorPropuesto; }
    void setRecValorPropuesto(int v);
    QString recOrigenNota() const { return m_recOrigenNota; }
    void setRecOrigenNota(const QString &v);
    QString recFiltroEstado() const { return m_recFiltroEstado; }
    void setRecFiltroEstado(const QString &v);
    bool recSimularFallo() const { return m_recSimularFallo; }
    void setRecSimularFallo(bool v);
    QString recEstadoEnvio() const { return m_recEstadoEnvio; }
    void setRecEstadoEnvio(const QString &v);
    QStringList recNavesNames() const { return m_navesNames; }
    QStringList recSectoresNames() const { return { "Sector A", "Sector B", "Sector C" }; }
    QVariantList recEnviadas() const { return m_recEnviadas; }

    Q_INVOKABLE void enviarRecomendacion(bool esReintento = false);
    Q_INVOKABLE void cancelarRecomendacion();

    Q_INVOKABLE void mostrarToast(const QString &msg);
    Q_INVOKABLE void intentarLogin(const QString &user, const QString &pass);
    Q_INVOKABLE void cerrarSesion();

    Q_INVOKABLE void toggleHistVar(int idx);
    Q_INVOKABLE void ajustarZoomHist(double delta);

    Q_INVOKABLE void toggleCompChip(int idx);

signals:
    void usuarioChanged();
    void vistaChanged();
    void toastMsgChanged();
    void loginErrorVisibleChanged();
    void histChanged();
    void compChanged();
    void alarmChanged();
    void recChanged();
    void recEnviadasChanged();
    void navesChanged();
    void horaActualizacionChanged();

private:
    void actualizarDesdeSimulador();
    QString textoLectura(const QString &id, int decimales, const QString &unidad) const;

    Simulador *m_sim;
    QVariantList m_navesVivo;
    QVariantList m_incidenciasVivo;
    QString m_exteriorTexto;
    QString m_horaActualizacion;
    QHash<QString, QDateTime> m_incidenciaDesde; // primera vez que se vio cada incidencia

    QTimer m_toastTimer;
    QString m_usuario;
    int m_vista = 0; // 0:Login, 1:Inicio, 2:Histórico, 3:Comparador, 4:Alarmas, 5:Recomendaciones
    QString m_toastMsg;
    QStringList m_tabs = { "Inicio", "Histórico", "Comparador", "Alarmas", "Recomendaciones" };
    QStringList m_navesNames = { "Invernadero 1", "Invernadero 2", "Invernadero 3" };
    bool m_loginErrorVisible = false;

    QVariantList m_naves;
    QVariantList m_temp24h;
    QVariantList m_recsResumen;

    int m_histNaveSel = 2;
    int m_histSectorSel = 0;
    bool m_histSoloTabla = false;
    double m_histZoom = 1.0;
    int m_histHoverIdx = -1;
    bool m_histVTemp = true;
    bool m_histVHum = true;
    bool m_histVSuelo = true;
    QVariantList m_histPuntos;
    QVariantList m_histFilas;

    bool m_compModoNaves = false;
    int m_compNaveSel = 2;
    bool m_compA0 = true;
    bool m_compA1 = true;
    bool m_compA2 = false;
    bool m_compVerTempRad = true;
    QStringList m_compFechas;
    QVariantList m_compTempRad;
    QVariantList m_compItemsNaves;
    QVariantList m_compItemsSectores;

    QString m_alarmFiltroSev = "Todas";
    int m_alarmSelIndex = 2;
    QVariantList m_alarmIncidencias;
    QVariantList m_alarmCurvaTemp;

    int m_recNaveIdx = 2;
    int m_recSectorIdx = 0;
    int m_recValorPropuesto = 18;
    QString m_recOrigenNota = "Nave y sector rellenados desde el Comparador";
    QString m_recFiltroEstado = "Todas";
    bool m_recSimularFallo = false;
    QString m_recEstadoEnvio;
    QVariantList m_recEnviadas;
};

#endif // OFFICECONTROLLER_H