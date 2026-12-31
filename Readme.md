# Plantilla de Tesina de Licenciatura en Sistemas — UNGS (Normas APA 7.ª edición)

El presente repositorio contiene una plantilla disponible en **LaTeX** y en **Typst**, destinada a la confección y presentación de la monografía correspondiente a la **Tesina de Licenciatura en Sistemas** del [Instituto de Industria (IDEI)](https://www.ungs.edu.ar/idei/idei) de la [Universidad Nacional de General Sarmiento (UNGS)](https://www.ungs.edu.ar), adaptada al estándar de las **Normas APA (7.ª edición)**.

El propósito de esta plantilla consiste en facilitar la redacción del documento de tesis mediante la estandarización del formato editorial, la jerarquía de títulos, la generación automática de índices y la gestión de citas y referencias bibliográficas bajo el sistema Autor-Fecha, preservando la portada institucional y la coherencia formal a lo largo de toda la obra.

- **Repositorio:** [github.com/ijourdan/Plantilla_TL](https://github.com/ijourdan/Plantilla_TL)
- **Documento compilado de referencia en LaTeX (PDF):** [latex/build/tesina.pdf](latex/build/tesina.pdf)
- **Documento compilado de referencia en Typst (PDF):** [typts/build/tesina.pdf](typts/build/tesina.pdf)

> El archivo PDF incluido en el repositorio cumple simultáneamente la función de ejemplo de salida y de guía metodológica y técnica: el primer capítulo (*Introducción*) y el último (*Conclusiones*) ilustran la coherencia autosuficiente esperada entre el inicio y el cierre de una monografía; el segundo expone lineamientos generales sobre la estructura y las convenciones formales APA (7.ª edición); y el tercero presenta una introducción a LaTeX o Typts, según el caso, junto con ejemplos de composición de ecuaciones, tablas, figuras, algoritmos, listados de código y referencias bibliográficas.

---

## Estructura del repositorio

```text
.
├── Readme.md
├── latex/                         # Versión en LaTeX (pdfLaTeX + Biber)
│   ├── tesina.tex                 # Documento maestro APA 7 (prácticamente inmutable)
│   ├── Preliminares/
│   │   ├── datos_particulares.tex # Título, autores, correos, grado, supervisores, grupo y palabras clave
│   │   ├── acronimos.tex          # Declaración de abreviaciones y glosario (paquete acro)
│   │   ├── cita.tex               # Epígrafe o cita inicial
│   │   ├── resumen.tex            # Resumen (150–250 palabras, un párrafo sin sangría)
│   │   ├── agradecimientos.tex    # Agradecimientos
│   │   └── dedicatoria.tex        # Dedicatoria
│   ├── Capitulos/                 # Capítulos de ejemplo/guía (cap1–cap4)
│   ├── Apendices/                 # Apéndice de ejemplo (ap1.tex)
│   ├── Figuras/                   # Isologotipo institucional (ungs.png) y figuras ilustrativas
│   ├── Codigo/                    # Archivos de código fuente incluidos mediante listings (c.c)
│   ├── Referencias/               # Base de datos bibliográfica en formato BibLaTeX/BibTeX (tesina.bib)
│   └── build/
│       └── tesina.pdf             # Documento PDF compilado de referencia
└── typts/                         # Versión equivalente en Typst (sin dependencias externas)
    ├── tesina.typ                 # Documento maestro (prácticamente inmutable)
    ├── plantilla.typ              # Motor tipográfico APA 7, portada UNGS y funciones auxiliares
    ├── Preliminares/              # datos_particulares.typ, acronimos.typ, cita.typ, resumen.typ, agradecimientos.typ, dedicatoria.typ
    ├── Capitulos/                 # Capítulos de ejemplo/guía (cap1.typ–cap4.typ)
    ├── Apendices/                 # Apéndice de ejemplo (ap1.typ)
    ├── Figuras/                   # Isologotipo institucional y figuras ilustrativas
    ├── Codigo/                    # Archivos de código fuente (c.c)
    ├── Referencias/               # Base de datos bibliográfica BibTeX (tesina.bib)
    └── build/
        └── tesina.pdf             # Documento PDF compilado de referencia
```

### Componentes configurados (Normas APA 7.ª edición)

- **Portada y secciones preliminares** (numeración romana): portada institucional (UNGS / IDEI), cita opcional, resumen en un párrafo sin sangría con *Palabras clave*, agradecimientos, lista de abreviaciones, glosario, índice de figuras, índice de tablas, índice general y dedicatoria.
- **Formato de página y párrafos**: papel **Tamaño Carta** (`letterpaper`, 21,59 × 27,94 cm), márgenes de **2,54 cm (1 pulgada)** en los cuatro lados, tipografía **Computer Modern 10 pt** (con opción comentada para Times New Roman 12 pt mediante `newtxtext`/`newtxmath`), **interlineado doble**, **alineación a la izquierda** sin división silábica automática y **sangría de primera línea de 1,27 cm (0,5 in)**.
- **Encabezados y numeración**: número de página en la esquina superior derecha sin línea divisoria (con opción comentada para título abreviado / *running head*).
- **Jerarquía de títulos**: cinco niveles de títulos APA 7 sin numeración y en el mismo tamaño de fuente que el cuerpo del texto (`titlesec`).
- **Tablas y figuras**: rotulación en español (**Tabla 1**, **Figura 1**) en negrita arriba a la izquierda, título en cursiva en la línea siguiente, bordes estrictamente horizontales (`booktabs`), comando `\apanote{...}` para notas al pie de tablas y figuras, y numeración alfanumérica en apéndices (**Tabla A1**, **Figura A1**).
- **Citas y referencias**: sistema **Autor-Fecha** de APA 7.ª edición en español mediante `biblatex` (`style=apa`) y `biber`, con citas parentéticas (`\parencite`), narrativas (`\textcite`), entorno `apaquote` para citas textuales extensas (> 40 palabras), sangría francesa de 1,27 cm en la lista de **Referencias** y ubicación de **Apéndices** con posterioridad a las referencias.
- **Paquetes científicos y técnicos**: composición matemática (`amsmath`, `amssymb`, `mathtools`), algoritmos (`algorithm2e`), listados de código fuente con soporte UTF-8 en español (`listings`), gráficos vectoriales (`tikz`) y enlaces con corte automático de URL/DOI (`xurl`, `hyperref`).

---

## Compatibilidad y entornos de compilación

### Versión LaTeX (`latex/`)

La plantilla en LaTeX ha sido diseñada para operar con las distribuciones **[TeX Live](https://www.tug.org/texlive/)** y **[MiKTeX](https://miktex.org/)**.

- **Entorno de compilación verificado:** `pdfLaTeX` (`pdfTeX 3.141592653-2.6-1.40.29`, **TeX Live 2026**) y **Biber 2.21** (`biblatex-apa`).
- **Edición fuera de línea:** se recomienda el uso de [TeXstudio](https://www.texstudio.org/) o Visual Studio Code (con la extensión *LaTeX Workshop*), configurando **Biber** como motor bibliográfico predeterminado.
- **Edición en línea:** compatible con la plataforma [Overleaf](https://www.overleaf.com/), que detecta automáticamente `biblatex` y `biber`.

### Versión Typst (`typts/`)

La plantilla en Typst no requiere paquetes externos y utiliza el soporte nativo del compilador para bibliografía APA 7.ª edición sobre archivos `.bib`.

- **Entorno de compilación verificado:** **[Typst](https://typst.app/) 0.15.1** con tipografía `New Computer Modern` (y opción comentada para `Times New Roman` 12 pt).
- **Edición fuera de línea:** CLI de `typst` (`typst compile` / `typst watch`) o Visual Studio Code con la extensión *Tinymist Typst*.
- **Edición en línea:** compatible con [Typst Web App](https://typst.app/).

### Consideraciones técnicas

- **Motor bibliográfico (`biber`):** la plantilla utiliza `biblatex` con `backend=biber` y `style=apa` para dar soporte completo a la 7.ª edición de las Normas APA en español. No debe compilarse con el ejecutable clásico `bibtex`.
- **Acrónimos y glosario (`acro`):** la gestión de la Lista de Abreviaciones y del Glosario se realiza mediante el paquete [`acro`](https://github.com/cgnieder/acro/). Pueden presentarse diferencias menores entre versiones antiguas y recientes de distribuciones TeX.
- **Actualización de referencias:** en caso de que las modificaciones introducidas en `latex/Referencias/tesina.bib` no se reflejen tras la compilación, se debe eliminar el archivo auxiliar `.bbl` y ejecutar nuevamente la secuencia completa (`pdflatex` → `biber` → `pdflatex` → `pdflatex`).

---

## Procedimiento de utilización

1. Obtener una copia local del repositorio:
   ```bash
   git clone https://github.com/ijourdan/Plantilla_TL.git
   ```
2. Completar los archivos ubicados en `latex/Preliminares/` sin necesidad de modificar el núcleo de `latex/tesina.tex`:
   - `datos_particulares.tex`: título, grado académico, autores, direcciones de correo electrónico, grupo de investigación o laboratorio, directores o supervisores y palabras clave.
   - `acronimos.tex`: abreviaciones y términos del glosario.
   - `cita.tex`, `resumen.tex`, `agradecimientos.tex` y `dedicatoria.tex`: textos de las secciones preliminares.
3. Sustituir los capítulos de ejemplo contenidos en `latex/Capitulos/` por el contenido propio de la tesina, incorporando o habilitando capítulos y apéndices adicionales en `latex/tesina.tex` únicamente cuando la estructura lo requiera.
4. Incorporar las figuras en `latex/Figuras/` y las entradas bibliográficas en `latex/Referencias/tesina.bib`.
5. Compilar el documento según la versión seleccionada:
   - **En LaTeX:**
     ```bash
     cd latex
     pdflatex -output-directory=build tesina.tex
     biber --output-directory=build tesina
     pdflatex -output-directory=build tesina.tex
     pdflatex -output-directory=build tesina.tex
     ```
   - **En Typst** (una única compilación resuelve índices, acrónimos y referencias APA 7):
     ```bash
     cd typts
     typst compile tesina.typ build/tesina.pdf
     ```

### Justificación de las pasadas sucesivas de compilación

La ejecución de `pdflatex` en dos oportunidades posteriores a `biber` responde al mecanismo incremental con el que LaTeX resuelve las referencias bibliográficas, los índices y la paginación:

1. **Primera ejecución de `pdflatex`:** procesa los archivos fuente `.tex` y registra las claves citadas en el archivo auxiliar `.bcf`, sin disponer aún de la bibliografía formateada.
2. **Ejecución de `biber`:** lee el archivo `.bcf` junto con `Referencias/tesina.bib`, ordena y formatea las entradas conforme a APA (7.ª edición) y genera el archivo `.bbl`.
3. **Segunda ejecución de `pdflatex`:** incorpora el archivo `.bbl` para reemplazar las citas en el cuerpo del texto e imprimir la sección **Referencias**. Al añadirse contenido y páginas nuevas, la paginación de las secciones posteriores (por ejemplo, los *Apéndices*) puede desplazarse, actualizándose los números de página definitivos en los archivos auxiliares (`.aux`, `.toc`, `.lof`, `.lot`).
4. **Tercera ejecución de `pdflatex`:** relee los archivos auxiliares ya estabilizados para garantizar que el Índice General, el Índice de Tablas, el Índice de Figuras, la Lista de Abreviaciones, el Glosario y todas las referencias cruzadas coincidan exactamente con la paginación final del documento PDF.

Cuando se utiliza una herramienta automatizada como `latexmk` (por ejemplo, desde Visual Studio Code con *LaTeX Workshop* o en Overleaf), el compilador detecta automáticamente los cambios en los archivos auxiliares y ejecuta las pasadas necesarias hasta alcanzar la convergencia.

---

## Origen y atribuciones

- Plantilla adaptada para la presentación de la Tesina de Licenciatura en Sistemas de la Universidad Nacional de General Sarmiento (UNGS), originalmente distribuida en el campus virtual institucional en formatos `tar.gz` y `zip`, y actualizada al estándar de las Normas APA (7.ª edición).
- Basada en la plantilla de tesis en LaTeX elaborada por [Sunil Patel](http://www.sunilpatel.co.uk/thesis-template), la cual deriva a su vez del archivo de clase `ecsthesis.cls` desarrollado por [Steve R. Gunn](http://www.ecs.soton.ac.uk/~srg/softwaretools/document/templates/) en el Departamento de Electrónica y Ciencias de la Computación de la Universidad de Southampton.
