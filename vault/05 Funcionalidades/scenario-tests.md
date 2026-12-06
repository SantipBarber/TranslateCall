---
type: funcionalidad
status: hecho
hito: M9
pr: "#15, #18, #19"
fecha: 2026-11-04
aliases: [Scenario tests]
tags: [tests, escenarios]
summary: Escenarios automáticos de eco, pausas y tono de voz con el pipeline real; arregló el bucle de eco (Q6) y el tono de la voz clonada.
updated: 2026-12-04
---

# scenario-tests

Volver a [[M9 Producto final]] · Detalle y estado: [[Tests de escenario]] · Spec: `specs/m9-product/scenario-tests/design.md`

Lo que salió de aquí:
- **Bucle de eco (Q6)** → [[Auriculares por defecto y filtro de eco]] (PR #15).
- **Selector de salida ignorado (Q1)** arreglado (PR #15).
- **Voz clonada aguda** → [[Fork de mlx-audio-swift]] (PR #16) y caché de referencia (PR #17).
- **Pausas y botón Pausa (Q4/Q5)** (PR #18), pausa en hueco entre palabras y trazado de descartes (PR #19, QS-8).

Pendiente: capa 2 con Peekaboo (permisos), Q3 (grabaciones), tolerancia de `voice-pitch`.
