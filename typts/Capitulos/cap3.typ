#import "../plantilla.typ": ac, acs, acl, apa-note, algoritmo

= La Plantilla <Cap_Plantilla>

== Introducción a la Plantilla

Esta plantilla de tesis en Typst ha sido diseñada para facilitar la escritura de documentos académicos y técnicos bajo el estándar de las Normas #acs("apa") (7.ª edición), reduciendo el esfuerzo dedicado al formato, la numeración de tablas y figuras, y la gestión bibliográfica.

Typst combina la calidad tipográfica de los sistemas científicos clásicos con tiempos de compilación instantáneos, sintaxis limpia y soporte nativo de bibliografía #acs("apa") 7.ª edición sin dependencias externas.

== Aprendiendo Typst

A diferencia de los procesadores de texto WYSIWYG (_What You See Is What You Get_), un documento de Typst es un archivo de texto plano que describe la estructura lógica del contenido mediante marcado ligero (por ejemplo, `_texto_` para cursiva o `*texto*` para negrita) y funciones precedidas por `#`.

=== Documentación Oficial de Typst

Para quienes se inician en Typst, la documentación oficial y el tutorial interactivo se encuentran disponibles gratuitamente en #link("https://typst.app/docs/").

=== Guía Corta de Matemáticas en Typst

Las expresiones matemáticas se escriben entre signos `$`. Sin espacios junto a los delimitadores se componen en línea (por ejemplo, `$integral f(alpha) dif alpha$` produce $integral f(alpha) dif alpha$); con espacios se despliegan centradas y numeradas:

$ "si " not C(s, a, a') < macron(R) tau arrow.r.double cases(a arrow.r {a, a'} & "en " s, {a, a'} arrow.r a & "en otro caso") $

$ G(t) = t / tau_"ampa" e^(-t / tau_"ampa") H(t) $ <eq:gate>

La @eq:gate incorpora una etiqueta (`<eq:gate>`) que permite referenciarla directamente en el texto mediante `@eq:gate`.

=== Guía Corta sobre Tablas (Formato APA 7.ª Edición)

Según las Normas #acs("apa") (7.ª edición), las tablas se rotulan con la etiqueta *Tabla* y su número en negrita arriba a la izquierda, seguido en la línea siguiente por el título en cursiva. Se utilizan únicamente líneas horizontales (`table.hline`), sin bordes verticales, y el cuerpo de la tabla emplea interlineado simple. La @tab:tratamientos ilustra este formato.

#figure(
  table(
    columns: 3,
    align: (left, center, center),
    table.hline(stroke: 1pt),
    table.header([*Grupos*], [*Tratamiento X*], [*Tratamiento Y*]),
    table.hline(stroke: 0.6pt),
    [1], [0,20], [0,80],
    [2], [0,17], [0,70],
    [3], [0,24], [0,75],
    [4], [0,68], [0,30],
    table.hline(stroke: 1pt),
  ),
  caption: [Efectos de los tratamientos X e Y en los cuatro grupos estudiados],
) <tab:tratamientos>
#apa-note[Valores ilustrativos elaborados para ejemplificar el formato de tablas sin bordes verticales según APA 7.ª edición.]

El código fuente para generar la @tab:tratamientos es el siguiente:

```typst
#figure(
  table(
    columns: 3,
    align: (left, center, center),
    table.hline(stroke: 1pt),
    table.header([*Grupos*], [*Tratamiento X*], [*Tratamiento Y*]),
    table.hline(stroke: 0.6pt),
    [1], [0,20], [0,80],
    [2], [0,17], [0,70],
    [3], [0,24], [0,75],
    [4], [0,68], [0,30],
    table.hline(stroke: 1pt),
  ),
  caption: [Efectos de los tratamientos X e Y en los cuatro grupos estudiados],
) <tab:tratamientos>
#apa-note[Texto de nota explicativa o atribución.]
```

=== Guía Corta sobre Figuras (Formato APA 7.ª Edición)

Las figuras deben almacenarse en la carpeta `Figuras/` en formato `svg`, `png`, `jpg` o `pdf`. De acuerdo con #acs("apa") 7.ª edición, el número de figura (en negrita) y el título descriptivo (en cursiva) se ubican *encima* de la imagen, alineados a la izquierda, mientras que la nota explicativa o atribución de derechos se coloca *debajo* mediante `#apa-note[...]`. Las figuras @fig:Scapigliata y @fig:diag muestran ejemplos de este formato.

#figure(
  image("../Figuras/scapigliata.jpg", width: 40%),
  caption: [La Scapigliata, pintura al óleo inconclusa de fines del Renacimiento],
) <fig:Scapigliata>
#apa-note[Obra de autoría debatida, atribuida por diversos historiadores a Leonardo da Vinci.]

#figure(
  image("../Figuras/papyrus_sofocles.jpg", width: 55%),
  caption: [Ichneutae, o Perseguidores sátiros],
) <fig:diag>
#apa-note[Fragmento del manuscrito del dramaturgo ateniense Sófocles conservado en el Museo Británico.]

=== Guía Corta sobre Algoritmos y Código Fuente

Para incluir código fuente desde un archivo externo en la carpeta `Codigo/`, Typst ofrece la función nativa `read` combinada con `raw` (con soporte completo para Unicode y UTF-8):

#raw(read("../Codigo/c.c"), lang: "c", block: true)

Cuando se requiere presentar pseudocódigo estructurado, la plantilla incorpora la función `#algoritmo(...)` sin dependencias externas:

#algoritmo(
  titulo: [Cómo escribir un algoritmo],
  datos: [$G = (X, U)$ de forma tal que $G^("tc")$ es un orden.],
  resultado: [Escriba aquí el resultado.],
  pasos: (
    [inicialización;],
    [*mientras* condición *hacer*],
    [#h(1.2em) instrucciones;],
    [#h(1.2em) *si* condición *entonces*],
    [#h(2.4em) instrucción1;],
    [#h(2.4em) instrucción2;],
    [#h(1.2em) *en otro caso*],
    [#h(2.4em) instrucción3;],
    [#h(1.2em) *fin*],
    [*fin*],
  ),
)

== Cómo Comenzar a Trabajar con la Plantilla

Para comenzar a redactar la tesina, se recomienda revisar la estructura de directorios y completar los metadatos en `Preliminares/`, siguiendo las indicaciones de la sección #link(<CargaArchivo>)[_Carga de Datos en Preliminares/_] y las convenciones descritas en #link(<Convenciones>)[_Características y Convenciones APA 7.ª Edición_].

=== Origen de la Plantilla

Esta plantilla en Typst replica fielmente la versión en LaTeX de la Tesina de Licenciatura en Sistemas de la Universidad Nacional de General Sarmiento, adaptada a las Normas #acs("apa") (7.ª edición), la cual tiene como antecedente histórico las plantillas de tesis en LaTeX de Sunil Patel y Steve R. Gunn (Universidad de Southampton).

== Contenido de la Plantilla

=== Carpetas

- *Preliminares*: reúne todos los archivos que el estudiante personaliza antes del desarrollo de los capítulos (`datos_particulares.typ`, `acronimos.typ`, `cita.typ`, `resumen.typ`, `agradecimientos.typ` y `dedicatoria.typ`), permitiendo mantener `tesina.typ` y `plantilla.typ` prácticamente inmutables.
- *Capitulos*: contiene los archivos `.typ` individuales de cada capítulo del cuerpo principal (`cap1.typ` a `cap4.typ`).
- *Apendices*: almacena cada apéndice en su propio archivo `.typ` (por ejemplo, `ap1.typ`).
- *Figuras*: reúne el isologotipo institucional y las figuras del documento.
- *Referencias*: contiene la base de datos bibliográfica `tesina.bib` en formato BibTeX/BibLaTeX, compatible de forma nativa con Typst.
- *Codigo*: agrupa los archivos de código fuente incluidos mediante `read(...)`.

=== Archivos Principales

El archivo `plantilla.typ` concentra todas las reglas tipográficas y funciones auxiliares #acs("apa") 7.ª edición, mientras que `tesina.typ` ensambla las secciones preliminares, los capítulos, las referencias y los apéndices. A diferencia de LaTeX, Typst no genera archivos auxiliares intermedios (`.aux`, `.bcf`, `.bbl`, `.toc`, `.log`).

== Carga de Datos en Preliminares/ <CargaArchivo>

Para personalizar la plantilla sin alterar `tesina.typ` ni `plantilla.typ`, el estudiante debe completar los archivos ubicados en la carpeta `Preliminares/`:

- `datos_particulares.typ`: título de la tesina, grado académico, autores, correos electrónicos, grupo de investigación o laboratorio, directores o supervisores, fecha y palabras clave del resumen.
- `acronimos.typ`: declaración de abreviaciones y términos del glosario; por ejemplo, #acs("id") (`#acs("id")`) corresponde a #acl("id") (`#acl("id")`), y el símbolo #acs("angelsperarea") (`#acs("angelsperarea")`) se incorpora automáticamente al Glosario.
- `cita.typ`, `resumen.typ`, `agradecimientos.typ` y `dedicatoria.typ`: textos correspondientes a las páginas preliminares de la monografía.

== Compilación y Referencias

A diferencia del ciclo multipasada de LaTeX + Biber, Typst resuelve automáticamente las referencias cruzadas, los índices, los acrónimos y la bibliografía #acs("apa") 7.ª edición en una única invocación:

```bash
cd typts
typst compile tesina.typ build/tesina.pdf
```

Durante la escritura puede utilizarse `typst watch tesina.typ build/tesina.pdf` para recompilar el PDF automáticamente ante cada guardado. También es compatible con Visual Studio Code (extensión _Tinymist Typst_) y con la plataforma en línea #link("https://typst.app/")[Typst Web App].
