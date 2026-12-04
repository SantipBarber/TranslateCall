---
type: decisión
status: vigente
fecha: 2026-03-07
tags: [distribución, firma, sandbox]
summary: La app va sin App Sandbox (lo exige el enrutado a BlackHole) y firmada con certificado Apple Development (lo exige el framework Translation).
updated: 2026-12-04
---

# Sin sandbox y firma de desarrollo

Volver a [[Decisiones]] · Impacto: [[Distribución y lanzamiento]]

**Decisión.** `ENABLE_APP_SANDBOX = NO`; firma con certificado Apple Development, no ad hoc.

**Por qué.** El enrutado de audio a BlackHole y la captura de otras apps no funcionan con sandbox. La traducción de Apple falla con firma ad hoc.

**Consecuencias para el producto.** Sin sandbox no hay Mac App Store: la distribución tiene que ser **Developer ID + notarización + DMG** fuera de la tienda, con actualizaciones propias (p. ej. Sparkle). Ver [[Distribución y lanzamiento]].
