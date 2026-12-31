#import "../plantilla.typ": ac, acs, apa-note, apa-quote

= Confección del Documento de Tesis <Capitulo_2>

== Primeras Consideraciones

Se denomina *tesina* a una tesis de grado realizada en un lapso acotado, estimado en un año. Aunque sus resultados suelen ser más delimitados que los de una tesis de maestría o doctorado, constituyen igualmente un aporte riguroso de investigación o desarrollo. En lo sucesivo, los términos tesina y tesis se emplean de manera equivalente para referirse a un trabajo monográfico de grado.

La tesis es el documento resultante del trabajo de investigación y desarrollo del estudiante; por ello, su contenido y organización interna admiten variaciones según la disciplina y el objeto de estudio. No obstante, todo escrito académico debe ajustarse a convenciones estructurales y formales consistentes @melendrez2006como.

== Estructura de una Tesis <Estructura>

=== Fase Inicial

En su forma general, una tesina comparte la organización de un libro académico y comprende una serie de secciones preliminares:

- *Portada*: contiene el título, los datos de autoría, la afiliación institucional, el director o supervisor y la fecha de presentación.
- *Cita*: página destinada a incluir un epígrafe o fuente de inspiración.
- *Resumen*: síntesis del trabajo redactada en un único párrafo sin sangría (de 150 a 250 palabras), seguida de las palabras clave. Debe reflejar objetivos, metodología, resultados principales y conclusiones.
- *Agradecimientos*: página destinada a los reconocimientos personales e institucionales.
- *Índices*: comprenden la Lista de Abreviaciones, el Glosario, el Índice de Figuras, el Índice de Tablas y el Índice General.
- *Dedicatoria*: página destinada a dedicar la obra.

=== Cuerpo de la Tesis

A continuación se desarrolla el cuerpo principal de la monografía. Si bien la estructura específica varía entre trabajos, una tesis bien articulada mantiene un hilo conductor que parte del planteamiento del problema y culmina en las conclusiones y recomendaciones, atravesando el objeto de estudio, los objetivos de #ac("id"), la metodología, los resultados y la discusión.

Para profundizar en las relaciones entre estas etapas puede consultarse a #cite(<melendrez2006como>, form: "prose"). De dichas relaciones se desprende de forma natural la estructura reflejada en el Índice General; en este sentido, #cite(<eco2015write>, form: "prose") sugiere iniciar la planificación del trabajo precisamente por el índice para delimitar el marco de desarrollo.

==== La Discusión
Este apartado merece una consideración específica, ya que suele confundirse con las conclusiones. La discusión analiza los resultados obtenidos, evalúa su utilidad y los contrasta con la literatura científica y tecnológica existente. Puede presentarse en un capítulo independiente o integrada con los resultados. Por su parte, las conclusiones corresponden a la fase final y sintetizan el grado de cumplimiento de los objetivos o preguntas planteadas.

=== Fase Final

En la fase final se presentan las conclusiones y recomendaciones. Aunque en ocasiones se agrupan en un mismo capítulo (o integradas con la discusión), conceptualmente cumplen funciones distintas @brambila2000manual:

- *Conclusiones*: sintetizan los resultados obtenidos, responden de manera explícita a los objetivos, preguntas o hipótesis formuladas en la introducción y explicitan el aporte del estudio.
- *Recomendaciones*: formulan sugerencias y líneas de continuidad para futuras investigaciones o desarrollos.

==== Coherencia entre el Primer y el Último Capítulo
En toda monografía científica, los capítulos más importantes son el primero (_Introducción_) y el último (_Conclusiones_, o _Discusión y Conclusiones_). Ambos deben redactarse de manera tal que, si se extrajeran del documento y se leyeran de forma consecutiva, conformen por sí mismos un texto autosuficiente y coherente: los problemas, objetivos y alcances anunciados en la introducción deben encontrar una respuesta directa, verificable y ordenada en las conclusiones. Esta correspondencia constituye uno de los principales indicadores de rigor y madurez del trabajo monográfico.

=== Referencias y Apéndices

Conforme a las Normas #acs("apa") (7.ª edición), al concluir el cuerpo principal se incluye la lista de *Referencias* en una página nueva, con todas las fuentes citadas en el texto ordenadas alfabéticamente. A continuación se ubican los *Apéndices*, destinados a material complementario que aporta sustento al documento pero cuya inclusión directa en el cuerpo principal resultaría extensa o distractiva.

== Ejemplos de Estructura

En la sección #link(<Estructura>)[_Estructura de una Tesis_] se recorrieron las partes constitutivas de una tesis. A continuación se presentan tres ejemplos de organización del cuerpo principal.

=== Ejemplo 1: Estructura Genérica

- Introducción
- Marco Teórico y Estado del Arte
- Objetivos
- Metodología
- Resultados
- Discusión
- Conclusiones
- Recomendaciones

=== Ejemplo 2: Estructura de Ciencias Experimentales

- Introducción
- Revisión Bibliográfica
- Materiales y Métodos
- Resultados y Discusión
- Conclusión
- Recomendaciones

=== Ejemplo 3: Estructura Orientada a Sistemas Experimentales

- Introducción a los Tópicos de la Tesis
- Teoría y Estado del Arte
- Dispositivo Experimental de Laboratorio
- Detalles del Experimento 1
- Detalles del Experimento 2
- Discusión de los Resultados Experimentales
- Conclusión y Futuras Direcciones de Estudio

=== Algunas Reflexiones

Aunque la tesis posee una organización lineal en capítulos y secciones, el flujo de información entre sus partes es interdependiente: cada sección se apoya en las anteriores y dialoga con el estado del conocimiento, tal como se ilustra en la @fig:flujo.

#figure(
  image("../Figuras/flujo.png", width: 60%),
  caption: [Flujo de información entre las distintas partes de la tesis],
) <fig:flujo>
#apa-note[La tesis, por sobre su estructura lineal, articula un flujo de información bidireccional entre el estado del conocimiento, la metodología, los resultados, la discusión y las conclusiones.]

El estado del conocimiento constituye el marco general de referencia; los resultados derivan de la metodología aplicada para responder a los objetivos; la discusión contrasta dichos resultados con la literatura previa; y todo ello fundamenta las conclusiones y las líneas futuras de trabajo.

== Características y Convenciones APA 7.ª Edición <Convenciones>

Esta plantilla incorpora de forma predeterminada las pautas formales de las Normas #acs("apa") (7.ª edición) para facilitar la coherencia a lo largo de todo el documento.

=== Formato de Página, Tipografía y Párrafos

El documento está configurado en *Tamaño Carta* (`us-letter`, $21,59 times 27,94 "cm"$) con márgenes de *2,54 cm (1 pulgada)* en los cuatro lados. Se utiliza *New Computer Modern de 10 puntos* (equivalente moderna de Computer Modern, admitida por #acs("apa") 7.ª edición), y una opción comentada en `plantilla.typ` permite cambiar a Times New Roman de 12 puntos.

El cuerpo del texto emplea *interlineado doble*, *alineación a la izquierda* sin división silábica automática y *sangría de primera línea de 1,27 cm (0,5 in)*, sin espacio adicional entre párrafos. La numeración de páginas se ubica en la esquina superior derecha sin línea divisoria.

=== Jerarquía de Títulos y Subtítulos

Las Normas #acs("apa") (7.ª edición) definen cinco niveles jerárquicos de títulos sin numeración y en el mismo tamaño de fuente que el cuerpo del texto:

- *Nivel 1* (`= Título`): centrado, en negrita; inicia en página nueva.
- *Nivel 2* (`== Título`): alineado a la izquierda, en negrita.
- *Nivel 3* (`=== Título`): alineado a la izquierda, en negrita y cursiva.
- *Nivel 4* (`==== Título`): con sangría de 1,27 cm, en negrita y punto final; el texto continúa en la misma línea.
- *Nivel 5* (`===== Título`): con sangría de 1,27 cm, en negrita, cursiva y punto final; el texto continúa en la misma línea.

===== Ejemplo de Título de Nivel 5
Este párrafo ilustra un encabezado de nivel 5 según #acs("apa") 7.ª edición, en negrita, cursiva, con sangría y punto final, donde el texto comienza en la misma línea.

=== Citas y Referencias

Typst incorpora soporte nativo para el estilo *APA 7.ª edición* en español leyendo directamente archivos `.bib` (sin necesidad de herramientas externas como `bibtex` o `biber`):

- *Cita parentética*: mediante `@Referencia1` se obtiene @Referencia1; para múltiples fuentes, `@Referencia1 @Referencia2` genera @Referencia1 @Referencia2.
- *Cita narrativa*: mediante `#cite(<Referencia1>, form: "prose")` se obtiene #cite(<Referencia1>, form: "prose").
- *Cita con número de página*: `#cite(<Referencia1>, supplement: [p. 780])` produce #cite(<Referencia1>, supplement: [p. 780]).

Las citas textuales de menos de 40 palabras se incorporan en el texto entre comillas dobles. Las citas textuales de *40 o más palabras* se formatean mediante `#apa-quote[...]`, en bloque independiente con sangría izquierda de 1,27 cm, sin comillas y con el punto final antes del paréntesis de la fuente:

#apa-quote[
  Este bloque ejemplifica el formato de una cita textual extensa de más de cuarenta palabras según las Normas APA (7.ª edición). El texto se presenta sin comillas, con interlineado doble y con una sangría de media pulgada desde el margen izquierdo, ubicando la referencia parentética después del signo de puntuación final. #cite(<eco2015write>, supplement: [p. 43])
]

Las notas al pie se emplean con moderación para aclaraciones puntuales y se componen con fuente reducida e interlineado simple#footnote[Ejemplo de nota al pie compuesta con interlineado simple según las excepciones admitidas por las Normas APA (7.ª edición).].
