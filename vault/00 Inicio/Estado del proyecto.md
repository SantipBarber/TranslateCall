---
type: estado
status: vigente
fecha: 2026-12-04
tags: [estado, resumen, inicio]
summary: Foto del proyecto a 2026-12-04 — qué funciona, con qué cifras, qué está a medias y qué falta para que sea un producto.
updated: 2026-12-06
---

# Estado del proyecto · 2026-12-04

Volver a [[Mapa del proyecto]] · Siguiente paso: [[Hoja de ruta hacia v1.0]]

## En una línea
**TranslateCall v0.10.0 + asistente (sin versionar)** traduce llamadas ES↔EN en ambos sentidos, en el Mac, con la voz clonada del usuario, en **~1,2–1,4 s** de fin de frase a primer audio. El motor está maduro y medido; **el producto (distribución, validación real, legal, negocio) está sin empezar**.

## Al día 2026-12-06
- Fusionadas PR #31 (este vault) y #32 ([[memory-diagnostics]]). Firma Developer ID y notarización listas ([[Distribución y lanzamiento]]). Primera prueba fuera del Mac de desarrollo: MacBook de 8 GB de Nerea, 2026-12-06 ([[Perfil para Macs de 8 GB]]).

## Repo (2026-12-04)
- `main` = 402d2eb (PR #30, 2026-11-18), limpio. Último tag **v0.10.0** (2026-11-15). En `[Unreleased]`: [[ui-first-run]].
- 30 PR fusionadas desde el 2026-10-03; ~23 000 líneas de app y ~23 000 de tests (1 154 tests). Ramas remotas viejas: `feat/m9-ui-first-run`, `fix/ui-f2-rehearsal-alerts` (ya fusionadas, se pueden borrar).
- Sin actividad desde el 2026-11-18 (16 días).

## Qué funciona (verificado)
| Área | Estado | Evidencia |
|---|---|---|
| Pipeline bidireccional ES↔EN | ✅ | Bench, escenarios, checklists F8.5.4 / ui-settings |
| Latencia con voz clonada | ✅ en>es p50 1366 ms, es-ES>en 1187 ms (objetivo <1500) | [[Historial de latencia]] |
| Calidad | WER en>es 6,5 %, es-ES>en 14 %; cortes ~1 % | Bench 2026-11-13 |
| Voz clonada (8 s de lectura) | ✅ streaming, tono corregido | [[qwen-streaming]], [[Fork de mlx-audio-swift]] |
| Eco con altavoces | ✅ 4 escenarios | [[Eco y modo altavoces]] |
| Pausas y botón Pausa | ✅ | [[Tests de escenario]] |
| UI rediseñada (features 1–3) | ✅ | [[Experiencia de usuario]] |
| Puerta de calidad `just pr` + bench | ✅ | [[Flujo de desarrollo]] |

## A medias
- Checklist manual del asistente **M1–M13 sin hacer**.
- **Feature 4** del rediseño ([[ui-voice-clone]]) sin spec.
- Fork de mlx-audio-swift; PR upstream #391 sin respuesta desde el 2026-11-08 (upstream ya en v0.2.1).
- Fine-tuning de voz: spike OK, sin grabaciones.
- 23 elementos abiertos en [[Backlog M9]]; [[Problemas conocidos]] (Edge 403, A30…).

## Sin empezar (para ser producto)
Validación con llamadas reales largas y en otros Macs · firma Developer ID, notarización, DMG, actualizaciones · requisitos mínimos · informes de fallos · localización · política de privacidad y licencias · modelo de negocio · web. Detalle: [[Brechas para el lanzamiento]].

## Decisiones que esperan
Ver [[Decisiones pendientes]] (fork, tolerancia de tono, Edge, grabaciones, Peekaboo, **negocio y licencia**, **canal de distribución**).
