#import "../plantilla.typ": acs, apa-note

= Material Complementario de Ejemplo <Apendice_A>

Este apéndice ilustra el formato de los apéndices según las Normas #acs("apa") (7.ª edición). Los apéndices se ubican después de la lista de referencias, comienzan en una página nueva y numeran sus tablas y figuras anteponiendo la letra identificatoria del apéndice, como se observa en la @tab:apendice_ejemplo.

#figure(
  table(
    columns: 2,
    align: (left, center),
    table.hline(stroke: 1pt),
    table.header([*Parámetro*], [*Valor*]),
    table.hline(stroke: 0.6pt),
    [Configuración A], [100],
    [Configuración B], [250],
    table.hline(stroke: 1pt),
  ),
  caption: [Ejemplo de tabla incluida en un apéndice],
) <tab:apendice_ejemplo>
#apa-note[Las tablas y figuras de los apéndices se numeran como Tabla A1, Figura A1, etc.]
