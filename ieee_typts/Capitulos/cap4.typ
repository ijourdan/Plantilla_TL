#import "../plantilla.typ": acs

= Conclusiones <Cap_Conclusiones>

Esta plantilla-guía en Typst fue concebida con el objetivo general de estandarizar la presentación formal de la Tesina de Licenciatura en Sistemas de la Universidad Nacional de General Sarmiento bajo el estándar #acs("ieee"), ofreciendo un formato técnico acorde a las disciplinas de ingeniería y ciencias de la computación.

En correspondencia directa con los tres objetivos específicos formulados en la @Capitulo_1 (_Introducción_), el diseño alcanzado aporta las siguientes respuestas concretas:

- *Separación entre configuración y contenido*: la arquitectura modular basada en `plantilla.typ`, `tesina.typ` y `Preliminares/` (datos de portada, acrónimos, cita, resumen, agradecimientos y dedicatoria), junto con `Capitulos/`, `Apendices/` y `Referencias/`, permite mantener el núcleo de formato prácticamente inmutable, minimizando errores y facilitando futuras actualizaciones.
- *Rigor metodológico y coherencia estructural*: el documento establece pautas claras para las secciones preliminares, el cuerpo principal, los apéndices y las referencias, enfatizando la correspondencia estrecha que debe existir entre la introducción y las conclusiones como unidad de lectura autosuficiente.
- *Soporte integral del estándar #acs("ieee") en Typst*: la plantilla deja operativos de forma predeterminada el tamaño Carta en una columna, márgenes de 2,54 cm, tipografía New Computer Modern de 11 puntos, texto justificado con interlineado de 1,5 líneas, numeración arábiga jerárquica, formato #acs("ieee") de tablas (título superior centrado) y figuras (*Fig. X.* inferior), y citas numéricas ordenadas por aparición de forma nativa en una única compilación.

Como recomendación final para iniciar la redacción de la tesina propia, se sugiere comenzar completando los archivos de `Preliminares/`, definir el índice tentativo de capítulos junto con el director o supervisor y sustituir progresivamente el contenido instructivo de `Capitulos/` por el desarrollo original del trabajo. Al concluir la redacción, resulta aconsejable releer en conjunto el primer y el último capítulo para verificar que ambos conformen, por sí solos, una síntesis fiel, coherente y completa de la investigación realizada.
