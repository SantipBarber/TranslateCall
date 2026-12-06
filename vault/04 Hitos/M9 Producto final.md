---
type: hito
status: en curso
fecha: 2026-10-17
tags: [hito, m9, producto]
summary: «Vamos ya a por el producto final» — latencia de conversación con voz clonada y UI rediseñada; motor hecho, producto por empezar.
updated: 2026-12-06
---

# M9 Producto final

Volver a [[Hitos]] · Anterior: [[M8.5 Estabilización]] · Specs: `specs/m9-product/` (carpetas kebab-case, sin números F9.x)

**Inicio:** 2026-10-17, decisión del usuario. Dos líneas de trabajo: **latencia** y **UI/UX**. Idiomas prioritarios ES↔EN, DE↔EN, ES↔DE.

## Funcionalidades
| Feature | Línea | PR | Estado |
|---|---|---|---|
| [[ui-redesign]] | UI | #9 | ✅ |
| [[ui-core]] | UI | #10 | ✅ |
| [[benchmark-harness]] | Latencia | #11 | ✅ |
| [[ui-settings]] | UI | #12 | ✅ |
| [[qwen-streaming]] | Latencia | #14 | ✅ |
| [[scenario-tests]] | Calidad | #15, #18, #19 | ✅ |
| Arreglo de tono, caché de referencia | Latencia | #16, #17 | ✅ |
| Carreras de pausa y sesión | Calidad | #21, #22 | ✅ |
| [[clause-split]] | Latencia | #23, #24 | ✅ |
| [[ui-first-run]] | UI | #29, #30 | ✅ (checklist pendiente) |
| [[memory-diagnostics]] | Producto | #32 | ✅ (prueba en 8 GB pendiente) |
| [[ui-voice-clone]] | UI | — | ⏳ sin spec |

Versiones: **v0.9.0** (2026-11-12) y **v0.10.0** (2026-11-15).

## Resultado
Latencia de ~2,1 s (Basic, octubre) a **~1,2–1,4 s con voz clonada** (noviembre). Ver [[Historial de latencia]].

## Qué queda dentro de M9 según el plan original
Feature 4 de UI y el «public launch» que `ROADMAP.md` asigna a M9 (firma, notarización, DMG, web). Propuesta de reorganización en [[Hoja de ruta hacia v1.0]].
