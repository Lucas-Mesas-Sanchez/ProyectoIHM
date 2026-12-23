# Sistema de Gestión de Invernaderos (Qt / QML)

Repositorio con los dos prototipos interactivos de escritorio desarrollados en **Qt / QML** y configurados de forma independiente con **qmake** (`.pro`):

1. **Aplicación de Invernadero (`invernadero/`):** interfaz de panel de campo orientada a los operarios para el control directo de las naves, supervisión de sensores, gestión de actuadores, atención de alarmas y aplicación o descarte de recomendaciones.
2. **Aplicación de Oficina (`oficina/`):** interfaz de escritorio (`1920×1080`, adaptable desde `1366×768`) orientada al personal técnico para la monitorización global, análisis histórico, comparación entre sectores, registro de incidencias y envío de recomendaciones al panel.
3. **Simulador de sensores (`simulador/`):** clase C++ (`Simulador`) expuesta a QML mediante propiedades y señales, compartida por las dos aplicaciones. Genera en vivo los 18 sensores del enunciado (clima exterior, clima interior de cada nave y humedad del suelo de cada sector), mantiene el estado de bombas, válvulas, ventanas, calefacción y mallas, y permite provocar los fallos (helada, bomba averiada, sensor sin datos, corte de agua) desde su propia ventana de control.

Ambos proyectos son "plug and pay", los abres los construyes y los ejectuas sin ningún paso extra

---

## Simulador de sensores (`simulador/`)

Simulador de los sensores y actuadores de los tres invernaderos. Lo comparten las
dos aplicaciones del repositorio: el panel táctil (`invernadero/`) y la oficina (`oficina/`).

### 1. Objetivo

El enunciado pide que la aplicación lea los datos de campo de **una clase C++ expuesta a
QML mediante propiedades y señales**, a la que solo se accede por su interfaz pública.
Este módulo es esa clase (`Simulador`). Hasta ahora todos los datos del proyecto estaban
escritos a mano en los controladores; con el simulador:

- las temperaturas, humedades y la radiación **cambian con el tiempo** y responden a los
  actuadores (cerrar ventanas o encender la calefacción calienta de verdad la nave);
- se pueden **provocar los fallos del enunciado** (helada, bomba averiada, sensor sin datos,
  corte de agua) y ver cómo reacciona la interfaz;
- un sensor sin datos se muestra como **«Sin datos»**, nunca como 0, y una lectura
  imposible como **«Anómala»**.

Si el profesor entrega su propio simulador, solo hay que adaptar los métodos marcados como
«Integración con el simulador» de `AppController` y `actualizarDesdeSimulador()` de
`OfficeController`: las vistas QML no hablan con el simulador directamente.

### 2. Arquitectura

```
simulador/
├── sensor.h/.cpp          Medida: ruido, rango, frecuencia, modo manual, fallos del sensor
├── modelo.h/.cpp          Física del invernadero: clima exterior, temperatura, humedad, riego
├── simulador.h/.cpp       QObject con la interfaz pública (propiedades, señales, invocables)
├── SimuladorVentana.qml   Ventana de control para probar y hacer la demo
├── simulador.qrc / .pri   Integración en qmake (los dos .pro hacen include del .pri)
└── tests/                 Pruebas unitarias con Qt Test
```

Hay tres capas separadas:

| Capa | Qué hace | Qué no hace |
|---|---|---|
| **Simulación** (`modelo`, `sensor`) | Calcula el valor real de cada magnitud y lo convierte en lectura | No sabe nada de Qt Quick ni de la app |
| **Comunicación** (`Simulador`) | Publica lecturas por señales; recibe órdenes de actuadores | No decide alarmas ni textos de la interfaz |
| **Interfaz** (controladores + QML) | Decide avisos y alarmas, formatea «Sin datos», pinta | No genera datos |

Flujo de datos:

```
            órdenes de actuadores (setVentanas, setCalefaccion, setValvula…)
AppController ─────────────────────────────────────────────▶ Simulador ──▶ ModeloInvernadero
OfficeController ◀─── lecturasActualizadas / estadoNavesChanged ───┘           │ valor real
      │                                                       Sensor ◀────────┘
      ▼  propiedades (lecturasNaves, lecturaSector, alarmaEstado…)
    Vistas QML
```

Cada aplicación crea un `Simulador` en su `main.cpp`, se lo pasa a su controlador y abre
la ventana de control (`qrc:/simulador/SimuladorVentana.qml`).

### Archivos creados y modificados

**Creados** (todo en `simulador/`): `sensor.h/.cpp`, `modelo.h/.cpp`, `simulador.h/.cpp`,
`SimuladorVentana.qml`, `simulador.qrc`, `simulador.pri`, `tests/tst_simulador.pro`, `tests/tst_simulador.cpp`.

**Modificados:**

| Archivo | Cambio |
|---|---|
| `invernadero/ProyectoIHM.pro`, `oficina/ProyectoIHMOffice.pro` | `include(../simulador/simulador.pri)` |
| `invernadero/main.cpp`, `oficina/main.cpp` | Crean el `Simulador`, se lo pasan al controlador y abren la ventana de control |
| `invernadero/appcontroller.h/.cpp` | Lecturas en vivo (`exteriorTexto`, `lecturasNaves`, `lecturaSector`), envío de actuadores al simulador, avisos ámbar por sensores con fallo y alarmas críticas reales (helada, bomba, agua) con cola |
| `invernadero/GeneralView.qml`, `GreenhouseView.qml`, `SectorView.qml` | Muestran las lecturas del simulador y «Sin datos» / «Anómala» en lugar de un número |
| `invernadero/main.qml`, `CriticalAlarmOverlay.qml` | Título, estado y causa de la alarma salen del controlador; los botones de ventanas y calefacción solo aparecen en la helada |
| `oficina/officecontroller.h/.cpp` | Dashboard en vivo: temperaturas, humedades, actuadores, exterior, hora de actualización e incidencias activas |
| `oficina/DashboardView.qml` | Exterior y hora en vivo, tarjeta en rojo si hay fallo crítico, mensaje «Sin incidencias activas» |
| `README.md` | Este apartado |

Se han quitado de los controladores los datos fijos que ahora da el simulador: la temperatura de cada nave, la humedad actual de cada sector, el aviso fijo de INV 2 y la lista estática de incidencias de la oficina.

### 3. Sensores, variables y unidades

Solo los que pide el enunciado. Los identificadores siguen el formato que ya usaba el panel
(`S-H2B` = humedad del suelo, invernadero 2, sector B).

| Id | Magnitud | Unidad | Rango por defecto | Ruido σ | Periodo |
|---|---|---|---|---|---|
| `S-TE` | Temperatura exterior | °C | −15 … 50 | 0,1 | 2 s |
| `S-HRE` | Humedad relativa exterior | % HR | 0 … 100 | 0,5 | 2 s |
| `S-RAD` | Radiación solar | W/m² | 0 … 1200 | 5 | 2 s |
| `S-T1..3` | Temperatura interior de cada nave | °C | −10 … 50 | 0,1 | 1 s |
| `S-HR1..3` | Humedad relativa interior | % HR | 0 … 100 | 0,5 | 1 s |
| `S-H1A … S-H3C` | Humedad del suelo de cada sector | % | 0 … 100 | 0,3 | 1 s |

Actuadores y equipos (los manda la aplicación; el simulador guarda su estado):
ventanas (% de apertura), calefacción (ON/OFF con termostato a la consigna), mallas
(% de sombreo), válvula de cada sector, bomba de cada nave y suministro de agua.

### 4. Modelos de generación

**Escala de tiempo acelerada.** Las constantes térmicas son de unos 60 s en lugar de
unos 30 min, para que una helada o un riego se vean en una demo de pocos minutos. Los valores
iniciales coinciden con los que ya mostraba el prototipo (consignas, ventanas,
calefacción y humedades de suelo).

- **Temperatura exterior**: curva diaria según la hora, `12 + 6·sen(2π(h−9)/24)`, con el mínimo
  (6 °C) hacia las 3:00 y el máximo (18 °C) hacia las 15:00.
- **Radiación**: `850·sen(π(h−7)/12)` entre las 7:00 y las 19:00; 0 de noche.
- **Humedad exterior**: baja cuando sube la temperatura (`80 − 2·(T − 10)`, entre 30 y 98 %).
- **Temperatura interior** (por nave): tiende a
  `T_ext + (2 + 10·calentando + 0,008·rad·(1 − 0,7·mallas)) · (1 − 0,6·ventanas)` con τ = 60 s.
  El calefactor tiene termostato con histéresis de ±0,5 °C sobre la consigna.
- **Humedad interior**: tiende a `HR_ext + 10 − 1,5·(T_int − T_ext) − 15·ventanas` con τ = 90 s.
- **Humedad del suelo**: sube un 0,1 %/s mientras se riega (válvula abierta, bomba sana y
  agua disponible) y baja despacio por evaporación, más rápido con sol y calor.

**De la magnitud a la lectura** (`Sensor::medir`):

1. Sensor desactivado → estado `DESACTIVADO`, sin valor.
2. Sensor desconectado → estado `SIN_DATOS`, sin valor (se conserva la última lectura válida y su hora).
3. Fallo de lectura anómala → valor imposible por encima del rango (como una sonda rota).
4. Modo manual → el valor fijado a mano, **sin recortar** (sirve para probar valores fuera de rango).
5. Modo automático → valor real + ruido gaussiano, recortado al rango (un sensor real satura).
6. Cualquier lectura fuera del rango configurado → estado `ANOMALO`.

Cada sensor publica según su propio periodo (100 ms … 60 s).

### 5. Fallos y estados, y cómo los ve el usuario

| Situación | Cómo se provoca | Panel (caseta) | Oficina |
|---|---|---|---|
| Sensor sin datos | «Conectado» → «Desconectado» o «Desactivado» | «Sin datos» en lugar del valor, banda ámbar *AVISO INV n: SENSOR DE … SIN DATOS*, chip AVISO; el diagnóstico da la última lectura válida | «Sin datos» en la tarjeta y una incidencia ▲ AVISO |
| Lectura anómala | «Lectura anómala» o valor manual fuera de rango | «Anómala» + banda ámbar con el valor recibido | «Anómala» + incidencia ▲ AVISO |
| Helada | «Provocar helada» (el exterior baja a −4 °C en 45 s) | Alarma crítica *RIESGO DE HELADA* cuando T int < 3 °C (requisito); temperatura en vivo; «Cerrar ventanas» y «Encender calefacción» actúan de verdad | Incidencia ■ CRÍTICA y tarjeta en rojo |
| Bomba averiada | Botón «Bomba INV n» | Alarma crítica *BOMBA AVERIADA*; ese riego deja de subir la humedad | ■ CRÍTICA |
| Corte de agua | «Corte de agua» | Alarma crítica *CORTE DE AGUA*; ningún riego funciona | ■ CRÍTICA |

El estado se indica siempre con icono y texto, no solo con color (●, ▲, ■).
Las alarmas que coinciden se ponen en cola y se muestran una detrás de otra. La de helada
tiene una histéresis de 0,5 °C para no repetirse mientras la temperatura oscila sobre el umbral.

### 6. Interfaz pública (`simulador.h`)

**Propiedades:** `enMarcha`, `corteAgua`, `hora`, `sensores` (lista de mapas con lectura
y configuración), `naves` (actuadores, bomba y riego por nave), `numNaves`, `numSectores`.

**Señales:** `lecturasActualizadas()`, `estadoSensorCambiado(id, estado)`,
`estadoNavesChanged()`, `enMarchaChanged()`.

**Invocables:**

- Lectura: `lectura(id)` (NaN si no hay dato), `disponible(id)`, `estadoSensor(id)`, `sensor(id)`.
- Sensor: `setActivo`, `setDesconectado`, `setAnomalia`, `setModoManual`, `setValorManual`,
  `setRango` (devuelve `false` si mín ≥ máx), `setPeriodo` (se recorta a 100…60000 ms),
  `setRuido`, `cambioBrusco(id, Δ)`, `cambioProgresivo(id, objetivo, segundos)`, `cancelarCambio`.
- Actuadores: `setVentanas`, `setCalefaccion`, `setMallas`, `setConsigna`, `setValvula`.
- Fallos y escenarios: `setBombaAveriada`, `setCorteAgua`, `provocarHelada`, `restablecerClima`.
- Pruebas: `avanzar(segundos)` hace avanzar la simulación sin temporizador.

Las entradas no válidas (nave o sector inexistente, NaN, porcentajes fuera de 0…100) se
ignoran o se recortan; nunca rompen el simulador.

### 7. Ventana de control

Se abre junto a cada aplicación (título *Simulador de sensores · Panel de la caseta* u
*· Oficina*).

- **Cabecera:** hora simulada y botón *Pausar / Reanudar*.
- **Escenarios y fallos:** *Provocar helada*, *Restablecer clima*, *Corte de agua* y *Bomba INV n*.
- **Lista de sensores:** agrupada por exterior y por nave. Cada grupo muestra el estado de
  sus actuadores, para comprobar que las órdenes del panel llegan. Cada fila muestra el estado
  (icono + texto), el id, el nombre y la lectura. *MAN* indica modo manual y *RAMPA* un cambio
  progresivo en curso.
- **Detalle del sensor elegido:**
  - activar o desactivar, conectar o desconectar, provocar una lectura anómala;
  - modo automático o manual con un valor fijado;
  - rango, periodo y ruido;
  - cambio brusco (Δ) y cambio progresivo (objetivo y duración).

  Los valores no válidos muestran un mensaje y no se aplican.

### 8. Compilar, ejecutar y configurar

Requisitos: Qt 6 (probado con 6.12.0 y MinGW 64 bits) con el módulo Qt Quick. Qt Test solo
hace falta para las pruebas. No hay otras dependencias.

- **Qt Creator:** abrir `invernadero/ProyectoIHM.pro` u `oficina/ProyectoIHMOffice.pro`,
  compilar y ejecutar. El `.pri` del simulador se incluye solo.
- **Línea de comandos (Windows/MinGW):**
  ```
  mkdir build && cd build
  qmake ..\invernadero\ProyectoIHM.pro
  mingw32-make
  release\ProyectoIHM.exe      (con C:\Qt\6.x\mingw_64\bin en el PATH)
  ```
- **Pruebas:**
  ```
  qmake ..\simulador\tests\tst_simulador.pro
  mingw32-make
  release\tst_simulador.exe
  ```

**Configuración:**
- En ejecución: con la ventana de control.
- Valores por defecto: rangos, ruido y periodo de cada sensor en el constructor de `Simulador`
  (`simulador.cpp`).
- Constantes físicas (τ, velocidad de riego): al principio de `modelo.cpp`.
- Estado inicial de actuadores y suelo: constructor de `ModeloInvernadero`.

### 9. Pruebas

`tests/tst_simulador.cpp` (13 casos, todos en verde) cubre:
- lecturas iniciales y saturación en el rango;
- lectura sin ruido igual al valor real;
- modo manual y lectura fuera de rango (`ANOMALO` + señal);
- desconexión con conservación de la última lectura válida, desactivación y anomalía;
- frecuencia de muestreo y sus límites;
- cambio brusco y cambio progresivo;
- helada y recuperación al cerrar ventanas y encender la calefacción;
- riego, bomba averiada y corte de agua;
- entradas no válidas.

### 10. Limitaciones conocidas

- **Dos procesos, dos simuladores.** El panel y la oficina son programas distintos y cada uno
  tiene su propio `Simulador`. Un fallo provocado en la ventana del panel no aparece en la
  oficina. La comunicación entre las dos aplicaciones no forma parte de este módulo.
- **Modo AUTO/MANUAL.** El simulador no reproduce el automatismo del controlador. La calefacción
  «ON» calienta hasta la consigna con su termostato; las ventanas y las mallas solo cambian
  cuando las ordena la aplicación.
- **Oficina.** Solo el Dashboard (estado actual e incidencias) usa el simulador. El Histórico,
  el Comparador y el registro de Alarmas siguen con sus datos históricos de ejemplo.
- **Registro de alarmas.** Guardar las alarmas en fichero o SQLite (requisito del enunciado) no
  estaba implementado en el proyecto y no forma parte de este módulo.

### 11. Uso de IA

El simulador (código, pruebas y documentación) se desarrolló con la ayuda de Claude
(Anthropic). Así debe declararse en la entrega, como pide el enunciado.
