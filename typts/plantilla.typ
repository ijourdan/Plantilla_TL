// ============================================================================
// Plantilla de Tesina de Licenciatura en Sistemas — UNGS (Normas APA 7.ª ed.)
// Motor de estilos, portada institucional, jerarquía APA 7 y utilidades.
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
#let _en-apendice = state("en-apendice", false)
#let _apendice-letra = counter("apendice-letra")

// Registrar diccionarios desde Preliminares/acronimos.typ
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

// Forma corta de acrónimo o término de glosario (equivalente a \acs{...})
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

// Forma larga de acrónimo o término de glosario (equivalente a \acl{...})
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

// Imprimir Lista de Abreviaciones (solo las utilizadas en el documento, ordenadas)
#let imprimir-abreviaciones() = context {
  let defs = _acronimos-defs.final()
  let usados = _acronimos-usados.final()
  let claves = defs.keys().filter(k => k in usados).sorted()
  if claves.len() > 0 {
    grid(
      columns: (auto, 1fr),
      column-gutter: 1.5em,
      row-gutter: 0.9em,
      ..claves.map(k => (strong(defs.at(k).short), defs.at(k).long)).flatten()
    )
  }
}

// Imprimir Glosario (solo los términos utilizados en el documento, ordenados)
#let imprimir-glosario() = context {
  let defs = _glosario-defs.final()
  let usados = _glosario-usados.final()
  let claves = defs.keys().filter(k => k in usados).sorted()
  if claves.len() > 0 {
    grid(
      columns: (auto, 1fr),
      column-gutter: 1.5em,
      row-gutter: 0.9em,
      ..claves.map(k => (defs.at(k).short, defs.at(k).long)).flatten()
    )
  }
}

// ----------------------------------------------------------------------------
// FUNCIONES AUXILIARES APA 7.ª EDICIÓN
// ----------------------------------------------------------------------------

// Nota explicativa o atribución debajo de tablas y figuras (APA 7.ª ed.)
#let apa-note(body) = {
  v(4pt, weak: true)
  block(width: 100%, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false, leading: 1.45em)
    #align(left)[_Nota._ #body]
  ]
}

// Cita textual en bloque (> 40 palabras): sangría 0.5 in, sin comillas, doble espacio
#let apa-quote(body) = {
  pad(left: 0.5in)[
    #set par(first-line-indent: (amount: 0.5in, all: false), leading: 1.45em, spacing: 1.45em)
    #body
  ]
}

// Entorno simple para algoritmos/pseudocódigo con líneas numeradas
#let algoritmo(titulo: none, datos: none, resultado: none, pasos: ()) = {
  let alg-counter = counter("algoritmo")
  alg-counter.step()
  block(width: 100%, breakable: false, above: 1.2em, below: 1.2em)[
    #set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.45em)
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
      #h(0.2em) #text(size: 8.5pt)[#(idx + 1)] #h(0.6em) #paso \
    ]
    #line(length: 100%, stroke: 0.9pt)
  ]
}

// Sección preliminar con título centrado en negrita (incluida en el Índice General)
#let seccion-preliminar(titulo, cuerpo, sin-sangria: false) = {
  heading(level: 1, outlined: true, numbering: none)[#titulo]
  if sin-sangria {
    set par(first-line-indent: 0pt)
    cuerpo
  } else {
    cuerpo
  }
}

// Iniciar sección de Apéndices (después de Referencias, APA 7.ª ed.)
#let iniciar-apendices(body) = {
  pagebreak()
  // Portadilla divisoria "Apéndices"
  place(hide(heading(level: 1, outlined: true, numbering: none, supplement: [hidden])[Apéndices]))
  align(center + horizon, text(size: 16pt, weight: "bold")[Apéndices])
  _en-apendice.update(true)
  _apendice-letra.update(0)

  // Redefinir capítulos dentro de apéndices como "Apéndice A\nTítulo"
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    _apendice-letra.step()
    counter(figure.where(kind: table)).update(0)
    counter(figure.where(kind: image)).update(0)
    set par(first-line-indent: 0pt, leading: 1.45em)
    align(center)[
      #context [*Apéndice #_apendice-letra.display("A")*] \
      *#it.body*
    ]
  }

  // Numeración de tablas y figuras en apéndices: Tabla A1, Figura A1
  set figure(numbering: n => context {
    let v = _apendice-letra.get().first()
    let letra = if v > 0 { numbering("A", v) } else { "A" }
    letra + str(n)
  })

  body
}

// ----------------------------------------------------------------------------
// PORTADA INSTITUCIONAL UNGS / IDEI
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
// FUNCIÓN PRINCIPAL DE LA PLANTILLA APA 7.ª EDICIÓN
// ----------------------------------------------------------------------------
#let plantilla-tesina(
  datos: (:),
  abreviaciones: (:),
  glosario: (:),
  cita: none,
  resumen: none,
  agradecimientos: none,
  dedicatoria: none,
  running-head: none,
  body,
) = {
  // Metadatos del PDF
  set document(
    title: datos.titulo,
    author: datos.autor,
  )

  // Configuración de página APA 7.ª ed.: Tamaño Carta, márgenes 2,54 cm (1 in)
  // Encabezado: número de página en esquina superior derecha sin línea divisoria
  set page(
    paper: "us-letter",
    margin: 1in,
    header: context {
      if running-head != none {
        grid(
          columns: (1fr, auto),
          align(left, upper(running-head)),
          align(right, counter(page).display()),
        )
      } else {
        align(right, counter(page).display())
      }
    },
    footer: none,
  )

  // Tipografía APA 7.ª ed.: Computer Modern 10 pt (New Computer Modern en Typst)
  // Si se prefiere Times New Roman 12 pt, reemplazar font y size por:
  //   font: "Times New Roman", size: 12pt
  set text(
    font: "New Computer Modern",
    size: 10pt,
    lang: "es",
    region: "AR",
    hyphenate: false,
  )

  // Párrafos APA 7.ª ed.: interlineado doble, alineación a la izquierda, sangría 1,27 cm
  set par(
    leading: 1.45em,
    spacing: 1.45em,
    first-line-indent: (amount: 0.5in, all: true),
    justify: false,
  )

  // Listas con espaciado limpio
  set list(indent: 0.5in, body-indent: 0.5em)
  set enum(indent: 0.5in, body-indent: 0.5em)

  // Notas al pie: fuente más pequeña e interlineado simple (excepción APA 7)
  set footnote.entry(separator: line(length: 40%, stroke: 0.5pt))
  show footnote.entry: it => {
    set text(size: 8.5pt)
    set par(leading: 0.65em, spacing: 0.4em, first-line-indent: 0.5in)
    it
  }

  // Código fuente (raw): fuente monoespaciada 10 pt, interlineado simple
  show raw.where(block: true): it => {
    set text(font: "Courier New", size: 9.5pt)
    set par(leading: 0.65em, spacing: 0.5em, first-line-indent: 0pt)
    pad(y: 0.4em, it)
  }
  show raw.where(block: false): set text(font: "Courier New", size: 9.5pt)

  // Ecuaciones numeradas
  set math.equation(numbering: "(1)")

  // --------------------------------------------------------------------------
  // JERARQUÍA DE TÍTULOS APA 7.ª ED. (5 NIVELES SIN NUMERACIÓN, TAMAÑO CUERPO)
  // --------------------------------------------------------------------------
  set heading(numbering: none)

  // Nivel 1 (=): Centrado, Negrita, inicia en nueva página
  show heading.where(level: 1): it => {
    if it.supplement != [hidden] {
      pagebreak(weak: true)
      set par(first-line-indent: 0pt, leading: 1.45em)
      block(width: 100%, above: 0pt, below: 1.45em)[
        #align(center, text(size: 10pt, weight: "bold")[#it.body])
      ]
    }
  }

  // Nivel 2 (==): Alineado a la izquierda, Negrita
  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt, leading: 1.45em)
    block(width: 100%, above: 1.45em, below: 1.45em, sticky: true)[
      #align(left, text(size: 10pt, weight: "bold")[#it.body])
    ]
  }

  // Nivel 3 (===): Alineado a la izquierda, Negrita, Cursiva
  show heading.where(level: 3): it => {
    set par(first-line-indent: 0pt, leading: 1.45em)
    block(width: 100%, above: 1.45em, below: 1.45em, sticky: true)[
      #align(left, text(size: 10pt, weight: "bold", style: "italic")[#it.body])
    ]
  }

  // Nivel 4 (====): Sangría 1,27 cm, Negrita, punto final, texto en la misma línea
  show heading.where(level: 4): it => {
    v(0.2em)
    h(0.5in)
    text(size: 10pt, weight: "bold")[#it.body.]
    h(0.4em)
  }

  // Nivel 5 (=====): Sangría 1,27 cm, Negrita, Cursiva, punto final, texto en la misma línea
  show heading.where(level: 5): it => {
    v(0.2em)
    h(0.5in)
    text(size: 10pt, weight: "bold", style: "italic")[#it.body.]
    h(0.4em)
  }

  // --------------------------------------------------------------------------
  // TABLAS Y FIGURAS (APA 7.ª ED.)
  // Etiqueta en negrita arriba a la izquierda + título en cursiva en línea siguiente
  // --------------------------------------------------------------------------
  set figure(gap: 0.8em)
  show figure.where(kind: table): set figure(supplement: [Tabla])
  show figure.where(kind: image): set figure(supplement: [Figura])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: top)

  show figure.caption: it => {
    block(width: 100%)[
      #set par(first-line-indent: 0pt, leading: 1.45em, spacing: 0.4em)
      #align(left)[
        #strong[#it.supplement #context it.counter.display(it.numbering)] \
        #emph[#it.body]
      ]
    ]
  }

  // Bordes horizontales APA para tablas (sin líneas verticales)
  set table(
    stroke: none,
    inset: (x: 8pt, y: 5pt),
  )
  show table: it => {
    set par(leading: 0.7em, spacing: 0.5em, first-line-indent: 0pt)
    it
  }

  // Bibliografía APA 7.ª ed.: sangría francesa de 1,27 cm (0,5 in), doble espacio
  set bibliography(style: "apa", title: none)
  show bibliography: it => {
    set par(leading: 1.45em, spacing: 1.45em, first-line-indent: 0pt, hanging-indent: 0.5in)
    it
  }

  // Registrar acrónimos y glosario
  registrar-acronimos(abreviaciones: abreviaciones, glosario: glosario)

  // ==========================================================================
  // 1. PORTADA INSTITUCIONAL UNGS / IDEI
  // ==========================================================================
  portada-ungs(datos)

  // ==========================================================================
  // 2. SECCIONES PRELIMINARES (NUMERACIÓN ROMANA DESDE i)
  // ==========================================================================
  set page(numbering: "i")

  // Página de cita (página i)
  if cita != none {
    cita
    pagebreak()
  }

  // Resumen (APA 7: título centrado en negrita, un párrafo sin sangría + Palabras clave)
  if resumen != none {
    seccion-preliminar("Resumen", [
      #set par(first-line-indent: 0pt)
      #resumen
      #par(first-line-indent: 0.5in)[_Palabras clave:_ #datos.palabras-clave]
    ])
  }

  // Agradecimientos
  if agradecimientos != none {
    seccion-preliminar("Agradecimientos", agradecimientos)
  }

  // Lista de Abreviaciones
  seccion-preliminar("Lista de Abreviaciones", imprimir-abreviaciones(), sin-sangria: true)

  // Glosario
  seccion-preliminar("Glosario", imprimir-glosario(), sin-sangria: true)

  // Índice de Figuras
  seccion-preliminar("Índice de Figuras", [
    #set par(first-line-indent: 0pt, leading: 1.1em)
    #outline(title: none, target: figure.where(kind: image))
  ], sin-sangria: true)

  // Índice de Tablas
  seccion-preliminar("Índice de Tablas", [
    #set par(first-line-indent: 0pt, leading: 1.1em)
    #outline(title: none, target: figure.where(kind: table))
  ], sin-sangria: true)

  // Índice General (niveles 1, 2 y 3)
  seccion-preliminar("Índice General", [
    #set par(first-line-indent: 0pt, leading: 1.1em)
    #show outline.entry.where(level: 1): strong
    #outline(title: none, depth: 3)
  ], sin-sangria: true)

  // Dedicatoria
  if dedicatoria != none {
    pagebreak(weak: true)
    place(hide(heading(level: 1, outlined: true, numbering: none, supplement: [hidden])[Dedicatoria]))
    dedicatoria
  }

  // ==========================================================================
  // 3. CUERPO DE LA TESINA (NUMERACIÓN ARÁBIGA)
  // ==========================================================================
  pagebreak()
  set page(numbering: "1")
  counter(page).update(1)

  body
}
