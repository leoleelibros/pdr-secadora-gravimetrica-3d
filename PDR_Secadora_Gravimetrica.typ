// ============================================================================
// REPORTE TÉCNICO DE REVISIÓN PRELIMINAR DE DISEÑO (PDR)
// Secadora Gravimétrica de Filamento para Impresoras 3D
// Universidad Autónoma de Yucatán — Facultad de Ingeniería
// ============================================================================

#let ink = rgb("#111827")
#let navy = rgb("#1B365D")
#let muted = rgb("#475569")
#let rule-gray = rgb("#94A3B8")
#let row-gray = rgb("#CBD5E1")
#let head-bg = rgb("#F1F5F9")
#let note-bg = rgb("#F8FAFC")

#set document(
  title: "Revisión Preliminar de Diseño (PDR): Secadora Gravimétrica de Filamento para Impresoras 3D",
  author: (
    "Caamal Ortega Manuel Iván",
    "Peraza Salazar Leonardo Julián",
    "Roldán Moreno Pablo",
    "Ruelas Solís Ángel Adrián",
  ),
)

#set page(
  paper: "us-letter",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        [Universidad Autónoma de Yucatán — Ingeniería Mecatrónica],
        [#emph[Revisión Preliminar de Diseño (PDR)]],
      )
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rule-gray)
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rule-gray)
      #v(2pt)
      #set text(size: 8.5pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        [Secadora Gravimétrica de Filamento para Impresoras 3D],
        [Página #counter(page).display("1 de 1", both: true)],
      )
    ]
  },
)

#set text(
  font: ("Libertinus Serif", "Georgia", "Times New Roman"),
  size: 10.5pt,
  fill: ink,
  lang: "es",
)

#set par(
  justify: true,
  leading: 0.80em,
  spacing: 1.25em,
)

#set heading(numbering: "1.1")
#show heading.where(level: 1): set text(size: 13.5pt, weight: "bold", fill: navy)
#show heading.where(level: 1): set block(above: 0pt, below: 0.30em)
#show heading.where(level: 1): it => block(
  breakable: false,
  sticky: true,
  above: 1.35em,
  below: 0.70em,
  width: 100%,
)[
  #it
  #line(length: 100%, stroke: 0.9pt + navy)
]
#show heading.where(level: 2): set text(size: 11.5pt, weight: "bold", fill: navy)
#show heading.where(level: 2): set block(above: 1.10em, below: 0.45em, sticky: true)
#show heading.where(level: 3): set text(size: 10.5pt, weight: "bold", fill: muted)
#show heading.where(level: 3): set block(above: 0.80em, below: 0.30em, sticky: true)

#show figure.where(kind: table): set block(breakable: true)
#show figure.caption: it => {
  set text(size: 9pt, fill: muted)
  set par(leading: 0.72em)
  it
}

#show table: set text(size: 9pt)
#set table(
  inset: (x: 6pt, y: 5.5pt),
  fill: (_, y) => if y == 0 { head-bg } else { white },
  stroke: (x, y) => (
    top: if y == 0 { 1.2pt + navy } else { none },
    bottom: if y == 0 { 0.7pt + navy } else { 0.35pt + row-gray },
    left: none,
    right: none,
  ),
)
#show table.cell.where(y: 0): set text(weight: "bold", fill: navy)

#let nota-tecnica(titulo, cuerpo) = {
  block(
    width: 100%,
    fill: note-bg,
    stroke: (left: 2.2pt + navy, rest: 0.4pt + rgb("#E2E8F0")),
    inset: 10pt,
    breakable: false,
  )[
    #text(weight: "bold", fill: navy, size: 9.8pt)[#titulo]
    #v(0.25em)
    #cuerpo
  ]
}

#let ecuacion-bloque(eq) = {
  block(
    width: 100%,
    fill: note-bg,
    stroke: 0.4pt + rgb("#E2E8F0"),
    inset: 9pt,
    breakable: false,
  )[
    #align(center)[#eq]
  ]
}

// ============================================================================
// PORTADA FORMAL
// ============================================================================
#page(margin: (top: 2.8cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm))[
  #align(center)[
    #text(size: 12pt, weight: "bold", fill: navy)[UNIVERSIDAD AUTÓNOMA DE YUCATÁN] \
    #text(size: 10.5pt, fill: muted, weight: "bold")[FACULTAD DE INGENIERÍA — INGENIERÍA MECATRÓNICA]
    #v(0.5cm)
    #line(length: 72%, stroke: 1.2pt + navy)
    #v(1.6cm)

    #text(size: 10.5pt, weight: "bold", fill: muted, tracking: 1pt)[REPORTE TÉCNICO DE REVISIÓN PRELIMINAR DE DISEÑO (PDR)]
    #v(0.5cm)
    #text(size: 19.5pt, weight: "bold", fill: navy)[
      Secadora Gravimétrica de Filamento para Impresoras 3D con Control en Lazo Cerrado
    ]
    #v(0.45cm)
    #text(size: 11pt, style: "italic", fill: muted)[
      Definición del sistema, especificaciones de ingeniería, selección de componentes, arquitectura mecatrónica, memorias de cálculo y análisis de viabilidad
    ]
    #v(1.4cm)
    #line(length: 72%, stroke: 0.7pt + rule-gray)
    #v(1.1cm)

    #text(size: 10.5pt, weight: "bold", fill: navy)[Integrantes del Proyecto]
    #v(0.4cm)
    Caamal Ortega Manuel Iván \
    Peraza Salazar Leonardo Julián \
    Roldán Moreno Pablo \
    Ruelas Solís Ángel Adrián

    #v(1.6cm)
    #table(
      columns: (auto, 1fr),
      align: (left, left),
      table.header(
        [Dato del Documento], [Descripción],
      ),
      [Asignatura], [Proyectos de Ingeniería Mecatrónica I],
      [Etapa de Diseño], [Revisión Preliminar de Diseño (PDR) — Concepto Técnico Congelado],
      [Alcance], [Diseño conceptual, modelado analítico y selección de arquitectura (sin fabricación)],
      [Sede y Fecha], [Mérida, Yucatán, México — noviembre de 2026],
      table.hline(stroke: 1.2pt + navy),
    )
  ]
]

// ============================================================================
// RESUMEN EJECUTIVO E ÍNDICES
// ============================================================================
#heading(numbering: none)[Resumen Ejecutivo]

Este reporte documenta el diseño conceptual congelado de una secadora de filamento para manufactura aditiva basada en control en lazo cerrado gravimétrico. A diferencia de los equipos comerciales de escritorio —los cuales dependen de temporizadores en lazo abierto o de sensores de humedad relativa ambiental sujetos a errores psicrométricos—, el sistema propuesto supervisa continuamente la masa del carrete y finaliza el ciclo de forma autónoma cuando la tasa de pérdida de agua converge a $|(dif m)/(dif t)| <= 0.05 "g/h"$.

La arquitectura mecatrónica resuelve tres problemas físicos centrales del pesaje de precisión en entornos calefactados:

+ *Desacoplamiento térmico en dos niveles:* la cámara de secado (45 °C – 80 °C) se separa de la base de instrumentación ($T_"fría" < 35.0 degree "C"$) mediante un vástago aislante de politetrafluoroetileno (PTFE, $k = 0.25 "W/(m" dot "K)"$), limitando la conducción térmica hacia la celda de carga a 23.6 mW (un factor de reducción de $820 times$ frente a aluminio comercial).
+ *Muestreo estático sincronizado y filtrado digital:* cada 60 s el controlador suspende el ventilador durante 3.0 s para disipar el empuje aerodinámico y adquiere 16 muestras mediante un convertidor Sigma-Delta de 24 bits (TI ADS1232, $18 "nV"_"RMS"$ y $115 "nV"_"pp"$ en excitación ratiométrica a 3.3 V), logrando una resolución efectiva de $0.0174 "g"_"pp"$ ($< 0.05 "g"$).
+ *Seguridad eléctrica y térmica redundante:* se emplea un calefactor cerámico PTC autorregulado de 120 W a 120 V AC, conmutado por cruce por cero mediante un relé de estado sólido (SSR de 25 A en modulación Slow-PWM) y respaldado por un termostato bimetálico físico normalmente cerrado a 95 °C (KSD301), manteniendo la envolvente exterior en 39.8 °C a 25 °C ambiente (43.4 °C a 30 °C en Mérida, por debajo del límite de 60.0 °C de la NOM-001-SCFI-2018).

#v(0.6em)
#outline(title: "Contenido General", indent: 1.2em)
#v(0.5em)
#outline(title: "Índice de Figuras", target: figure.where(kind: image))
#v(0.5em)
#outline(title: "Índice de Tablas", target: figure.where(kind: table))

// ============================================================================
// SECCIÓN 1: PLANTEAMIENTO DEL PROBLEMA, OBJETIVOS Y ALCANCE
// ============================================================================
#pagebreak()

= Planteamiento del Problema, Objetivos y Alcance <sec-problema>

== Contexto Operativo y Problemática

En la impresión 3D por fabricación con filamento fundido (FFF/FDM), los polímeros técnicos higroscópicos como la poliamida (PA/Nylon), el poliuretano termoplástico (TPU), el tereftalato de polietileno glicol (PETG) y el policarbonato (PC) absorben humedad ambiental por difusión. En climas cálidos y húmedos como el de Mérida, Yucatán —donde la humedad relativa promedio supera el 75% entre 28 °C y 35 °C—, un carrete expuesto sin resguardo hermético puede saturarse en menos de 24 h.

Al extruir filamento húmedo entre 220 °C y 280 °C, el agua retenida en la matriz polimérica se vaporiza dentro de la boquilla y provoca dos mecanismos de deterioro:

+ *Porosidad y defectos geométricos:* la expansión súbita del vapor genera microburbujas, mala cohesión entre capas, hilos residuales (_stringing_) y pérdidas de hasta 40% en la resistencia a la tracción.
+ *Hidrólisis térmica del polímero:* en resinas de condensación (PA, PETG y PC), el vapor de agua escinde las cadenas moleculares durante la fusión, degradando irreversiblemente las propiedades mecánicas de la pieza.

Actualmente existen dos segmentos en el mercado que no resuelven adecuadamente esta necesidad en talleres y pequeñas empresas:

- *Secadoras comerciales de escritorio (\$1,200 – \$7,500 MXN):* operan mediante temporizadores fijos o muestran únicamente la humedad relativa (HR%) del aire interior. Como se demuestra en la @sec-psicrometria, al calentar aire húmedo su HR% desciende por debajo de 10% en pocos minutos sin haber removido la humedad interna del polímero, ofreciendo una indicación engañosa de secado.
- *Equipos analíticos de laboratorio (\$60,000 – \$120,000+ MXN en termobalanzas halógenas o titulación Karl Fischer; modelos infrarrojos básicos desde aprox. \$30,000 MXN):* cuantifican la humedad real con exactitud metrológica, pero destruyen la muestra y resultan económicamente inviables para talleres de manufactura aditiva.

== Objetivos del Proyecto

=== Objetivo General
Diseñar, modelar y validar analíticamente una secadora mecatrónica de filamento con control en lazo cerrado gravimétrico para carretes estándar de 1 kg, con regulación térmica de 45 °C a 80 °C (estabilidad de $plus.minus 1.0 degree "C"$) y paro autónomo cuando la tasa de desorción alcance $|(dif m)/(dif t)| <= 0.05 "g/h"$.

=== Objetivos Específicos
+ *Aislamiento termo-mecánico:* diseñar una envolvente de dos compartimentos térmicos que mantenga la celda de carga por debajo de 35.0 °C y la superficie externa por debajo de 60.0 °C, restringiendo la fuga conductiva a través del eje de soporte a menos de 50 mW.
+ *Instrumentación de pesaje:* especificar una cadena de adquisición de 24 bits con resolución efectiva inferior a 0.05 g sobre una carga bruta de hasta 1.45 kg, con rechazo superior a 100 dB a la red de 60 Hz y compensación de deriva térmica.
+ *Control y procesamiento digital:* estructurar la máquina de estados finitos (FSM), el control PID térmico mediante modulación lenta (Slow-PWM) y el filtrado digital de masa en un microcontrolador de doble núcleo.
+ *Viabilidad económica y normativa:* integrar una lista de materiales (BOM) detallada para prototipo y escalamiento a lote piloto de 100 unidades, junto con el análisis financiero, de propiedad intelectual y de cumplimiento de Normas Oficiales Mexicanas (NOM).

== Alcance y Delimitación

La @tab-alcance establece los límites técnicos que rigen esta Revisión Preliminar de Diseño, asegurando un concepto completamente definido antes de iniciar la etapa de manufactura.

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left, left),
    table.header(
      [Incluido en esta Revisión (PDR)],
      [Excluido en esta Etapa],
    ),
    [
      - Diseño conceptual CAD 3D y planos ortogonales con cotas principales en milímetros.
      - Selección y congelación de componentes de potencia, sensores, control e interfaz.
      - Memorias de cálculo psicrométrico, térmico, estructural y de ruido analógico.
      - Arquitectura de firmware (FSM, PID Slow-PWM y pipeline de procesamiento gravimétrico).
      - Análisis de confiabilidad, AMEF, riesgos, costos, mercado, propiedad intelectual y normatividad.
    ],
    [
      - Fabricación física del prototipo, maquinado del vástago de PTFE y manufactura de PCB.
      - Ensayos experimentales de laboratorio con carretes húmedos y sintonización empírica final.
      - Compatibilidad con carretes industriales de 2.5 kg a 5 kg (diseño acotado a carretes de 1 kg, $diameter <= 200 "mm"$).
      - Extrusión simultánea durante el secado (_print-while-drying_), ya que la tracción del extrusor perturba la medición de masa.
    ],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Delimitación del alcance técnico correspondiente a la etapa PDR.],
) <tab-alcance>

#nota-tecnica(
  "Restricción operativa sobre el secado simultáneo durante la impresión",
  [
    La determinación gravimétrica exige que ninguna fuerza externa distinta a la gravedad actúe sobre el carrete. Si se alimentara el filamento directamente hacia una impresora durante el ciclo, la tensión variable del extrusor y el consumo de material (10 – 50 g/h) enmascararían la evaporación real de humedad (0.05 – 2.0 g/h). Por esta razón, el equipo opera como estación dedicada de acondicionamiento previo y almacenamiento seco (_dry-box_).
  ]
)

// ============================================================================
// SECCIÓN 2: ESPECIFICACIONES DE DISEÑO (PDS)
// ============================================================================
#pagebreak()

= Especificaciones de Diseño del Producto (PDS) <sec-pds>

Los requerimientos funcionales y operativos se traducen en parámetros de ingeniería expresados en unidades del Sistema Internacional (SI), con límites cuantitativos y criterios claros de verificación (@tab-pds).

#figure(
  table(
    columns: (1.15fr, 1.75fr, 1.25fr, 1.25fr),
    align: (left, left, left, left),
    table.header(
      [Parámetro], [Especificación Técnica], [Tolerancia / Límite], [Verificación],
    ),
    [Capacidad de carga], [Carrete estándar de 1 kg ($diameter <= 200 "mm"$, altura $<= 75 "mm"$). Carga bruta máxima de 1.45 kg (carrete y cuna).], [Celda de 2.0 kg (margen 27.5%)], [Cálculo estático y CAD],
    [Rango térmico], [Perfiles: 45 °C (PLA), 55 °C (TPU), 65 °C (PETG), 70 °C (ASA/ABS), 80 °C (PA/PC).], [$plus.minus 1.0 degree "C"$ en régimen estable], [PID + SHT31-D ($plus.minus 0.2 degree "C"$)],
    [Zona fría inferior], [Temperatura máxima de operación para celda de carga y electrónica de control.], [$T_"fría" < 35.0 degree "C"$ ($T_"amb" = 25 degree "C"$)], [Cálculo conductivo + DS18B20],
    [Resolución de masa], [Resolución efectiva tras promediado estático de $N = 16$ muestras a 10 SPS.], [$<= 0.05 "g"$ (diseño: $0.0174 "g"_"pp"$)], [Presupuesto de ruido ADS1232],
    [Criterio de paro], [Pendiente OLS en ventana móvil de 30 min tras 20 min de estabilización térmica.], [$|(dif m)/(dif t)| <= 0.05 "g/h"$], [Modelo de desorción],
    [Alimentación y potencia], [Red de 120 V AC, 60 Hz. Calefactor PTC de 120 W y etapa de control de 15 W.], [135 W pico; 60.7 W sostenido], [Balance térmico y fusible 3 A],
    [Temperatura superficial], [Temperatura máxima en caras exteriores accesibles operando a 80 °C.], [$T_"sup" < 60.0 degree "C"$ (39.8 °C a 25 °C; 43.4 °C a 30 °C)], [Modelo 1D de pared aislada],
    [Protección física], [Termostato bimetálico normalmente cerrado en serie directa con el calefactor.], [Apertura a $95.0 degree "C" plus.minus 3 degree "C"$], [Hoja de datos KSD301],
    [Dimensiones y masa], [Huella exterior: 268 × 268 × 228 mm (cámara interna de 240 × 240 × 130 mm).], [Masa en vacío aprox. 3.2 kg], [Ensamble CAD],
    [Costo y normativa], [BOM directo $<=$ \$3,500 MXN (\$3,120.00 directo; \$3,588.00 con 15% contingencia); COGS lote 100 uds $<=$ \$1,800 MXN.], [NOM-001, 003, 024, 208, RoHS], [BOM y matriz normativa],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Especificaciones de Diseño del Producto (PDS) congeladas para la etapa PDR.],
) <tab-pds>

// ============================================================================
// SECCIÓN 3: GENERACIÓN Y SELECCIÓN DE CONCEPTOS
// ============================================================================
#pagebreak()

= Generación y Selección de Conceptos <sec-conceptos>

== Evaluación de Arquitecturas Estructurales

Se evaluaron tres configuraciones mecánicas para transmitir la carga del carrete hacia el transductor de fuerza sin comprometer la estabilidad metrológica ni la integridad térmica de la galga extensiométrica:

- *Concepto A (Suspensión superior):* la celda de carga se monta en la tapa superior sosteniendo el carrete en tensión. Sin embargo, el aire caliente asciende por convección natural hacia la tapa, sometiendo el puente extensiométrico a temperaturas de 65 °C – 80 °C e induciendo deriva térmica continua.
- *Concepto B (Eje rotatorio motorizado interno):* el carrete gira sobre rodillos dentro de la cámara calefactada para homogeneizar el secado. La vibración del motorreductor y el desbalanceo radial del carrete degradan la resolución de 0.05 g, además de exponer la celda al calor interior.
- *Concepto C (Cuna estática sobre vástago aislante hacia zona fría — Seleccionado):* el carrete reposa horizontalmente sobre una cuna de ASA soportada por un vástago vertical de PTFE que atraviesa sin contacto el piso aislado hacia la zona fría inferior, donde la celda de 2 kg trabaja en voladizo por debajo de 35 °C.

La @tab-pugh-arquitectura resume la evaluación ponderada de las tres alternativas, confirmando la superioridad del Concepto C con una calificación de 4.70 / 5.0.

#figure(
  table(
    columns: (1.6fr, 0.5fr, 1.0fr, 1.0fr, 1.1fr),
    align: (left, center, center, center, center),
    table.header(
      [Criterio Técnico], [Peso], [Concepto A (Superior)], [Concepto B (Rotatorio)], [Concepto C (Zona Fría)],
    ),
    [Aislamiento térmico de la celda], [30%], [1 (0.30)], [1 (0.30)], [*5 (1.50)*],
    [Inmunidad a vibración y fricción], [25%], [3 (0.75)], [1 (0.25)], [*5 (1.25)*],
    [Uniformidad térmica en el carrete], [15%], [3 (0.45)], [5 (0.75)], [*4 (0.60)*],
    [Simplicidad de manufactura y carga], [15%], [2 (0.30)], [2 (0.30)], [*5 (0.75)*],
    [Facilidad de mantenimiento], [15%], [3 (0.45)], [2 (0.30)], [*4 (0.60)*],
    [*Puntuación Ponderada Total*], [*100%*], [*2.25 / 5.0*], [*1.90 / 5.0*], [*4.70 / 5.0*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Matriz ponderada de Pugh para la selección de la arquitectura estructural (escala 1 a 5).],
) <tab-pugh-arquitectura>

== Selección de Componentes Clave y Alternativas Descartadas

La @tab-seleccion-componentes presenta los nueve componentes congelados del sistema junto con su referencia fotográfica comercial, las opciones descartadas y el sustento cuantitativo de cada decisión.

#figure(
  table(
    columns: (0.85fr, 2.15cm, 1.0fr, 0.95fr, 2.05fr),
    align: (left, center, left, left, left),
    table.header(
      [Subsistema], [Imagen], [Selección Final], [Descartado], [Justificación Técnica],
    ),
    [ADC de pesaje], [#image("figuras/componentes/ads1232.jpg", width: 1.9cm)], [*TI ADS1232* (24 bits $Sigma Delta$, PGA 128)], [HX711; ADS1115 (16 bits); ADC ESP32], [El ADC del ESP32 (12 bits, $805.7 mu "V/LSB"$) resuelve aprox. 488 g/LSB sin amplificar (0.49 g/LSB aun con amplificador ideal $1000 times$). El ADS1115 (PGA máx. $times 16$) ofrece 4.73 g/LSB. El HX711 (aprox. $50 "nV"_"RMS"$, $0.200 "g"_"pp"$ inst., $0.050 "g"_"pp"$ en $N=16$) opera al límite antes de deriva y EMI. El ADS1232 entrega $18 "nV"_"RMS"$ ($115 "nV"_"pp"$) a 3.3 V y 10 SPS, rechazo $> 100 "dB"$ a 50/60 Hz y $0.0174 "g"_"pp"$ ($N=16$).],
    [Celda de carga], [#image("figuras/componentes/celda_carga_2kg.jpg", width: 1.9cm)], [*Viga aluminio 2 kg* (1.0 mV/V)], [Celdas de 5 kg o 10 kg], [Con carga bruta máxima de 1.45 kg, la celda de 2 kg conserva 27.5% de margen de seguridad y entrega $2.5 times$ a $5 times$ mayor sensibilidad ($1.65 mu "V/g"$) que celdas de 5 kg – 10 kg.],
    [Sensor de cámara], [#image("figuras/componentes/sht31d.jpg", width: 1.9cm)], [*Sensirion SHT31-D* ($I^2 "C"$, máx. 125 °C)], [DHT22 / AM2302; NTC sin calibrar], [El DHT22 posee un límite oficial máximo de 80 °C ($plus.minus 0.5 degree "C"$, hasta $plus.minus 5%$ HR máx., bus 1-wire), por lo que opera en su límite absoluto sin margen térmico y sufre deriva acelerada bajo calor continuo. El SHT31-D garantiza $plus.minus 0.2 degree "C"$ típ. (0–90 °C) y $plus.minus 2%$ HR típ. hasta 125 °C (PCB y cableado siliconado especificados sobre 80 °C); su canal HR% solo diagnostica la purga y el almacenamiento seco.],
    [Vástago térmico], [#image("figuras/componentes/ptfe_rod.jpg", width: 1.9cm)], [*Barra PTFE* ($k = 0.25 "W/(m" dot "K)"$)], [Aluminio comercial ($k=205$); Acero 304 ($k=16.2$); PEEK], [El aluminio comercial transfiere 19.32 W hacia la celda ($820 times$ más que los 23.6 mW del PTFE) y el acero inoxidable 304 transfiere 1.53 W ($64.8 times$). El PEEK iguala la conductividad térmica pero cuesta $5 times$ a $8 times$ más sin requerirse para 14.7 N.],
    [Estructura caliente], [#image("figuras/componentes/asa_filament.jpg", width: 1.9cm)], [*Polímero ASA* ($T_g approx 100 "–" 105 degree "C"$)], [PLA ($T_g = 55 "–" 60 degree "C"$); PETG ($T_g = 70 "–" 80 degree "C"$)], [A la temperatura máxima de secado (80 °C), el PLA ($"HDT" = 50 "–" 55 degree "C"$) y el PETG ($"HDT" = 65 "–" 70 degree "C"$) sufren fluencia estructural (_creep_) bajo carga. El ASA mantiene estabilidad dimensional hasta $"HDT" approx 95 "–" 100 degree "C"$.],
    [Aislamiento térmico], [#image("figuras/componentes/aislante_aluminio.jpg", width: 1.9cm)], [*Espuma elastomérica + foil* (10 mm)], [Poliestireno expandido (EPS)], [El EPS se reblandece y contrae entre 75 °C y 85 °C. La espuma elastomérica con cubierta aluminizada soporta 105 °C continuos ($k = 0.036 "–" 0.040 "W/(m" dot "K)"$) y refleja radiación infrarroja.],
    [Calefactor], [#image("figuras/componentes/ptc_120w.png", width: 1.9cm)], [*PTC cerámico 120 W* a 120 V AC], [Alambre de Nicrom; cama PCB DC], [La resistencia del elemento PTC aumenta abruptamente al alcanzar su temperatura de Curie, proporcionando autorregulación física contra embalamiento térmico si falla el ventilador.],
    [Conmutador AC], [#image("figuras/componentes/ssr_25a.jpg", width: 1.9cm)], [*SSR 25 A Zero-Cross*], [Relé electromecánico], [La conmutación por cruce por cero permite control Slow-PWM sin desgaste mecánico de contactos y evita transitorios EMI en la instrumentación de bajo nivel.],
    [Microcontrolador], [#image("figuras/componentes/esp32_wroom.jpg", width: 1.9cm)], [*ESP32-WROOM-32* (Dual-Core)], [Arduino Nano (ATmega328P)], [El ATmega328P (8 bits, 2 KiB de RAM) es insuficiente para ejecutar simultáneamente PID, regresión OLS de 30 min en punto flotante, interfaz OLED y telemetría Wi-Fi/BLE sin bloquear el lazo de control.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Matriz de selección de componentes con fotografía comercial y justificación técnica frente a alternativas descartadas.],
) <tab-seleccion-componentes>

// ============================================================================
// SECCIÓN 4: ARQUITECTURA E INTEGRACIÓN MECATRÓNICA
// ============================================================================
#pagebreak()

= Arquitectura e Integración Mecatrónica <sec-arquitectura>

== Dominio Mecánico y Térmico

La estructura se divide en dos volúmenes térmicamente desacoplados: una cámara superior aislada (240 × 240 × 130 mm interiores) y una charola metálica inferior ventilada de 70 mm de altura que aloja la celda de carga y toda la electrónica. La @fig-cad-3d muestra la vista explosionada isométrica del ensamble completo, mientras que la @fig-cad-celda y la @fig-cad-ptc detallan las dos regiones críticas del diseño mecánico: la transmisión de carga a través del sello térmico y la bahía de convección forzada.

#figure(
  image("figuras/cad_render_3d.png", width: 56%),
  caption: [Vista explosionada isométrica del ensamble conceptual: tapa superior con orificio de purga, cámara aislada con carrete horizontal sobre cuna de ASA, bloque PTC sobre ventilador axial detrás del deflector metálico, vástago de PTFE de 12 mm y charola inferior en aluminio con instrumentación y etapa de potencia.],
) <fig-cad-3d>

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #figure(
      image("figuras/cad_closeup_celda_ptfe.png", width: 100%),
      caption: [Detalle 3D del desacoplamiento térmico: núcleo de la cuna en ASA, vástago de PTFE, collarín laberinto sin contacto, celda de 2 kg en voladizo con sensor DS18B20 y módulo TI ADS1232.],
    ) <fig-cad-celda>
  ],
  [
    #figure(
      image("figuras/cad_closeup_ptc_flujo.png", width: 100%),
      caption: [Detalle 3D de la bahía de calentamiento: bloque PTC de 120 W sobre ventilador axial de 12 V, termostato KSD301 (95 °C) con cableado siliconado, deflector metálico y sensor SHT31-D.],
    ) <fig-cad-ptc>
  ],
)

Para formalizar las dimensiones de manufactura y el montaje mecánico, la @fig-plano-cad presenta el plano ortogonal en Corte A-A y Vista Superior Interna con cotas en milímetros; la @tab-leyenda-cad lista cada uno de los dieciséis elementos numerados. Adicionalmente, la @fig-detalle-vastago muestra el corte de detalle B-B a escala 2:1 de la interfaz vástago–celda, especificando la holgura radial de 1.5 mm, el collarín laberinto anticonvección y el empotramiento de la viga en voladizo sobre un espaciador rígido de aluminio.

#figure(
  image("figuras/plano_corte_cad.svg", width: 100%),
  caption: [Plano ortogonal de arquitectura termo-mecánica (Corte A-A y Vista Superior Interna) con cotas en milímetros y separación explícita entre cámara caliente y zona fría.],
) <fig-plano-cad>

#figure(
  table(
    columns: (0.25fr, 1.75fr, 0.25fr, 1.75fr),
    align: (center, left, center, left),
    table.header(
      [Núm.], [Elemento Estructural / Componente], [Núm.], [Elemento Estructural / Componente],
    ),
    [1], [Orificio superior de purga controlada (0.5 L/s)], [9], [Deflector metálico interno de flujo convectivo],
    [2], [Pared compuesta: ASA (4 mm) + espuma aluminizada (10 mm)], [10], [Celda de carga de aluminio (2 kg, puente completo en voladizo)],
    [3], [Carrete estándar de filamento (1 kg, $diameter 200 "mm"$ máx.)], [11], [Sensor térmico DS18B20 adherido a la viga de aluminio],
    [4], [Cuna estática de soporte impresa en polímero ASA], [12], [Tarjeta de control: ESP32-WROOM-32 + TI ADS1232],
    [5], [Vástago aislante de PTFE ($diameter 12 times 60 "mm"$, holgura 1.5 mm)], [13], [Fuente SMPS 12 V 2 A + SSR 25 A Zero-Cross],
    [6], [Sensor digital de cámara Sensirion SHT31-D ($I^2 "C"$)], [14], [Pantalla frontal OLED de 33 mm (1.3 in) SH1106],
    [7], [Bloque calefactor PTC 120 W + termostato KSD301 (95 °C)], [15], [Encoder rotatorio con pulsador de selección],
    [8], [Ventilador axial 12 V PWM (Dual Ball Bearing)], [16], [Acometida IEC C14 con fusible lento 3 A y tierra física],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Identificación de los dieciséis elementos indicados en el plano ortogonal de la @fig-plano-cad.],
) <tab-leyenda-cad>

#figure(
  image("figuras/plano_detalle_vastago_celda.svg", width: 96%),
  caption: [Detalle constructivo B-B (escala 2:1) de la interfaz termo-mecánica: paso libre del vástago de PTFE con holgura radial de 1.5 mm, sello laberinto sin contacto, fijación en voladizo de la celda de 2 kg sobre espaciador de aluminio y proximidad del convertidor TI ADS1232.],
) <fig-detalle-vastago>

== Dominio de Potencia, Instrumentación y Control

La @fig-arq-mecatronica integra la etapa de potencia AC/DC, el aislamiento de rieles analógicos, los buses digitales de sensores y la asignación de tareas entre los dos núcleos del microcontrolador ESP32-WROOM-32.

#figure(
  image("figuras/arquitectura_mecatronica.svg", width: 100%),
  caption: [Diagrama de bloques de la arquitectura mecatrónica integrada: etapa de potencia AC/DC, instrumentación de 24 bits, partición Dual-Core, actuadores y cadena de seguridad física.],
) <fig-arq-mecatronica>

Para impedir que el ruido de conmutación de la lógica digital degrade las lecturas en microvoltios del puente de Wheatstone, un convertidor Buck reduce los 12 V de la fuente SMPS a 5 V y alimenta un regulador lineal LDO dedicado (`AVDD = 3.3 V`, $"PSRR" > 60 "dB"$). Este riel limpio excita de forma ratiométrica tanto la celda de carga como la referencia del TI ADS1232, cancelando fluctuaciones de tensión de alimentación en primer orden.

Por su parte, el relé de estado sólido (SSR 25 A Zero-Cross) se comanda mediante *Control Proporcional en el Tiempo (Slow-PWM)* con ventana de $T_w = 2.0 "s"$. En la red mexicana de 60 Hz, dicha ventana abarca 120 ciclos completos (240 semiciclos), ofreciendo una resolución de potencia de 0.83% en onda completa (0.42% por semiciclo) sin generar armónicos de alta frecuencia ni desgaste mecánico.

== Dominio de Software, FSM y Pipeline de Procesamiento

La @fig-fsm-pipeline describe la máquina de estados finitos (FSM) ejecutada en el *Core 1* del ESP32 y el pipeline digital de seis etapas que calcula la derivada $(dif m)/(dif t)$. El *Core 0* atiende en paralelo la pantalla OLED, el encoder rotatorio y el servidor web local sin introducir latencias en el lazo de control.

#figure(
  image("figuras/fsm_pipeline_control.svg", width: 100%),
  caption: [Máquina de Estados Finitos (FSM) del firmware en Core 1 y pipeline digital de seis etapas para estimar $(dif m)/(dif t)$ con rechazo a turbulencia y deriva térmica.],
) <fig-fsm-pipeline>

Cada 60 s, el estado `S3: PAUSA ESTÁTICA` desactiva el ventilador durante 3.0 s para disipar el empuje convectivo sobre el carrete y adquiere 16 lecturas del TI ADS1232 a 10 SPS. Tras aplicar un filtro de mediana ($k = 5$) que descarta golpes o vibraciones esporádicas, la lectura se compensa térmicamente a partir de la temperatura medida por el DS18B20 adherido a la viga de aluminio:

#ecuacion-bloque(
  $ m_"corr"(t) = m_"bruta"(t) - alpha_0 (T_"celda"(t) - T_"ref") $
)

Posteriormente, la serie suavizada mediante un filtro de promedio móvil exponencial (EMA, $alpha = 0.20$) alimenta una regresión lineal por mínimos cuadrados ordinarios (OLS) en ventana móvil de 30 min:

#ecuacion-bloque(
  $ frac(dif m, dif t) = frac(N sum t_i m_i - (sum t_i)(sum m_i), N sum t_i^2 - (sum t_i)^2) $
)

== Resolución de Interfaces entre Subsistemas

La @tab-interfaces sintetiza la solución adoptada en cada frontera crítica entre los dominios mecánico, térmico, eléctrico y de software.

#figure(
  table(
    columns: (1.2fr, 1.3fr, 2.3fr),
    align: (left, left, left),
    table.header(
      [Interfaz], [Enlace Físico / Lógico], [Solución Implementada],
    ),
    [Mecánica – Térmica], [Cuna ASA $arrow.r$ Celda 2 kg], [Vástago de PTFE ($diameter 12 times 60 "mm"$) en paso libre con holgura radial de 1.5 mm y collarín laberinto sin contacto hacia viga en voladizo.],
    [Potencia – Instrumentación], [SMPS 12 V $arrow.r$ ADS1232], [Buck 5 V + LDO 3.3 V dedicado (`AVDD`, $"PSRR" > 60 "dB"$) con excitación ratiométrica y retorno de tierra analógica en estrella.],
    [Control – Actuadores], [Core 1 $arrow.r$ PTC / Ventilador], [Slow-PWM ($T_w = 2.0 "s"$, 120 ciclos / 240 semiciclos a 60 Hz) al SSR Zero-Cross; PWM de 25 kHz al ventilador con pausa estática de 3.0 s.],
    [Seguridad – Red AC], [IEC C14 $arrow.r$ PTC 120 W], [Fusible lento 3 A en fase, puesta a tierra en chasis inferior y corte físico KSD301 NC (95 °C) en serie independiente del microcontrolador.],
    [HMI – Usuario], [Core 0 $arrow.r$ OLED / Web], [Bus $I^2 "C"$ para OLED de 33 mm (1.3 in), encoder rotatorio por interrupción y telemetría Wi-Fi/BLE sin interferir con el lazo crítico.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Matriz de interfaces críticas resueltas entre los subsistemas mecánico, eléctrico y de control.],
) <tab-interfaces>

// ============================================================================
// SECCIÓN 5: MEMORIAS DE CÁLCULO DE PRIMER ORDEN
// ============================================================================
#pagebreak()

= Memorias de Cálculo de Primer Orden <sec-calculos>

== Prueba Psicrométrica de la Lectura Engañosa por HR% <sec-psicrometria>

Considérese aire ambiente representativo de Mérida, Yucatán ($T_"amb" = 30.0 degree "C"$, $"HR"_"amb" = 80%$). De acuerdo con las tablas de vapor saturado (formulación IAPWS-95) y la ecuación de Arden Buck, la presión de saturación a 30.0 °C es $P_"sat"(30 degree "C") = 4.246 "kPa"$, por lo que la presión parcial real de vapor de agua en el aire ingresado es:

$ P_v = 0.80 times 4.246 "kPa" = 3.397 "kPa" $

Al calentar ese mismo aire dentro de una cámara cerrada hasta 80.0 °C ($P_"sat"(80 degree "C") = 47.39 "kPa"$) antes de que el polímero haya cedido su agua interna por difusión, la humedad relativa del aire cae termodinámicamente a:

$ "HR"(80 degree "C") = frac(3.397 "kPa", 47.39 "kPa") times 100 = 7.17% $

Un higrómetro colocado en la cámara registrará menos de 10% HR en los primeros 15 min de calentamiento, induciendo al operador a concluir erróneamente que el filamento está seco. En contraste, el monitoreo gravimétrico sigue directamente la cinética exponencial de desorción $m(t) = m_"seco" + m_"agua" e^(-t / tau)$, como ilustra la @fig-curva-secado para poliamida PA6 a 80 °C ($m_"seco" = 1200 "g"$, $m_"agua" = 8.5 "g"$, $tau = 2.2 "h"$), donde el criterio $|(dif m)/(dif t)| <= 0.05 "g/h"$ detecta el término real en $t = 9.56 "h"$ tras extraer 8.39 g de agua (98.7%).

#figure(
  image("figuras/curva_secado_vs_hr.svg", width: 96%),
  caption: [Simulación de secado de PA6 a 80 °C ($m_"seco" = 1200 "g"$, $m_"agua" = 8.5 "g"$, $tau = 2.2 "h"$): la HR% del aire cae a 7.17% en 15 min, mientras que el criterio gravimétrico $|(dif m)/(dif t)| <= 0.05 "g/h"$ identifica la convergencia real a las 9.56 h (8.39 g removidos, 98.7%).],
) <fig-curva-secado>

== Balance Térmico y Seguridad Superficial

La cámara térmica (240 × 240 × 130 mm interiores) presenta un área efectiva de intercambio térmico $A_"ef" = 0.240 "m"^2$, correspondiente a la superficie interna de transferencia y equivalente a las cinco caras externas expuestas al ambiente de la envolvente superior (268 × 268 × 158 mm), dado que el piso comunica con la charola inferior. La pared compuesta integra 4 mm de ASA ($k_1 = 0.18 "W/(m" dot "K)"$) y 10 mm de espuma elastomérica aluminizada ($k_2 = 0.036 "W/(m" dot "K)"$), con coeficientes convectivos $h_"int" = 25 "W/(m"^2 dot "K)"$ y $h_"ext" = 8 "W/(m"^2 dot "K)"$:

$ R''_"tot" = frac(1, h_"int") + frac(e_1, k_1) + frac(e_2, k_2) + frac(1, h_"ext") = 0.040 + 0.022 + 0.278 + 0.125 = 0.465 "m"^2 dot "K/W" $

En la condición de operación máxima ($T_"int" = 80.0 degree "C"$, referencia de laboratorio $T_"amb" = 25.0 degree "C"$, $Delta T = 55.0 "K"$):

+ *Pérdidas por conducción y convección en paredes:*
  $ dot(Q)_"paredes" = frac(A_"ef" dot Delta T, R''_"tot") = frac(0.240 times 55.0, 0.465) = 28.39 "W" $
+ *Temperatura superficial externa (cumplimiento NOM-001-SCFI-2018):*
  $ T_"sup" = T_"amb" + frac(dot(Q)_"paredes", A_"ef" dot h_"ext") = 25.0 + frac(28.39, 0.240 times 8) = 39.79 degree "C" approx 39.8 degree "C" < 60.0 degree "C" $
  Bajo temperatura ambiente cálida de Mérida ($T_"amb" = 30.0 degree "C"$, $Delta T = 50.0 "K"$), la superficie exterior alcanza $43.4 degree "C"$, conservando un margen de 16.6 °C respecto al límite táctil prolongado de 60.0 °C.
+ *Pérdidas por purga controlada de aire húmedo:* con un caudal de renovación $dot(V) = 0.5 "L/s"$ ($rho approx 1.10 "kg/m"^3$, $dot(m)_"aire" = 5.5 times 10^(-4) "kg/s"$, $c_p = 1005 "J/(kg" dot "K)"$):
  $ dot(Q)_"purga" = dot(m)_"aire" dot c_p dot Delta T = 30.40 "W" $
+ *Calor latente de evaporación:* empleando la entalpía de vaporización del agua a 80 °C ($h_"fg"(80 degree "C") = 2309 "kJ/kg"$), evaporar 12 g de humedad en 4 h demanda:
  $ dot(Q)_"evap" = frac(0.012 "kg" times 2309 times 10^3 "J/kg", 14400 "s") = 1.92 "W" $
+ *Potencia sostenida total:* $dot(Q)_"ss" = 28.39 + 30.40 + 1.92 = 60.71 "W" approx 60.7 "W"$. El calefactor PTC de 120 W opera al 50.6% de ciclo de trabajo en régimen estable, reservando un factor de $2.0 times$ para la etapa de calentamiento inicial (con capacidad térmica global $C_"th" approx 2820 "J/K"$ y 90 W netos, el equilibrio térmico de la masa sólida del carrete toma aprox. 28.7 min, mientras que el aire de la cámara alcanza 80 °C en menos de 5 min).

== Desacoplamiento Térmico y Estabilidad Mecánica del Vástago

Para el vástago cilíndrico de PTFE ($d = 12 "mm"$, $A = 1.131 times 10^(-4) "m"^2$, $I = 1.018 times 10^(-9) "m"^4$, $L = 60 "mm"$, $k = 0.25 "W/(m" dot "K)"$) sometido a un gradiente axial de $Delta T = 50.0 "K"$:

$ dot(Q)_"PTFE" = k dot A dot frac(Delta T, L) = 0.25 times (1.131 times 10^(-4)) times frac(50.0, 0.060) = 0.0236 "W" = 23.6 "mW" $

En comparación con un vástago idéntico de aluminio comercial ($k = 205 "W/(m" dot "K)"$, 19.32 W) o acero inoxidable 304 ($k = 16.2 "W/(m" dot "K)"$, 1.53 W), el PTFE reduce la transferencia conductiva hacia la celda en un factor de $820 times$ y $64.8 times$, respectivamente (@fig-analisis-termico).

Bajo una carga axial de diseño $F = 1.5 "kg" times 9.81 "m/s"^2 = 14.72 "N"$:

- *Compresión axial a 80 °C:* el esfuerzo normal es $sigma = (14.72 "N") / (1.131 times 10^(-4) "m"^2) = 0.130 "MPa"$. De acuerdo con las curvas de compresión ASTM D695 para PTFE sin carga a 80 °C, la resistencia a la compresión es aprox. $6.9 "MPa"$ al 10% de deformación (y aprox. $5.0 "MPa"$ al 1% de límite elástico convencional), resultando en un factor de seguridad $"FS"_"comp" approx 53$ ($> 38$ bajo el criterio conservador de 5.0 MPa).
- *Pandeo elástico de Euler:* empleando el módulo elástico degradado a 80 °C ($E_"80 °C" approx 250 "MPa"$) y el factor de longitud efectiva para columna empotrada-libre ($K = 2.0$):
  $ P_"cr" = frac(pi^2 E I, (K L)^2) = frac(pi^2 (250 times 10^6) (1.018 times 10^(-9)), 0.12^2) = 174.4 "N" arrow.r.double "FS"_"pandeo" = frac(174.4, 14.72) = 11.9 $
  Incluso evaluado a 100 °C ($E = 200 "MPa"$), la carga crítica se mantiene en $139.5 "N"$ ($"FS" = 9.5$), descartando cualquier riesgo de inestabilidad estructural.

#figure(
  image("figuras/analisis_termico_vastago.svg", width: 100%),
  caption: [Comparativa en escala logarítmica de la fuga conductiva por material del vástago (izquierda) y perfil de temperatura 1D a través de la pared aislada mostrando la superficie exterior en 39.8 °C frente al límite de 60.0 °C (derecha).],
) <fig-analisis-termico>

== Presupuesto de Ruido Analógico y Flotabilidad del Aire

Con excitación ratiométrica $V_"exc" = 3.3 "V"$ sobre una celda de 2000 g ($S = 1.0 "mV/V"$), la tensión a escala completa y la sensibilidad por gramo son:

$ V_"FS" = 3.3 "mV" arrow.r.double "Sensibilidad" = frac(3.3 "mV", 2000 "g") = 1.65 mu "V/g" = 1650 "nV/g" $

Según la hoja de datos del convertidor TI ADS1232 (SBAS350G, Tabla 3, referencia ratiométrica a 3 V, 10 SPS y ganancia PGA = 128), el ruido referido a la entrada es de $18 "nV"_"RMS"$ y $115 "nV"_"pp"$ (ENOB de 20.3 bits y 17.6 bits libres de ruido), equivalente a $115 / 1650 = 0.0697 "g"_"pp"$ ($0.070 "g"_"pp"$) instantáneos. Al promediar $N = 16$ muestras durante la pausa estática de 3.0 s:

$ Delta m_"eff" = frac(0.0697 "g"_"pp", sqrt(16)) = 0.0174 "g"_"pp" < 0.05 "g" $

El ruido eficaz resultante se reduce a $0.0027 "g"_"RMS"$, proporcionando un margen cercano a $2.9 times$ respecto al umbral de 0.05 g especificado en el PDS.

Respecto al empuje aerostático (flotabilidad del aire), calentar la cámara de 25 °C ($rho = 1.184 "kg/m"^3$) a 80 °C ($rho = 1.000 "kg/m"^3$) reduce la densidad del aire en $Delta rho = 0.184 "kg/m"^3$. Para un carrete de 1.1 L de volumen desplazado, esto genera un corrimiento aparente de $0.203 "g"$ (aprox. 0.20 g) durante la rampa inicial. Una vez estabilizada la cámara dentro de $80 plus.minus 1.0 degree "C"$, la fluctuación por flotabilidad cae a $plus.minus 0.003 "g"$, razón por la cual el estado `S1` impone un periodo de estabilización de 20 min antes de habilitar el cálculo de $(dif m)/(dif t)$.

// ============================================================================
// SECCIÓN 6: METODOLOGÍAS DE DISEÑO Y MADUREZ TECNOLÓGICA
// ============================================================================
#pagebreak()

= Metodologías de Diseño y Madurez Tecnológica <sec-metodologias>

== Principios Inventivos TRIZ Aplicados

Durante la síntesis conceptual se resolvieron cuatro contradicciones de ingeniería mediante principios inventivos de la metodología TRIZ (@tab-triz).

#figure(
  table(
    columns: (1.0fr, 1.8fr, 2.2fr),
    align: (left, left, left),
    table.header(
      [Principio TRIZ], [Contradicción Técnica Resuelta], [Aplicación al Diseño],
    ),
    [10. Acción Previa], [Eliminar transitorios térmicos y aerostáticos antes de evaluar la masa.], [Tara inicial $m_0$ en frío y etapa `S1` de estabilización de 20 min previa al cálculo de $(dif m)/(dif t)$.],
    [15. Dinamización], [Modular la energía térmica sin añadir actuadores mecánicos complejos.], [Control Slow-PWM en SSR Zero-Cross y regulación PWM del ventilador según el perfil del polímero.],
    [23. Retroalimentación], [Sustituir el secado por tiempo fijo con una señal física directa del proceso.], [Uso continuo de la derivada $|(dif m)/(dif t)| <= 0.05 "g/h"$ como condición autónoma de término.],
    [28. Sustitución Mecánica], [Reemplazar el análisis químico destructivo por un campo físico no invasivo.], [Medición gravimétrica continua mediante celda de 2 kg desacoplada por vástago de PTFE.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Aplicación de principios inventivos TRIZ en la síntesis del sistema mecatrónico.],
) <tab-triz>

== Evaluación de Madurez KTH Innovation Readiness Level (IRL)

La metodología KTH IRL evalúa diez dimensiones tecnológicas y comerciales en escala de 1 a 9. Al cierre de la etapa PDR —con el concepto CAD cerrado, memorias de cálculo de primer orden verificadas, selección cerrada de componentes y plan financiero estructurado—, el proyecto alcanza el nivel detallado en la @tab-kth-irl y graficado en la @fig-radar-kth.

#figure(
  table(
    columns: (1.3fr, 0.5fr, 3.2fr),
    align: (left, center, left),
    table.header(
      [Dimensión KTH], [Nivel], [Justificación Técnica en Etapa PDR],
    ),
    [Identificación], [6], [Problemática documentada cuantitativamente en impresión FFF con evidencia psicrométrica y de degradación por hidrólisis.],
    [Solución Propuesta], [6], [Arquitectura termo-mecánica, electrónica y algorítmica congelada y verificada mediante cálculos analíticos de primer orden.],
    [Tecnología (TRL)], [3], [Prueba de concepto analítica completa (balance térmico, pandeo y presupuesto de ruido); lista para validación experimental en banco.],
    [Usuario], [4], [Segmentos de usuario definidos (granjas 3D, talleres y laboratorios) con estimación cuantificada de ahorro por piezas no rechazadas.],
    [Mercado (CRL)], [4], [Posicionamiento competitivo mapeado frente a cinco categorías comerciales y analíticas vigentes en México.],
    [Negocio (BRL)], [3], [Estructura de costos unitarios, precio de venta sugerido (\$3,990.00 MXN), margen bruto (56.1%) y periodo de recuperación calculados.],
    [Propiedad Int. (IPRL)], [4], [Estrategia híbrida definida: Modelo de Utilidad ante el IMPI para el desacoplamiento térmico y registro de firmware ante INDAUTOR.],
    [Equipo (TmRL)], [6], [Equipo multidisciplinario consolidado con competencias en CAD, instrumentación de bajo ruido, potencia AC/DC y firmware FreeRTOS.],
    [Financiamiento (FRL)], [4], [Presupuesto de prototipo (\$3,120.00 MXN directos; \$3,588.00 MXN con contingencia) cubierto por el equipo con acceso a laboratorios UADY.],
    [Escalamiento], [3], [BOM evaluado para lote piloto de 100 unidades (COGS \$1,750.00 MXN) empleando manufactura aditiva y corte láser estándar.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Evaluación de madurez KTH IRL al cierre de la Revisión Preliminar de Diseño.],
) <tab-kth-irl>

Con el vector $R = [6, 6, 3, 4, 4, 3, 4, 6, 4, 3]$, la media geométrica ($K_g$) y el índice global normalizado ($K_(100)$) son:

$ K_g = (product_(i=1)^10 R_i)^(1/10) = ("1,492,992")^(0.1) approx 4.144 $

$ K_(100) = frac(K_g - 1, 9 - 1) times 100 = frac(4.144 - 1, 8) times 100 approx 39.30% $

A partir de la media aritmética $overline(R) = 4.30$ y la desviación estándar poblacional $sigma_r = sqrt(1.41) approx 1.1874$, el índice de balance entre dimensiones resulta:

$ K_B = (1 - frac(sigma_r, 4)) times 100 = (1 - frac(1.1874, 4)) times 100 approx 70.31% $

#figure(
  image("figuras/radar_kth_irl.svg", width: 82%),
  caption: [Perfil radial de madurez KTH IRL en diez dimensiones ($K_(100) = 39.30%$, índice de balance $K_B = 70.31%$).],
) <fig-radar-kth>

// ============================================================================
// SECCIÓN 7: CONFIABILIDAD, AMEF Y GESTIÓN DE RIESGOS
// ============================================================================
#pagebreak()

= Confiabilidad, AMEF y Gestión de Riesgos <sec-confiabilidad>

== Estimación de Confiabilidad (Presupuesto Híbrido en Serie)

Se integró un presupuesto híbrido de confiabilidad en serie que combina tasas de falla por conteo de partes de la norma MIL-HDBK-217F (electrónica de control, fuente SMPS y relé SSR) con tasas empíricas y de vida de rodamientos $L_(10)$ para componentes electromecánicos (ventilador axial Dual Ball Bearing y celda de carga), bajo las condiciones térmicas de operación del diseño (@tab-mil-217).

#figure(
  table(
    columns: (1.8fr, 1.5fr, 1.0fr),
    align: (left, left, center),
    table.header(
      [Subsistema en Serie], [Condición / Factor de Carga], [Tasa $lambda_i$ ($times 10^(-6) "h"^(-1)$)],
    ),
    [Ventilador Dual Ball Bearing (tasa $L_(10)$)], [Cámara hasta 80 °C, rodamiento doble bola], [40.0],
    [Fuente SMPS 12 V 2 A (MIL-HDBK-217F)], [Zona fría $< 35 degree "C"$, carga al 30%], [10.0],
    [Calefactor PTC 120 W (tasa empírica)], [Ciclo promedio de 50.6% en estado estable], [10.0],
    [Electrónica de control e $I^2 "C"$ (MIL-HDBK-217F)], [Zona fría $< 35 degree "C"$, alimentación LDO], [15.0],
    [Relé SSR 25 A (MIL-HDBK-217F)], [Carga 1 A frente a nominal 25 A (4%)], [5.0],
    [Celda de carga y vástago (tasa empírica)], [Carga estática 72.5% máx., sin fatiga cíclica], [5.0],
    [*Total Sistema ($lambda_"total"$)*], [*Suma en serie*], [*$85.0 times 10^(-6) "h"^(-1)$*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Presupuesto híbrido de tasas de falla en serie para estimación de MTBF (MIL-HDBK-217F y tasas electromecánicas $L_(10)$).],
) <tab-mil-217>

Los indicadores teóricos de confiabilidad del sistema son:

$ "MTBF" = frac(1, lambda_"total") = frac(1, 85.0 times 10^(-6) "h"^(-1)) approx "11,765" "h" $

$ R(24 "h") = e^(-85 times 10^(-6) times 24) = 99.80%, quad R(1000 "h") = e^(-85 times 10^(-6) times 1000) = 91.85% $

== Análisis de Modos y Efectos de Falla (AMEF)

La @tab-amef identifica los modos de falla prioritarios y las barreras preventivas integradas en la arquitectura, asignando controles obligatorios a los elementos con $"RPN" > 100$.

#figure(
  table(
    columns: (0.9fr, 1.1fr, 1.1fr, 1.3fr, 0.35fr, 0.35fr, 0.35fr, 0.45fr),
    align: (left, left, left, left, center, center, center, center),
    table.header(
      [Subsistema], [Modo de Falla], [Causa Raíz], [Control de Diseño], [S], [O], [D], [RPN],
    ),
    [Celda / Térmico], [Deriva térmica en peso], [Transferencia de calor hacia la viga de aluminio], [Zona fría $< 35 degree "C"$, vástago PTFE (23.6 mW), sello laberinto y compensación por DS18B20.], [9], [5], [3], [*135*],
    [Ventilación], [Fallo del ventilador], [Desgaste térmico en buje convencional], [Ventilador Dual Ball Bearing y monitoreo de gradiente térmico en firmware.], [7], [3], [5], [*105*],
    [Control / DSP], [Paro prematuro o errático], [Vibración externa o turbulencia del aire], [Pausa convectiva de 3.0 s, filtro de mediana $k=5$, EMA y ventana OLS de 30 min.], [8], [4], [3], [*96*],
    [Potencia AC], [SSR en cortocircuito], [Transitorio de red en tiristor], [Termostato físico KSD301 NC (95 °C) en serie directa + Watchdog de hardware.], [10], [2], [2], [*40*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Análisis AMEF de diseño (acciones obligatorias de mitigación para $"RPN" > 100$).],
) <tab-amef>

== Matriz de Riesgos del Proyecto

La @tab-riesgos cuantifica los principales riesgos técnicos y de suministro previstos para la transición hacia la construcción del prototipo.

#figure(
  table(
    columns: (1.2fr, 0.45fr, 0.5fr, 0.5fr, 2.3fr),
    align: (left, center, center, center, left),
    table.header(
      [Riesgo Identificado], [Prob. $P$], [Imp. $I$], [Riesgo $R$], [Estrategia de Mitigación],
    ),
    [Deriva residual en pruebas físicas], [0.70], [85], [*59.5*], [Caracterizar $Delta m(T_"celda")$ durante 12 h en vacío con pesa patrón y ajustar $alpha_0$ en firmware.],
    [Respuesta de fabricantes comerciales], [0.50], [80], [*40.0*], [Enfocar la oferta en el nicho B2B regional (granjas 3D y PYMES) y contemplar versión modular tipo _retrofit_.],
    [Demora en importación de ADS1232], [0.35], [70], [*24.5*], [Adquisición anticipada con distribuidores autorizados manteniendo un lote mínimo de 5 unidades.],
    [Sobrecosto en manufactura de carcasa], [0.30], [65], [*19.5*], [Impresión 3D de cámara y cuna en ASA en laboratorios UADY y chasis inferior en lámina doblada estándar.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Matriz de riesgos técnicos y comerciales del proyecto ($R = P times I$).],
) <tab-riesgos>

// ============================================================================
// SECCIÓN 8: ESTUDIO DE MERCADO, COSTOS Y VIABILIDAD FINANCIERA
// ============================================================================
#pagebreak()

= Estudio de Mercado, Costos y Viabilidad Financiera <sec-finanzas>

== Segmento de Mercado y Comparativa Competitiva

El equipo se dirige a tres perfiles de compradores con demanda recurrente de polímeros higroscópicos en México:

+ *Granjas de impresión 3D (5 a 50+ impresoras):* procesan de manera continua PETG, TPU y poliamida reforzada con fibra de carbono (PA-CF), donde cada pieza rechazada por humedad ocasiona pérdida de material, horas de máquina improductivas y retrasos de entrega.
+ *Talleres de prototipado y PYMES manufactureras:* producen herramentales y refacciones funcionales donde la hidrólisis compromete directamente la integridad mecánica exigida por el cliente.
+ *Laboratorios académicos y usuarios técnicos:* requieren secado repetible y verificable sin destinar entre \$60,000 y \$120,000+ MXN a instrumentación analítica de laboratorio (o aprox. \$30,000 MXN en analizadores infrarrojos básicos).

La @tab-competidores y la @fig-mercado posicionan la propuesta frente a las categorías comerciales y analíticas disponibles en el mercado mexicano.

#figure(
  table(
    columns: (1.35fr, 0.90fr, 0.65fr, 0.95fr, 1.55fr),
    align: (left, center, center, center, left),
    table.header(
      [Equipo / Categoría], [Precio (MXN)], [T. Máx.], [Tipo de Control], [Limitación frente a la Propuesta],
    ),
    [Sunlu FilaDryer S2 / Space Pi (1 bobina)], [\$1,200 – \$2,200], [70 °C], [Timer + HR% aire], [Lazo abierto; lectura HR% engañosa y temperatura insuficiente para PA/PC.],
    [Polymaker PolyDryer / Eibos], [\$1,800 – \$3,500], [70 °C], [Timer + desecante], [No cuantifica el agua evaporada ni ejecuta paro automático real.],
    [PrintDry Pro 3], [\$5,500 – \$7,500], [85 °C], [Timer manual], [Mayor capacidad térmica, pero carece de gravimetría y telemetría.],
    [Termobalanzas halógenas / Karl Fischer], [\$60,000 – \$120,000+], [300+ °C], [Gravimétrico lab.], [Ensayo destructivo (muestra pequeña) y costo prohibitivo en taller (IR básicos desde aprox. \$30,000).],
    [*Propuesta PDR (Este Proyecto)*], [*\$3,990*], [*80 °C*], [*Lazo cerrado $(dif m)/(dif t)$*], [*Paro autónomo ($|(dif m)/(dif t)| <= 0.05 "g/h"$), telemetría y reducción de sobre-secado.*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Comparativa técnica y económica frente a equipos comerciales y analíticos disponibles en México.],
) <tab-competidores>

#figure(
  image("figuras/posicionamiento_mercado.svg", width: 94%),
  caption: [Mapa de posicionamiento competitivo: precio de referencia en México (escala logarítmica) frente al índice de control real de humedad.],
) <fig-mercado>

== Lista de Materiales (BOM) y Escalamiento Financiero

La @tab-bom desglosa el costo unitario de adquisición en México para la construcción del prototipo funcional.

#figure(
  table(
    columns: (2.6fr, 0.5fr, 0.9fr),
    align: (left, center, right),
    table.header(
      [Componente / Lote de Materiales], [Cant.], [Costo (MXN)],
    ),
    [Calefactor PTC cerámico 120 W a 120 V AC + disipador aluminio], [1 pza], [\$240.00],
    [Ventilador axial 12 V PWM Dual Ball Bearing (60 × 60 × 25 mm)], [1 pza], [\$185.00],
    [Termostato bimetálico KSD301 NC 95 °C + fusible lento 3 A + portafusible], [1 kit], [\$95.00],
    [Celda de carga aluminio 2 kg (puente completo, 1.0 mV/V)], [1 pza], [\$110.00],
    [ADC TI ADS1232 (24 bits) + regulador LDO 3.3 V de bajo ruido], [1 kit], [\$265.00],
    [ESP32-WROOM-32 DevKit + OLED 33 mm (1.3 in) SH1106 + Encoder + Buzzer], [1 kit], [\$295.00],
    [Sensores: Sensirion SHT31-D + DS18B20 encapsulado + NTC 100 k$Omega$], [1 kit], [\$245.00],
    [Fuente SMPS 12 V 2 A aislada + SSR 25 A Zero-Cross + Conector IEC C14], [1 kit], [\$380.00],
    [Filamento ASA/PC (cámara, cuna, deflector) + barra PTFE $diameter 12 "mm"$ mecanizada], [1 lote], [\$580.00],
    [Chasis inferior aluminio/acero + aislante elastomérico aluminizado 10 mm], [1 lote], [\$430.00],
    [PCB prototipo, conectores JST-XH, cable siliconado $0.82 "mm"^2$ (18 AWG) y tornillería M3/M4], [1 lote], [\$295.00],
    [*Subtotal Materiales Directos (BOM Prototipo)*], [—], [*\$3,120.00*],
    [*Contingencia Técnica (15%)*], [—], [*\$468.00*],
    [*Inversión Física Total del Prototipo (\$897.00 MXN / integrante)*], [—], [*\$3,588.00*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Lista de Materiales (BOM) detallada e inversión física estimada para el prototipo funcional.],
) <tab-bom>

En un lote piloto de 100 unidades (compra directa por volumen, ensamble SMD de PCB y corte láser de lámina metálica), el costo de manufactura (_COGS_) desciende a *\$1,750.00 MXN/unidad*. Con un *Precio de Venta al Público (PVP) de \$3,990.00 MXN*, el margen bruto unitario alcanza \$2,240.00 MXN (56.1%). En una granja de impresión 3D, evitar una sola falla por humedad en una pieza técnica de 250 g en PA-CF (\$275.00 MXN de material a tarifa conservadora de \$1,100 MXN/kg + 8 h de máquina a \$50.00 MXN/h = \$400.00 MXN; pérdida de \$675.00 MXN por pieza) implica que *prevenir 6 fallas amortiza el equipo completo en menos de 2 meses* (@fig-finanzas-costos).

#figure(
  image("figuras/finanzas_costos.svg", width: 90%),
  caption: [Comparativa financiera entre costo de prototipo, COGS en lote de 100 unidades, precio sugerido de venta y competencia comercial de gama alta.],
) <fig-finanzas-costos>

// ============================================================================
// SECCIÓN 9: CAPITAL HUMANO, PROPIEDAD INTELECTUAL Y NORMATIVIDAD
// ============================================================================
#pagebreak()

= Capital Humano, Propiedad Intelectual y Normatividad <sec-ip-normas>

== Capital Humano y Estrategia de Propiedad Intelectual

Considerando una tarifa de referencia de ingeniería junior de \$150.00 MXN/h para los cuatro integrantes del proyecto, la @tab-capital-humano resume la inversión estimada en horas de desarrollo.

#figure(
  table(
    columns: (2.2fr, 0.7fr, 0.9fr),
    align: (left, center, right),
    table.header(
      [Fase de Ingeniería], [Horas-Hombre], [Valor (MXN)],
    ),
    [Diseño CAD, análisis térmico/estructural y manufactura aditiva], [32 h], [\$4,800.00],
    [Hardware, PCB de instrumentación analógica y potencia AC/DC], [28 h], [\$4,200.00],
    [Firmware FreeRTOS, filtrado digital DSP y control PID Slow-PWM], [36 h], [\$5,400.00],
    [Integración mecatrónica, caracterización y validación empírica], [24 h], [\$3,600.00],
    [*Total Capital Humano Invertido (4 Integrantes)*], [*120 h*], [*\$18,000.00*],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Desglose de horas de ingeniería proyectadas para el desarrollo integral del sistema.],
) <tab-capital-humano>

La estrategia de protección intelectual articula dos registros complementarios en México:

+ *Modelo de Utilidad ante el IMPI (Art. 9a de la tarifa oficial):* protege la configuración física de dos compartimentos térmicos con vástago aislante de PTFE, holgura radial sin contacto y collarín laberinto. La tarifa base es de \$2,000.00 MXN + IVA (\$2,320.00 MXN); aplicando el descuento del 50% para instituciones de educación superior o inventores independientes (Disposición Cuarta), el ingreso de solicitud asciende a aprox. \$1,160.00 MXN (IVA incluido), y considerando los derechos de expedición del título tras concesión, el costo total del ciclo se estima entre \$1,600 y \$1,900 MXN.
+ *Derecho de Autor ante el INDAUTOR (Programa de Cómputo, Art. 184 LFD):* protege el código fuente del firmware (pausa convectiva sincronizada, compensación térmica por DS18B20 y criterio de paro OLS) con una tarifa oficial de \$367.00 MXN, complementado con resguardo interno de los parámetros de calibración como Secreto Industrial (_Know-How_).

== Normatividad y Regulaciones Aplicables

La @tab-normas detalla el marco regulatorio mexicano e internacional vigente considerado desde la etapa de arquitectura.

#figure(
  table(
    columns: (1.15fr, 1.10fr, 2.45fr),
    align: (left, left, left),
    table.header(
      [Norma / Directiva], [Ámbito Regulatorio], [Implementación en el Diseño],
    ),
    [NOM-003-SCFI-2014 (NMX-J-521/1-ANCE-2012)], [Seguridad eléctrica en aparatos electrodomésticos], [Chasis inferior metálico con puesta a tierra (IEC C14), fusible lento de 3 A en fase y corte térmico físico KSD301 NC a 95 °C.],
    [NOM-001-SCFI-2018 (NMX-I-62368-1)], [Seguridad en equipos electrónicos], [Fuente SMPS con aislamiento galvánico y envolvente externa a 39.8 °C a 25 °C amb. (43.4 °C a 30 °C), por debajo del límite de 60.0 °C.],
    [NOM-024-SCFI-2013], [Información comercial y garantías], [Etiquetado eléctrico (120 V AC, 60 Hz, 135 W), advertencia de superficie caliente interna e instructivo en español.],
    [NOM-208-SCFI-2016 (IFT-008-2015)], [Radiocomunicación en banda 2.4 GHz], [Integración del módulo pre-certificado ESP32-WROOM-32 con homologación FCC/IFT para simplificar certificación final.],
    [Directiva RoHS 2011/65/UE (IEC 62321)], [Restricción de sustancias peligrosas], [Soldadura libre de plomo (Sn-Ag-Cu) y selección de componentes libres de cadmio, mercurio y cromo hexavalente.],
    table.hline(stroke: 1.2pt + navy),
  ),
  caption: [Matriz de cumplimiento normativo mexicano e internacional vigente.],
) <tab-normas>

// ============================================================================
// SECCIÓN 10: LIMITACIONES TÉCNICAS Y PLAN DE VALIDACIÓN POST-PDR
// ============================================================================
#pagebreak()

= Limitaciones Técnicas y Plan de Validación Experimental <sec-limitaciones>

Con el propósito de acotar las capacidades reales del sistema antes de su fabricación y estructurar la fase experimental posterior al PDR, se establecen las siguientes limitaciones y pruebas de validación:

+ *Sensibilidad a vibraciones estructurales externas:* aunque los soportes elastoméricos en la base y el filtro de mediana ($k = 5$) atenúan perturbaciones breves, el equipo debe instalarse sobre una superficie firme independiente de impresoras 3D operando a altas aceleraciones.
+ *Caracterización de deriva térmica en vacío:* previo a los ensayos con polímeros, se ejecutará una prueba de 12 h a 80 °C utilizando una pesa patrón inerte de acero inoxidable (1.0 kg) para calibrar el coeficiente $alpha_0$ de compensación por DS18B20 y verificar una deriva residual inferior a 0.03 g/h.
+ *Límite higroscópico ambiental:* al emplear purga controlada de aire ambiente sin cartucho desecante en la admisión, la humedad mínima de equilibrio queda acotada por la presión parcial de vapor del entorno (en Mérida, 7.17% HR a 80 °C, nivel suficiente para secar PA6 y PETG por debajo de 0.15% en peso).
+ *Validación mecánica comparativa de extrusión:* se imprimirán probetas de tracción bajo la norma ASTM D638 y pruebas estandarizadas de _stringing_ comparando carretes de PA6 y TPU acondicionados mediante este equipo frente a secadoras comerciales de lazo abierto.

// ============================================================================
// ANEXO A: JUSTIFICACIÓN AMPLIADA DE DECISIONES DE DISEÑO
// ============================================================================
#pagebreak()

#heading(numbering: none)[Anexo A: Justificación Ampliada de Decisiones de Diseño]

#heading(level: 2, numbering: none)[A.1. Diferenciación técnica frente a secadoras comerciales de escritorio]

Ninguna secadora comercial disponible por debajo de \$7,500 MXN (como Sunlu FilaDryer S2, Creality Space Pi, Polymaker PolyDryer, Eibos o PrintDry Pro 3) mide la masa de agua efectivamente evaporada del carrete. Al operar con temporizadores fijos o con la humedad relativa del aire caliente —que desciende por debajo de 10% en los primeros 15 min sin haber extraído la humedad del núcleo del carrete—, el usuario queda expuesto al sub-secado o al sobre-secado innecesario de 12 a 16 h. La medición gravimétrica cierra el lazo directamente sobre la variable física de interés y detiene el proceso al alcanzar el equilibrio real.

#heading(level: 2, numbering: none)[A.2. Función del sensor Sensirion SHT31-D dentro de la cámara térmica]

El sensor SHT31-D no determina la condición de paro por secado. Su selección responde a la necesidad de contar con un transductor térmico calibrado de fábrica con exactitud de $plus.minus 0.2 degree "C"$ (0–90 °C) y rango operativo hasta 125 °C para cerrar el lazo PID del calefactor PTC, en contraste con sensores económicos como el DHT22 cuyo límite máximo coincide con los 80 °C de trabajo sin margen térmico. Adicionalmente, su canal de humedad relativa sirve como diagnóstico secundario para confirmar la evacuación de vapor durante la purga inicial y supervisar la hermeticidad en modo _dry-box_.

#heading(level: 2, numbering: none)[A.3. Selección del convertidor TI ADS1232 frente a HX711, ADS1115 y ADC interno]

Con una celda de 2 kg (1.0 mV/V) excitada a 3.3 V, cada gramo produce una señal diferencial de $1.65 mu "V"$. El ADC interno de 12 bits del ESP32 tiene un paso mínimo de $805.7 mu "V/LSB"$ (aprox. 488 g/LSB sin amplificación; 0.49 g/LSB incluso con un amplificador ideal de ganancia $1000 times$, además de su no linealidad intrínseca). El convertidor ADS1115 (16 bits, PGA máximo $times 16$) posee un paso de $7.81 mu "V/LSB"$, equivalente a 4.73 g/LSB. Los módulos genéricos HX711 presentan aprox. $50 "nV"_"RMS"$ ($330 "nV"_"pp"$), arrojando $0.200 "g"_"pp"$ instantáneos y $0.050 "g"_"pp"$ al promediar 16 muestras, exactamente en el límite del PDS sin margen ante deriva ni EMI. En contraste, el TI ADS1232 garantiza $18 "nV"_"RMS"$ ($115 "nV"_"pp"$) a 3.3 V y 10 SPS con rechazo superior a 100 dB en 50/60 Hz, alcanzando $0.0174 "g"_"pp"$ tras el promediado de $N = 16$ lecturas.

#heading(level: 2, numbering: none)[A.4. Mitigación de la convección forzada, flotabilidad y deriva térmica en el pesaje]

Para preservar una estabilidad menor a 0.05 g dentro de un equipo calefactado con ventilación forzada, el diseño combina tres barreras físicas y algorítmicas: (a) pausa sincronizada del ventilador durante 3.0 s antes de cada ráfaga de 16 muestras para anular el empuje aerodinámico; (b) aislamiento de la celda de carga en la zona fría ($< 35.0 degree "C"$) mediante el vástago de PTFE (23.6 mW de conducción) y el collarín laberinto sin contacto, complementado por compensación en firmware mediante el sensor DS18B20; y (c) etapa inicial de estabilización térmica de 20 min (`S1`) para absorber el desplazamiento de 0.20 g por cambio de densidad del aire antes de habilitar la regresión OLS.

#heading(level: 2, numbering: none)[A.5. Viabilidad comercial, segmento comprador y retorno de inversión]

El sistema está diseñado para granjas de impresión 3D, talleres de ingeniería y laboratorios que imprimen polímeros técnicos de alto valor (PA, PA-CF, PC y TPU). Con un costo de fabricación en lote piloto de \$1,750.00 MXN y un precio objetivo de \$3,990.00 MXN (margen bruto de 56.1%), evitar 6 impresiones fallidas por humedad (estimadas conservadoramente en \$675.00 MXN cada una entre material y tiempo de máquina) recupera el costo completo del equipo en menos de dos meses de operación.

// ============================================================================
// REFERENCIAS TÉCNICAS
// ============================================================================
#v(0.8em)
#heading(numbering: none)[Referencias Técnicas]

+ Texas Instruments, _ADS1232/ADS1234 24-Bit Analog-to-Digital Converters for Bridge Sensors_, Datasheet SBAS350G, 2016.
+ Sensirion AG, _Datasheet SHT3x-DIS: Humidity and Temperature Sensor_, v7, 2022.
+ Espressif Systems, _ESP32-WROOM-32 Datasheet_, v3.4, 2023.
+ Wagner, W., & Pruß, A., _The IAPWS Formulation 1995 for the Thermodynamic Properties of Ordinary Water Substance for General and Scientific Use_, J. Phys. Chem. Ref. Data, 31(2), 387–535, 2002; Buck, A. L., _New Equations for Computing Vapor Pressure and Enhancement Factor_, J. Appl. Meteorol., 20(12), 1527–1532, 1981.
+ Bergman, T. L., Lavine, A. S., Incropera, F. P., & DeWitt, D. P., _Fundamentals of Heat and Mass Transfer_, 8.ª ed., Wiley, 2017.
+ The Chemours Company, _Teflon PTFE Properties Handbook_ (propiedades térmicas y compresión ASTM D695), 2018.
+ U.S. Department of Defense, _MIL-HDBK-217F: Reliability Prediction of Electronic Equipment_, Notice 2, 1995.
+ Secretaría de Economía (México), _Normas Oficiales Mexicanas NOM-001-SCFI-2018, NOM-003-SCFI-2014 (NMX-J-521/1-ANCE-2012), NOM-024-SCFI-2013 y NOM-208-SCFI-2016 (IFT-008-2015)_; Parlamento Europeo, _Directiva RoHS 2011/65/UE (IEC 62321)_.
+ Instituto Mexicano de la Propiedad Industrial (IMPI), _Tarifa por los Servicios que Presta el IMPI (Art. 9a y Disposición Cuarta)_; Instituto Nacional del Derecho de Autor (INDAUTOR), _Tarifas de Registro de Programas de Cómputo (Art. 184 LFD)_.
+ KTH Innovation, _KTH Innovation Readiness Level (IRL) Methodology Guide_, Royal Institute of Technology, Estocolmo, 2023.
