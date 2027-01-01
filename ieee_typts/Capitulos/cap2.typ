#import "../plantilla.typ": ac, acs

= Confección del Documento de Tesis <Capitulo_2>

== Primeras Consideraciones

Se denomina *tesina* a una tesis de grado realizada en un lapso acotado, estimado en un año. Aunque sus resultados suelen ser más delimitados que los de una tesis de maestría o doctorado, constituyen igualmente un aporte riguroso de investigación o desarrollo tecnológico. En lo sucesivo, los términos tesina y tesis se emplean de manera equivalente para referirse a un trabajo monográfico de grado.

La tesis es el documento resultante del trabajo de investigación y desarrollo del estudiante; por ello, su contenido y organización interna admiten variaciones según la disciplina y el objeto de estudio. No obstante, todo escrito académico debe ajustarse a convenciones estructurales y formales consistentes @melendrez2006como.

== Estructura de una Tesis <Estructura>

=== Fase Inicial

En su forma general, una tesina comparte la organización de un libro técnico y comprende una serie de secciones preliminares:

- *Portada*: contiene el título, los datos de autoría, la afiliación institucional, el director o supervisor y la fecha de presentación.
- *Cita*: página destinada a incluir un epígrafe o fuente de inspiración.
- *Resumen*: síntesis del trabajo redactada en un único párrafo conciso (150 a 250 palabras), seguida de las palabras clave (_Index Terms_). Debe reflejar objetivos, metodología, resultados principales y conclusiones.
- *Agradecimientos*: página destinada a los reconocimientos personales e institucionales.
- *Índices*: comprenden la Lista de Abreviaciones, el Glosario, el Índice de Figuras, el Índice de Tablas y el Índice General.
- *Dedicatoria*: página destinada a dedicar la obra.

=== Cuerpo de la Tesis

A continuación se desarrolla el cuerpo principal de la monografía. Si bien la estructura específica varía entre trabajos, una tesis bien articulada mantiene un hilo conductor que parte del planteamiento del problema y culmina en las conclusiones y recomendaciones, atravesando el objeto de estudio, los objetivos de #ac("id"), la metodología, los resultados y la discusión.

Para profundizar en las relaciones entre estas etapas puede consultarse @melendrez2006como. De dichas relaciones se desprende de forma natural la estructura reflejada en el Índice General; en este sentido, Eco @eco2015write sugiere iniciar la planificación del trabajo precisamente por el índice para delimitar el marco de desarrollo.

==== La Discusión

Este apartado merece una consideración específica, ya que suele confundirse con las conclusiones. La discusión analiza los resultados obtenidos, evalúa su desempeño o utilidad y los contrasta con la literatura científica y tecnológica existente. Puede presentarse en un capítulo independiente o integrada con los resultados. Por su parte, las conclusiones corresponden a la fase final y sintetizan el grado de cumplimiento de los objetivos o preguntas planteadas.

=== Fase Final

En la fase final se presentan las conclusiones y recomendaciones. Aunque en ocasiones se agrupan en un mismo capítulo (o integradas con la discusión), conceptualmente cumplen funciones distintas @brambila2000manual:

- *Conclusiones*: sintetizan los resultados obtenidos, responden de manera explícita a los objetivos, preguntas o hipótesis formuladas en la introducción y explicitan el aporte del estudio.
- *Recomendaciones*: formulan sugerencias y líneas de continuidad para futuras investigaciones o desarrollos.

==== Coherencia entre el Primer y el Último Capítulo

En toda monografía científica, los capítulos más importantes son el primero (_Introducción_) y el último (_Conclusiones_, o _Discusión y Conclusiones_). Ambos deben redactarse de manera tal que, si se extrajeran del documento y se leyeran de forma consecutiva, conformen por sí mismos un texto autosuficiente y coherente: los problemas, objetivos y alcances anunciados en la introducción deben encontrar una respuesta directa, verificable y ordenada en las conclusiones. Esta correspondencia constituye uno de los principales indicadores de rigor y madurez del trabajo monográfico.

=== Apéndices y Referencias

Conforme al estándar #acs("ieee"), al concluir el cuerpo principal se incluyen los *Apéndices*, destinados a material complementario (demostraciones extendidas, esquemas, especificaciones o conjuntos de datos) cuya inclusión directa en el cuerpo principal resultaría extensa. A continuación, al cierre del documento, se presenta la lista de *Referencias*, ordenada estrictamente según el orden de aparición de las citas en el texto.

== Ejemplos de Estructura

En la @Estructura se recorrieron las partes constitutivas de una tesis. A continuación se presentan tres ejemplos de organización del cuerpo principal.

=== Ejemplo 1: Estructura Genérica

- Capítulo 1: Introducción
- Capítulo 2: Marco Teórico y Estado del Arte
- Capítulo 3: Objetivos
- Capítulo 4: Metodología
- Capítulo 5: Resultados
- Capítulo 6: Discusión
- Capítulo 7: Conclusiones y Recomendaciones

=== Ejemplo 2: Estructura de Ingeniería de Software o Sistemas

- Capítulo 1: Introducción
- Capítulo 2: Relevamiento y Marco Conceptual
- Capítulo 3: Diseño y Arquitectura de la Solución
- Capítulo 4: Implementación
- Capítulo 5: Pruebas y Evaluación de Resultados
- Capítulo 6: Conclusiones y Trabajos Futuros

=== Ejemplo 3: Estructura Orientada a Sistemas Experimentales

- Capítulo 1: Introducción a los Tópicos de la Tesis
- Capítulo 2: Teoría y Estado del Arte
- Capítulo 3: Entorno Experimental
- Capítulo 4: Experimentos y Métricas
- Capítulo 5: Análisis y Discusión de Resultados
- Capítulo 6: Conclusiones y Futuras Direcciones

=== Algunas Reflexiones

Aunque la tesis posee una organización lineal en capítulos y secciones, el flujo de información entre sus partes es interdependiente: cada sección se apoya en las anteriores y dialoga con el estado del conocimiento, tal como se ilustra en la @fig:flujo.

#figure(
  image("../Figuras/flujo.png", width: 60%),
  caption: [Flujo de información entre las distintas partes de la tesis.],
) <fig:flujo>

El estado del conocimiento constituye el marco general de referencia; los resultados derivan de la metodología aplicada para responder a los objetivos; la discusión contrasta dichos resultados con la literatura previa; y todo ello fundamenta las conclusiones y las líneas futuras de trabajo.

== Características y Convenciones del Estándar IEEE <Convenciones>

Esta plantilla adapta las normas editoriales #acs("ieee") al formato de monografía de grado en una columna, manteniendo la coherencia técnica en todo el documento.

=== Formato de Página, Tipografía y Párrafos

El documento está configurado en *Tamaño Carta* (`us-letter`, $21,59 times 27,94 "cm"$) a *una columna*, con márgenes de *2,54 cm (1 pulgada)* en los cuatro lados. Se emplea la tipografía *New Computer Modern de 11 puntos*, con *texto justificado* e *interlineado de 1,5 líneas*.

Esta no es la tipografía estándar del #acs("ieee"), que utiliza Times New Roman de 11 puntos. Reemplazando "New Computer Modern" por "Times New Roman" al principio en `plantilla.typ` se cumple con el estándar #acs("ieee").

Las páginas preliminares utilizan numeración romana en la esquina superior derecha; el cuerpo principal emplea numeración arábiga junto con un encabezado discreto que muestra el título del capítulo vigente.

=== Numeración de Títulos y Subtítulos

Se adopta la numeración arábiga jerárquica propia de tesis de ingeniería y ciencias de la computación: capítulos (`1.`), secciones (`1.1.`), subsecciones (`1.1.1.`) y subsubsecciones (`1.1.1.1.`), reflejadas automáticamente en el Índice General.

=== Citas y Referencias en Estilo IEEE

Typst incorpora soporte nativo para el estilo *IEEE* leyendo directamente archivos `.bib`, implementando el sistema de *citas numéricas entre corchetes por orden de aparición*:

- *Cita simple*: mediante `@Referencia1` se obtiene @Referencia1.
- *Citas múltiples*: mediante `@Referencia1 @Referencia2` se obtiene @Referencia1 @Referencia2.
- *Cita con página específica*: `#cite(<Referencia1>, supplement: [p. 780])` produce #cite(<Referencia1>, supplement: [p. 780]).

En el estilo #acs("ieee"), las citas se ubican antes del signo de puntuación final (por ejemplo, «como se demuestra en @Referencia1.») y las entradas en _Referencias_ presentan primero las iniciales del nombre seguidas del apellido del autor, el título del artículo entre comillas, la revista o libro en cursiva y el identificador DOI.

Las notas al pie se utilizan con moderación para aclaraciones puntuales y se componen con fuente reducida e interlineado simple#footnote[Ejemplo de nota al pie compuesta con interlineado simple.].
