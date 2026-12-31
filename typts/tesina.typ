// ============================================================================
// Plantilla de Tesina de Licenciatura en Sistemas — UNGS (Normas APA 7.ª ed.)
// Archivo maestro (prácticamente inmutable).
// Compilar con: typst compile tesina.typ build/tesina.pdf
// ============================================================================

#import "plantilla.typ": plantilla-tesina, iniciar-apendices
#import "Preliminares/datos_particulares.typ": datos
#import "Preliminares/acronimos.typ": abreviaciones, glosario
#import "Preliminares/cita.typ": cita
#import "Preliminares/resumen.typ": resumen
#import "Preliminares/agradecimientos.typ": agradecimientos
#import "Preliminares/dedicatoria.typ": dedicatoria

#show: plantilla-tesina.with(
  datos: datos,
  abreviaciones: abreviaciones,
  glosario: glosario,
  cita: cita,
  resumen: resumen,
  agradecimientos: agradecimientos,
  dedicatoria: dedicatoria,
  // Para trabajos profesionales con título abreviado (<= 50 caracteres), descomentar:
  // running-head: "TÍTULO ABREVIADO DE LA TESINA",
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
// REFERENCIAS (APA 7.ª ed.: antes de los apéndices, título centrado en negrita)
// ============================================================================
= Referencias
#bibliography("Referencias/tesina.bib")

// ============================================================================
// APÉNDICES (APA 7.ª ed.: después de las Referencias; Tabla A1, Figura A1)
// ============================================================================
#show: iniciar-apendices
#include "Apendices/ap1.typ"
// #include "Apendices/ap2.typ"
