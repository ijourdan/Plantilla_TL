# Plantillas de Tesina de Licenciatura en Sistemas — UNGS (APA 7.ª edición e IEEE)

El presente repositorio reúne cuatro plantillas equivalentes —disponibles en **LaTeX** y en **Typst**, bajo las **Normas APA (7.ª edición)** y bajo el **estándar IEEE**— destinadas a la confección y presentación de la monografía correspondiente a la **Tesina de Licenciatura en Sistemas** del [Instituto de Industria (IDEI)](https://www.ungs.edu.ar/idei/idei) de la [Universidad Nacional de General Sarmiento (UNGS)](https://www.ungs.edu.ar).

El propósito de estas plantillas consiste en facilitar la redacción del documento de tesis mediante la estandarización del formato editorial, la jerarquía de títulos, la generación automática de índices y la gestión de citas y referencias bibliográficas, preservando la portada institucional y la coherencia formal a lo largo de toda la obra.

- **Repositorio:** [github.com/ijourdan/Plantilla_TL](https://github.com/ijourdan/Plantilla_TL)
- **APA 7.ª edición — LaTeX (PDF):** [latex/build/tesina.pdf](latex/build/tesina.pdf)
- **APA 7.ª edición — Typst (PDF):** [typts/build/tesina.pdf](typts/build/tesina.pdf)
- **Estándar IEEE — LaTeX (PDF):** [ieee_latex/build/tesina.pdf](ieee_latex/build/tesina.pdf)
- **Estándar IEEE — Typst (PDF):** [ieee_typts/build/tesina.pdf](ieee_typts/build/tesina.pdf)

> Cada archivo PDF incluido en el repositorio cumple simultáneamente la función de ejemplo de salida y de guía metodológica y técnica: el primer capítulo (*Introducción*) y el último (*Conclusiones*) ilustran la coherencia autosuficiente esperada entre el inicio y el cierre de una monografía; el segundo expone lineamientos generales sobre la estructura y las convenciones formales del estándar correspondiente (APA 7.ª edición o IEEE); y el tercero presenta una introducción a LaTeX o Typst, según el caso, junto con ejemplos de composición de ecuaciones, tablas, figuras, algoritmos, listados de código y referencias bibliográficas.

---

## Comparación de estándares disponibles

| Característica | Normas APA 7.ª edición (`latex/`, `typts/`) | Estándar IEEE (`ieee_latex/`, `ieee_typts/`) |
| :--- | :--- | :--- |
| **Tamaño de papel y márgenes** | Tamaño Carta, márgenes de 2,54 cm (1 in) | Tamaño Carta, márgenes de 2,54 cm (1 in) |
| **Disposición y alineación** | 1 columna, alineado a la izquierda sin guiones | 1 columna, texto justificado con división silábica |
| **Tipografía e interlineado** | Computer Modern 10 pt, interlineado doble | New Computer Modern 11 pt, interlineado 1,5 |
| **Títulos y subtítulos** | 5 niveles APA sin numeración | Numeración arábiga jerárquica (`1.`, `1.1.`, `1.1.1.`) |
| **Tablas** | Rótulo **Tabla 1** + título en cursiva arriba a la izquierda | Rótulo **TABLA 1** + título en versalitas arriba centrado |
| **Figuras** | Rótulo **Figura 1** + título en cursiva **encima** + *Nota.* debajo | Leyenda **Fig. 1.** ubicada **debajo** de la imagen |
| **Citas y referencias** | Autor-Fecha (`(Autor, 2020)`), orden alfabético | Numérico entre corchetes (`[1]`), orden de aparición |
| **Orden final** | Referencias → Apéndices (`Tabla A1`) | Apéndices (`TABLA A.1`) → Referencias |

---

## Estructura del repositorio

Las cuatro plantillas comparten la misma arquitectura modular, manteniendo los archivos maestros (`tesina.tex`, `tesina.typ` y `plantilla.typ`) prácticamente inmutables:

```text
.
├── Readme.md
├── latex/                         # Normas APA 7.ª edición en LaTeX (pdfLaTeX + Biber)
│   ├── tesina.tex                 # Documento maestro APA 7
│   ├── Preliminares/              # datos_particulares.tex, acronimos.tex, cita.tex, resumen.tex, agradecimientos.tex, dedicatoria.tex
│   ├── Capitulos/                 # Capítulos de ejemplo/guía (cap1.tex–cap4.tex)
│   ├── Apendices/                 # Apéndice de ejemplo (ap1.tex)
│   ├── Figuras/                   # Isologotipo institucional (ungs.png) y figuras ilustrativas
│   ├── Codigo/                    # Archivos de código fuente (c.c)
│   ├── Referencias/               # Base de datos bibliográfica BibLaTeX/BibTeX (tesina.bib)
│   └── build/tesina.pdf           # PDF compilado de referencia
├── typts/                         # Normas APA 7.ª edición en Typst (sin dependencias externas)
│   ├── tesina.typ                 # Documento maestro APA 7
│   ├── plantilla.typ              # Motor tipográfico APA 7, portada UNGS y utilidades
│   ├── Preliminares/              # datos_particulares.typ, acronimos.typ, cita.typ, resumen.typ, agradecimientos.typ, dedicatoria.typ
│   ├── Capitulos/                 # cap1.typ–cap4.typ
│   ├── Apendices/                 # ap1.typ
│   ├── Figuras/, Codigo/, Referencias/
│   └── build/tesina.pdf           # PDF compilado de referencia
├── ieee_latex/                    # Estándar IEEE en LaTeX (pdfLaTeX + Biber)
│   ├── tesina.tex                 # Documento maestro IEEE (newtxtext/newtxmath + biblatex style=ieee)
│   ├── Preliminares/, Capitulos/, Apendices/, Figuras/, Codigo/, Referencias/
│   └── build/tesina.pdf           # PDF compilado de referencia
└── ieee_typts/                    # Estándar IEEE en Typst (sin dependencias externas)
    ├── tesina.typ                 # Documento maestro IEEE
    ├── plantilla.typ              # Motor tipográfico IEEE, portada UNGS y utilidades
    ├── Preliminares/, Capitulos/, Apendices/, Figuras/, Codigo/, Referencias/
    └── build/tesina.pdf           # PDF compilado de referencia
```

---

## Compatibilidad y entornos de compilación

### Versiones en LaTeX (`latex/` e `ieee_latex/`)

Las plantillas en LaTeX han sido diseñadas para operar con las distribuciones **[TeX Live](https://www.tug.org/texlive/)** y **[MiKTeX](https://miktex.org/)**.

- **Entorno de compilación verificado:** `pdfLaTeX` (`pdfTeX 3.141592653-2.6-1.40.29`, **TeX Live 2026**) y **Biber 2.21** (`biblatex-apa` y `biblatex-ieee`).
- **Edición fuera de línea:** se recomienda el uso de [TeXstudio](https://www.texstudio.org/) o Visual Studio Code (con la extensión *LaTeX Workshop*), configurando **Biber** como motor bibliográfico predeterminado.
- **Edición en línea:** compatibles con la plataforma [Overleaf](https://www.overleaf.com/), que detecta automáticamente `biblatex` y `biber`.

### Versiones en Typst (`typts/` e `ieee_typts/`)

Las plantillas en Typst no requieren paquetes externos y utilizan el soporte nativo del compilador para bibliografía APA 7.ª edición e IEEE directamente sobre archivos `.bib`.

- **Entorno de compilación verificado:** **[Typst](https://typst.app/) 0.15.1** con tipografías `New Computer Modern` (APA 7) y (IEEE).
- **Edición fuera de línea:** CLI de `typst` (`typst compile` / `typst watch`) o Visual Studio Code con la extensión *Tinymist Typst*.
- **Edición en línea:** compatibles con [Typst Web App](https://typst.app/).

### Consideraciones técnicas

- **Motor bibliográfico en LaTeX (`biber`):** ambas versiones en LaTeX emplean `biblatex` con `backend=biber` (`style=apa` en `latex/` y `style=ieee` en `ieee_latex/`). No deben compilarse con el ejecutable clásico `bibtex`.
- **Acrónimos y glosario (`acro` en LaTeX):** pueden presentarse diferencias menores entre versiones antiguas y recientes de distribuciones TeX; en las versiones en Typst los acrónimos y el glosario se gestionan de forma nativa sin paquetes externos.
- **Actualización de referencias en LaTeX:** en caso de que las modificaciones introducidas en `Referencias/tesina.bib` no se reflejen tras la compilación, se debe eliminar el archivo auxiliar `.bbl` y ejecutar nuevamente la secuencia completa (`pdflatex` → `biber` → `pdflatex` → `pdflatex`).

---

## Procedimiento de utilización

1. Obtener una copia local del repositorio y seleccionar el directorio correspondiente al estándar y herramienta elegidos (`latex/`, `typts/`, `ieee_latex/` o `ieee_typts/`):
   ```bash
   git clone https://github.com/ijourdan/Plantilla_TL.git
   ```
2. Completar los archivos ubicados en `Preliminares/` sin necesidad de modificar el archivo maestro:
   - `datos_particulares`: título, grado académico, autores, direcciones de correo electrónico, grupo de investigación o laboratorio, directores o supervisores y palabras clave.
   - `acronimos`: abreviaciones y términos del glosario.
   - `cita`, `resumen`, `agradecimientos` y `dedicatoria`: textos de las secciones preliminares.
3. Sustituir los capítulos de ejemplo contenidos en `Capitulos/` por el contenido propio de la tesina, incorporando capítulos o apéndices adicionales en `tesina.tex` / `tesina.typ` únicamente cuando la estructura lo requiera.
4. Incorporar las figuras en `Figuras/` y las entradas bibliográficas en `Referencias/tesina.bib`.
5. Compilar el documento según la herramienta seleccionada:
   - **En LaTeX** (`latex/` o `ieee_latex/`):
     ```bash
     pdflatex -output-directory=build tesina.tex
     biber --output-directory=build tesina
     pdflatex -output-directory=build tesina.tex
     pdflatex -output-directory=build tesina.tex
     ```
   - **En Typst** (`typts/` o `ieee_typts/` — una única compilación resuelve índices, acrónimos y referencias):
     ```bash
     typst compile tesina.typ build/tesina.pdf
     ```

### Justificación de las pasadas sucesivas de compilación en LaTeX

La ejecución de `pdflatex` en dos oportunidades posteriores a `biber` responde al mecanismo incremental con el que LaTeX resuelve las referencias bibliográficas, los índices y la paginación:

1. **Primera ejecución de `pdflatex`:** procesa los archivos fuente `.tex` y registra las claves citadas en el archivo auxiliar `.bcf`, sin disponer aún de la bibliografía formateada.
2. **Ejecución de `biber`:** lee el archivo `.bcf` junto con `Referencias/tesina.bib`, ordena y formatea las entradas conforme al estándar configurado (APA 7.ª edición o IEEE) y genera el archivo `.bbl`.
3. **Segunda ejecución de `pdflatex`:** incorpora el archivo `.bbl` para reemplazar las citas en el cuerpo del texto e imprimir la sección **Referencias**. Al añadirse contenido y páginas nuevas, la paginación puede desplazarse, actualizándose los números de página definitivos en los archivos auxiliares (`.aux`, `.toc`, `.lof`, `.lot`).
4. **Tercera ejecución de `pdflatex`:** relee los archivos auxiliares ya estabilizados para garantizar que todos los índices, acrónimos y referencias cruzadas coincidan exactamente con la paginación final del documento PDF.

Cuando se utiliza una herramienta automatizada como `latexmk` (por ejemplo, desde Visual Studio Code con *LaTeX Workshop* o en Overleaf), el compilador detecta automáticamente los cambios en los archivos auxiliares y ejecuta las pasadas necesarias hasta alcanzar la convergencia.

---

## Origen y atribuciones

- Plantillas adaptadas para la presentación de la Tesina de Licenciatura en Sistemas de la Universidad Nacional de General Sarmiento (UNGS), originalmente distribuidas en el campus virtual institucional en formatos `tar.gz` y `zip`, y actualizadas a los estándares de las Normas APA (7.ª edición) e IEEE en LaTeX y Typst.
- Basadas en la plantilla de tesis en LaTeX elaborada por [Sunil Patel](http://www.sunilpatel.co.uk/thesis-template), la cual deriva a su vez del archivo de clase `ecsthesis.cls` desarrollado por [Steve R. Gunn](http://www.ecs.soton.ac.uk/~srg/softwaretools/document/templates/) en el Departamento de Electrónica y Ciencias de la Computación de la Universidad de Southampton.
