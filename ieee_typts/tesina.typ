// ============================================================================
// Plantilla de Tesina de Licenciatura en Sistemas — UNGS (Estándar IEEE)
// Archivo maestro (prácticamente inmutable).
// Compilar con: typst compile tesina.typ build/tesina.pdf
// ============================================================================

#import "plantilla.typ": plantilla-tesina-ieee, iniciar-apendices
#import "Preliminares/datos_particulares.typ": datos
#import "Preliminares/acronimos.typ": abreviaciones, glosario
#import "Preliminares/cita.typ": cita
#import "Preliminares/resumen.typ": resumen
#import "Preliminares/agradecimientos.typ": agradecimientos
#import "Preliminares/dedicatoria.typ": dedicatoria

#show: plantilla-tesina-ieee.with(
  datos: datos,
  abreviaciones: abreviaciones,
  glosario: glosario,
  cita: cita,
  resumen: resumen,
  agradecimientos: agradecimientos,
  dedicatoria: dedicatoria,
)

// ============================================================================
// CAPÍTULOS DEL CUERPO PRINCIPAL
// ============================================================================
#include "Capitulos/cap1.typ"
#include "Capitulos/cap2.typ"
#include "Capitulos/cap3.typ"
#include "Capitulos/cap4.typ"
// #include "Capitulos/cap5.typ"

// ============================================================================
// APÉNDICES (en el estándar IEEE se ubican antes de las Referencias)
// ============================================================================
#show: iniciar-apendices
#include "Apendices/ap1.typ"
// #include "Apendices/ap2.typ"

// ============================================================================
// REFERENCIAS (IEEE: ordenadas por orden de aparición, formato [1], [2], ...)
// ============================================================================
#pagebreak()
#heading(level: 1, numbering: none)[Referencias]
#bibliography("Referencias/tesina.bib")
