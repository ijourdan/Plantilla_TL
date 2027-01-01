#import "../plantilla.typ": acs

= Material Complementario de Ejemplo <Apendice_A>

Este apéndice ilustra el formato de los apéndices bajo el estándar #acs("ieee"). Los apéndices se ubican antes de la lista de referencias, comienzan en una página nueva y numeran sus tablas y figuras anteponiendo la letra identificatoria del apéndice, como se observa en la @tab:apendice_ejemplo.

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
