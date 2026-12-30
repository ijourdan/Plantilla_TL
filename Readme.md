# Plantilla de Tesina de Licenciatura en Sistemas — UNGS

El presente repositorio contiene una plantilla desarrollada en **LaTeX** destinada a la confección y presentación de la monografía correspondiente a la **Tesina de Licenciatura en Sistemas** del [Instituto de Industria (IDEI)](https://www.ungs.edu.ar/idei/idei) de la [Universidad Nacional de General Sarmiento (UNGS)](https://www.ungs.edu.ar).

El propósito de esta plantilla consiste en facilitar la redacción del documento de tesis mediante la estandarización de las pautas de formato, la generación automática de índices y la gestión estructurada de referencias bibliográficas, preservando la coherencia tipográfica y formal a lo largo de toda la obra.

- **Repositorio:** [github.com/ijourdan/Plantilla_TL](https://github.com/ijourdan/Plantilla_TL)
- **Documento compilado de referencia (PDF):** [latex/build/tesina.pdf](latex/build/tesina.pdf)

> El archivo PDF incluido en el repositorio cumple simultáneamente la función de ejemplo de salida y de guía metodológica y técnica: el Capítulo 2 expone lineamientos generales sobre la estructura y las convenciones formales de una tesina de grado, mientras que el Capítulo 3 presenta una introducción a LaTeX junto con ejemplos de composición de ecuaciones, cuadros, figuras, algoritmos, listados de código y referencias bibliográficas.

---

## Estructura del repositorio

```text
.
├── Readme.md
└── latex/
    ├── tesina.tex          # Documento principal (portada, preámbulo, índices, capítulos y bibliografía)
    ├── Capitulos/          # Resumen (resumen.tex) y capítulos de ejemplo/tutorial (cap1–cap3)
    ├── Apendices/          # Anexo de ejemplo (ap1.tex)
    ├── Figuras/            # Isologotipo institucional (ungs.png) y figuras ilustrativas
    ├── Codigo/             # Archivos de código fuente incluidos mediante listings (c.c)
    ├── Referencias/        # Base de datos bibliográfica en formato BibTeX (tesina.bib)
    └── build/
        └── tesina.pdf      # Documento PDF compilado de referencia
```

### Componentes configurados

- **Secciones preliminares** (numeración romana): portada institucional (UNGS / IDEI), cita opcional, resumen, agradecimientos, lista de abreviaciones, glosario, índice de figuras, índice de cuadros, índice general y dedicatoria.
- **Cuerpo principal, anexos y bibliografía** (numeración arábiga): organización modular por capítulos, sección de `Anexos` y bibliografía administrada mediante **BibTeX** (estilo `plain`).
- **Configuración de página**: formato **A4** con localización en idioma español (`babel`), dispuesto por defecto para impresión a simple faz, con opción documentada para impresión a doble faz (`twoside`) y ajuste de interlineado (`setspace`).
- **Paquetes científicos y técnicos**: composición matemática (`amsmath`, `amssymb`, `mathtools`), inserción de figuras y leyendas laterales (`graphicx`, `caption`, `sidecap`), algoritmos y pseudocódigo (`algorithm2e`), listados de código fuente (`listings`), gráficos vectoriales (`tikz`), encabezados (`fancyhdr`) y enlaces internos y externos (`hyperref`).

---

## Compatibilidad y entorno de compilación

La plantilla ha sido diseñada para operar con las distribuciones **[TeX Live](https://www.tug.org/texlive/)** y **[MiKTeX](https://miktex.org/)**.

- **Entorno de compilación verificado:** `pdfLaTeX` (`pdfTeX 3.141592653-2.6-1.40.29`, **TeX Live 2026**) y **BibTeX**.
- **Edición fuera de línea:** se recomienda el uso de [TeXstudio](https://www.texstudio.org/), siendo igualmente compatible con otros entornos de edición como Visual Studio Code (con la extensión *LaTeX Workshop*).
- **Edición en línea:** la plantilla ha sido verificada en la plataforma [Overleaf](https://www.overleaf.com/).

### Consideraciones técnicas

- **Acrónimos y glosario (`acro`):** la gestión de la Lista de Abreviaciones y del Glosario se realiza mediante el paquete [`acro`](https://github.com/cgnieder/acro/). Pueden presentarse incompatibilidades menores entre distintas versiones de compiladores y distribuciones de TeX debido al versionado de dicho paquete.
- **Listados de código (`listings`):** el paquete `listings` presenta limitaciones conocidas en el manejo de codificación Unicode (caracteres acentuados o símbolos extendidos dentro de archivos de código fuente).
- **Actualización de bibliografía (`BibTeX`):** en caso de que las modificaciones introducidas en `latex/Referencias/tesina.bib` no se reflejen tras la compilación, se debe eliminar el archivo auxiliar `.bbl` y ejecutar nuevamente la secuencia completa de compilación (`pdflatex` → `bibtex` → `pdflatex` → `pdflatex`).

---

## Procedimiento de utilización

1. Obtener una copia local del repositorio:
   ```bash
   git clone https://github.com/ijourdan/Plantilla_TL.git
   ```
2. Editar el archivo `latex/tesina.tex` y completar los campos correspondientes al bloque **`DATOS DE PORTADA`** (título, grado académico, autores, direcciones de correo electrónico, grupo de investigación o laboratorio, y directores o supervisores).
3. Declarar las abreviaciones y términos del glosario en el bloque **`DECLARACIÓN DE ACRÓNIMOS Y GLOSARIO`** del preámbulo de `latex/tesina.tex`.
4. Redactar el resumen en `latex/Capitulos/resumen.tex` y sustituir los capítulos de ejemplo contenidos en `latex/Capitulos/` por el contenido propio de la tesina, incorporando o habilitando los capítulos y anexos adicionales según corresponda.
5. Incorporar las figuras en `latex/Figuras/` y las entradas bibliográficas en `latex/Referencias/tesina.bib`.
6. Compilar `latex/tesina.tex` mediante **pdfLaTeX** y **BibTeX** para generar el documento PDF final.

---

## Origen y atribuciones

- Plantilla adaptada para la presentación de la Tesina de Licenciatura en Sistemas de la Universidad Nacional de General Sarmiento (UNGS), originalmente distribuida en el campus virtual institucional en formatos `tar.gz` y `zip`.
- Basada en la plantilla de tesis en LaTeX elaborada por [Sunil Patel](http://www.sunilpatel.co.uk/thesis-template), la cual deriva a su vez del archivo de clase `ecsthesis.cls` desarrollado por [Steve R. Gunn](http://www.ecs.soton.ac.uk/~srg/softwaretools/document/templates/) en el Departamento de Electrónica y Ciencias de la Computación de la Universidad de Southampton.
