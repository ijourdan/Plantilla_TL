// ============================================================================
// Plantilla de Tesina de Licenciatura en Sistemas — UNGS (Estándar IEEE)
// Motor de estilos, portada institucional, jerarquía arábiga IEEE y utilidades.
// Este archivo concentra la configuración editorial y no requiere edición
// por parte del estudiante.
// ============================================================================

#let idei-color = rgb(139, 13, 51)
#let hyperlink-color = rgb(0, 0, 238)

// ----------------------------------------------------------------------------
// ESTADO GLOBAL PARA ACRÓNIMOS, GLOSARIO Y APÉNDICES
// ----------------------------------------------------------------------------
#let _acronimos-defs = state("acronimos-defs", (:))
#let _glosario-defs = state("glosario-defs", (:))
#let _acronimos-usados = state("acronimos-usados", ())
#let _glosario-usados = state("glosario-usados", ())
#let _apendice-letra = counter("apendice-letra")
#let _en-cuerpo = state("en-cuerpo", false)

#let registrar-acronimos(abreviaciones: (:), glosario: (:)) = {
  _acronimos-defs.update(abreviaciones)
  _glosario-defs.update(glosario)
}

// Uso de acrónimo: primera mención -> "Forma Larga (SIGLA)"; siguientes -> "SIGLA"
#let ac(clave) = {
  context {
    let defs = _acronimos-defs.get()
    let usados = _acronimos-usados.get()
    if clave in defs {
      let item = defs.at(clave)
      if clave in usados {
        item.short
      } else {
        [#item.long (#item.short)]
      }
    } else {
      text(fill: red)[??#clave??]
    }
  }
  _acronimos-usados.update(u => if clave in u { u } else { u + (clave,) })
}

// Forma corta de acrónimo o término de glosario
#let acs(clave) = {
  context {
    let adefs = _acronimos-defs.get()
    let gdefs = _glosario-defs.get()
    if clave in adefs {
      adefs.at(clave).short
    } else if clave in gdefs {
      gdefs.at(clave).short
    } else {
      text(fill: red)[??#clave??]
    }
  }
  _acronimos-usados.update(u => u + (clave,))
  _glosario-usados.update(u => u + (clave,))
}

// Forma larga de acrónimo o término de glosario
#let acl(clave) = {
  context {
    let adefs = _acronimos-defs.get()
    let gdefs = _glosario-defs.get()
    if clave in adefs {
      adefs.at(clave).long
    } else if clave in gdefs {
      gdefs.at(clave).long
    } else {
      text(fill: red)[??#clave??]
    }
  }
  _acronimos-usados.update(u => u + (clave,))
  _glosario-usados.update(u => u + (clave,))
}

#let imprimir-abreviaciones() = context {
  let defs = _acronimos-defs.final()
  let usados = _acronimos-usados.final()
  let claves = defs.keys().filter(k => k in usados).sorted()
  if claves.len() > 0 {
    grid(
      columns: (auto, 1fr),
      column-gutter: 1.5em,
      row-gutter: 0.8em,
      ..claves.map(k => (strong(defs.at(k).short), defs.at(k).long)).flatten()
    )
  }
}

#let imprimir-glosario() = context {
  let defs = _glosario-defs.final()
  let usados = _glosario-usados.final()
  let claves = defs.keys().filter(k => k in usados).sorted()
  if claves.len() > 0 {
    grid(
      columns: (auto, 1fr),
      column-gutter: 1.5em,
      row-gutter: 0.8em,
      ..claves.map(k => (defs.at(k).short, defs.at(k).long)).flatten()
    )
  }
}

// ----------------------------------------------------------------------------
// ENTORNO DE ALGORITMOS / PSEUDOCÓDIGO CON LÍNEAS NUMERADAS
// ----------------------------------------------------------------------------
#let algoritmo(titulo: none, datos: none, resultado: none, pasos: ()) = {
  let alg-counter = counter("algoritmo")
  alg-counter.step()
  block(width: 100%, breakable: false, above: 1.1em, below: 1.1em)[
    #set par(first-line-indent: 0pt, leading: 0.65em, spacing: 0.45em, justify: false)
    #line(length: 100%, stroke: 0.9pt)
    #context [*Algoritmo #alg-counter.display():* #titulo]
    #line(length: 100%, stroke: 0.5pt)
    #if datos != none [
      *Datos:* #datos \
    ]
    #if resultado != none [
      *Resultado:* #resultado \
    ]
    #v(2pt)
    #for (idx, paso) in pasos.enumerate() [
      #h(0.2em) #text(size: 9pt)[#(idx + 1)] #h(0.6em) #paso \
    ]
    #line(length: 100%, stroke: 0.9pt)
  ]
}

// Sección preliminar centrada sin numerar (incluida en el Índice General)
#let seccion-preliminar(titulo, cuerpo, sin-sangria: false) = {
  pagebreak(weak: true)
  place(hide(heading(level: 1, outlined: true, numbering: none, supplement: [prelim])[#titulo]))
  block(width: 100%, above: 0pt, below: 12pt)[
    #align(center, text(size: 14pt, weight: "bold")[#titulo])
  ]
  if sin-sangria {
    set par(first-line-indent: 0pt)
    cuerpo
  } else {
    cuerpo
  }
}

// Iniciar sección de Apéndices (en IEEE se ubican antes de las Referencias)
#let iniciar-apendices(body) = {
  pagebreak()
  place(hide(heading(level: 1, outlined: true, numbering: none, supplement: [prelim])[Apéndices]))
  align(center + horizon, text(size: 16pt, weight: "bold")[Apéndices])
  _apendice-letra.update(0)

  // Capítulos dentro de apéndices: "Apéndice A. Título" (salvo Referencias sin numerar)
  show heading.where(level: 1): it => {
    if it.supplement != [prelim] {
      pagebreak(weak: true)
      set par(first-line-indent: 0pt, justify: false)
      if it.numbering != none {
        _apendice-letra.step()
        counter(figure.where(kind: table)).update(0)
        counter(figure.where(kind: image)).update(0)
        block(width: 100%, above: 0pt, below: 26pt)[
          #context text(size: 14pt, weight: "bold")[Apéndice #_apendice-letra.display("A"). #it.body]
        ]
      } else {
        block(width: 100%, above: 0pt, below: 26pt)[
          #text(size: 14pt, weight: "bold")[#it.body]
        ]
      }
    }
  }

  // Numeración de tablas y figuras en apéndices: TABLA A.1, Fig. A.1
  set figure(numbering: n => context {
    let v = _apendice-letra.get().first()
    let letra = if v > 0 { numbering("A", v) } else { "A" }
    letra + "." + str(n)
  })

  body
}

// ----------------------------------------------------------------------------
// PORTADA INSTITUCIONAL UNGS / IDEI (mismas dimensiones en Tamaño Carta)
// ----------------------------------------------------------------------------
#let portada-ungs(datos) = {
  page(
    header: none,
    footer: none,
    margin: (top: 1in, bottom: 1in, left: 1in, right: 1in),
    background: place(
      top + left,
      dx: -0.2cm,
      dy: -0.2cm,
      image("Figuras/ungs.png", width: 22cm),
    ),
  )[
    #set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.8em, justify: false)
    #align(center)[
      #v(2.5cm)
      #smallcaps(text(size: 17pt)[#link("https://www.ungs.edu.ar")[Universidad Nacional de General Sarmiento]])
      #v(1.5cm)
      #smallcaps(text(size: 14pt)[Tesina de la Licenciatura en Sistemas])
      #v(1.2cm)
      #line(length: 100%, stroke: 0.5pt)
      #v(1.1cm)
      #text(size: 20pt, weight: "bold")[#datos.titulo]
      #v(1.1cm)
      #line(length: 100%, stroke: 0.5pt)
      #v(1.2cm)
      #grid(
        columns: (1fr, 1fr),
        align(left)[
          #text(size: 11.5pt)[
            _Autor/es:_ \
            #link("mailto:" + datos.autor-mail)[#datos.autor] \
            #if datos.coautor != "" [
              #link("mailto:" + datos.coautor-mail)[#datos.coautor]
            ]
          ]
        ],
        align(right)[
          #text(size: 11.5pt)[
            _Supervisor:_ \
            #datos.supervisor \
            #if datos.cosupervisor != "" [
              #datos.cosupervisor
            ]
          ]
        ],
      )
      #v(1fr)
      #text(size: 11.5pt)[
        #emph[La tesina se presenta para cumplir con los requerimientos de grado de] \
        #emph[#datos.grado] \
        #v(0.3cm)
        #emph[en el] \
        #v(0.3cm)
        #if datos.grupo != "" [
          #text(fill: idei-color)[#datos.grupo] \
        ]
        #text(size: 16pt, fill: idei-color)[#link("https://www.ungs.edu.ar/idei/idei")[Instituto de Industria (IDEI)]]
      ]
      #v(1.4cm)
      #text(size: 11.5pt)[#datos.fecha]
      #v(0.8cm)
    ]
    #counter(page).update(0)
  ]
}

// ----------------------------------------------------------------------------
// FUNCIÓN PRINCIPAL DE LA PLANTILLA IEEE (MONOGRAFÍA / TESINA EN 1 COLUMNA)
// ----------------------------------------------------------------------------
#let plantilla-tesina-ieee(
  datos: (:),
  abreviaciones: (:),
  glosario: (:),
  cita: none,
  resumen: none,
  agradecimientos: none,
  dedicatoria: none,
  body,
) = {
  set document(
    title: datos.titulo,
    author: datos.autor,
  )

  // Página Tamaño Carta, 1 columna, márgenes de 2,54 cm (1 in)
  set page(
    paper: "us-letter",
    margin: 1in,
    header: context {
      let en-cuerpo = _en-cuerpo.get()
      let pg = counter(page).display()
      if en-cuerpo {
        // Mostrar encabezado con capítulo y línea divisoria (salvo en inicio de capítulo)
        let caps-en-pagina = query(heading.where(level: 1)).filter(h =>
          h.location().page() == here().page()
        )
        if caps-en-pagina.len() > 0 {
          align(right, text(size: 9pt)[#pg])
        } else {
          let caps-previos = query(selector(heading.where(level: 1)).before(here()))
          let titulo-cap = if caps-previos.len() > 0 { caps-previos.last().body } else []
          stack(
            spacing: 4pt,
            grid(
              columns: (1fr, auto),
              align(left, text(size: 9pt)[#titulo-cap]),
              align(right, text(size: 9pt)[#pg]),
            ),
            line(length: 100%, stroke: 0.4pt),
          )
        }
      } else {
        align(right, text(size: 9pt)[#pg])
      }
    },
    footer: none,
  )

  // Tipografía IEEE: Times New Roman 11 pt, idioma español, con división silábica
  // No obstante, se adoptó la tipografía New Computer Modern (estándar LaTeX) por su legibilidad y compatibilidad con paquetes. 
  // Para cumplir con el estándar IEEE, reemplazar "New Computer Modern" por "Times New Roman". 
  set text(
    font: "New Computer Modern",
    size: 11pt,
    lang: "es",
    region: "AR",
    hyphenate: true,
  )

  // Párrafos: texto justificado, interlineado 1,5, sangría de primera línea 0,5 cm
  set par(
    leading: 1.0em,
    spacing: 1.0em,
    first-line-indent: (amount: 0.5cm, all: true),
    justify: true,
  )

  set list(indent: 0.6cm, body-indent: 0.5em)
  set enum(indent: 0.6cm, body-indent: 0.5em)

  // Notas al pie: fuente reducida e interlineado simple
  set footnote.entry(separator: line(length: 40%, stroke: 0.5pt))
  show footnote.entry: it => {
    set text(size: 9pt)
    set par(leading: 0.6em, spacing: 0.4em, first-line-indent: 0.5cm)
    it
  }

  // Código fuente: monoespaciado, interlineado simple
  show raw.where(block: true): it => {
    set text(font: "Courier New", size: 9.5pt)
    set par(leading: 0.65em, spacing: 0.5em, first-line-indent: 0pt, justify: false)
    pad(y: 0.4em, it)
  }
  show raw.where(block: false): set text(font: "Courier New", size: 9.5pt)

  // Ecuaciones numeradas
  set math.equation(numbering: "(1)")

  // --------------------------------------------------------------------------
  // JERARQUÍA DE TÍTULOS (NUMERACIÓN ARÁBIGA CLÁSICA DE INGENIERÍA: 1., 1.1., 1.1.1.)
  // --------------------------------------------------------------------------
  set heading(numbering: "1.1.1.1.")

  show heading.where(level: 1): it => {
    if it.supplement != [prelim] {
      pagebreak(weak: true)
      set par(first-line-indent: 0pt, justify: false)
      block(width: 100%, above: 0pt, below: 26pt)[
        #text(size: 14pt, weight: "bold")[
          #if it.numbering != none [#counter(heading).display(it.numbering) ]#it.body
        ]
      ]
    }
  }

  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(width: 100%, above: 26pt, below: 15pt, sticky: true)[
      #text(size: 12pt, weight: "bold")[
        #if it.numbering != none [#counter(heading).display(it.numbering) ]#it.body
      ]
    ]
  }

  show heading.where(level: 3): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(width: 100%, above: 21pt, below: 12pt, sticky: true)[
      #text(size: 11pt, weight: "bold")[
        #if it.numbering != none [#counter(heading).display(it.numbering) ]#it.body
      ]
    ]
  }

  show heading.where(level: 4): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(width: 100%, above: 18pt, below: 11pt, sticky: true)[
      #text(size: 11pt, weight: "bold", style: "italic")[
        #if it.numbering != none [#counter(heading).display(it.numbering) ]#it.body
      ]
    ]
  }

  // --------------------------------------------------------------------------
  // TABLAS Y FIGURAS (ESTÁNDAR IEEE)
  // - Tablas: rótulo arriba centrado (TABLA 1 \n TÍTULO EN VERSALITAS)
  // - Figuras: rótulo debajo de la imagen (Fig. 1. Descripción...)
  // --------------------------------------------------------------------------
  set figure(gap: 0.7em)
  show figure.where(kind: table): set figure(supplement: [TABLA])
  show figure.where(kind: image): set figure(supplement: [Fig.])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)

  show figure.caption.where(kind: table): it => {
    block(width: 100%)[
      #set par(first-line-indent: 0pt, leading: 0.8em, justify: false)
      #align(center)[
        #text(size: 9.5pt, weight: "bold")[#it.supplement #context it.counter.display(it.numbering)] \
        #smallcaps(text(size: 9.5pt)[#it.body])
      ]
    ]
  }

  show figure.caption.where(kind: image): it => {
    block(width: 100%)[
      #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
      #align(center)[
        #text(size: 9.5pt)[#strong[#it.supplement #context it.counter.display(it.numbering).] #it.body]
      ]
    ]
  }

  set table(stroke: none, inset: (x: 8pt, y: 5pt))
  show table: it => {
    set par(leading: 0.65em, spacing: 0.45em, first-line-indent: 0pt, justify: false)
    it
  }

  // Bibliografía IEEE oficial (citas numéricas [1] por orden de aparición)
  set bibliography(style: "ieee", title: none)
  show bibliography: it => {
    set par(leading: 0.85em, spacing: 0.75em, first-line-indent: 0pt, justify: true)
    it
  }

  registrar-acronimos(abreviaciones: abreviaciones, glosario: glosario)

  // ==========================================================================
  // 1. PORTADA INSTITUCIONAL UNGS / IDEI
  // ==========================================================================
  portada-ungs(datos)

  // ==========================================================================
  // 2. SECCIONES PRELIMINARES (NUMERACIÓN ROMANA DESDE i)
  // ==========================================================================
  set page(numbering: "i")

  if cita != none {
    cita
    pagebreak()
  }

  if resumen != none {
    seccion-preliminar("Resumen", [
      #set par(first-line-indent: 0pt)
      #resumen
      #v(6pt)
      #par(first-line-indent: 0pt)[*#emph[Palabras clave:]* #datos.palabras-clave]
    ])
  }

  if agradecimientos != none {
    seccion-preliminar("Agradecimientos", agradecimientos)
  }

  seccion-preliminar("Lista de Abreviaciones", imprimir-abreviaciones(), sin-sangria: true)
  seccion-preliminar("Glosario", imprimir-glosario(), sin-sangria: true)

  seccion-preliminar("Índice de Figuras", [
    #set par(first-line-indent: 0pt, leading: 0.9em, justify: false)
    #outline(title: none, target: figure.where(kind: image))
  ], sin-sangria: true)

  seccion-preliminar("Índice de Tablas", [
    #set par(first-line-indent: 0pt, leading: 0.9em, justify: false)
    #outline(title: none, target: figure.where(kind: table))
  ], sin-sangria: true)

  seccion-preliminar("Índice General", [
    #set par(first-line-indent: 0pt, leading: 0.9em, justify: false)
    #show outline.entry.where(level: 1): strong
    #outline(title: none, depth: 3)
  ], sin-sangria: true)

  if dedicatoria != none {
    pagebreak(weak: true)
    place(hide(heading(level: 1, outlined: true, numbering: none, supplement: [prelim])[Dedicatoria]))
    dedicatoria
  }

  // ==========================================================================
  // 3. CUERPO DE LA TESINA (NUMERACIÓN ARÁBIGA)
  // ==========================================================================
  pagebreak()
  set page(numbering: "1")
  counter(page).update(1)
  _en-cuerpo.update(true)

  body
}
