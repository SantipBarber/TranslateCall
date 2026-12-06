---
type: herramienta
status: vigente
tags: [tests, escenarios, eco, pausas]
summary: `just scenario` — el pipeline real de producción sobre audio en tiempo real para eco, pausas y tono de la voz clonada; sustituye muchas pruebas manuales.
updated: 2026-12-04
---

# Tests de escenario

Volver a [[Niveles de tests]] · Spec: `specs/m9-product/scenario-tests/design.md` · PR #15, #18, #19

**Por qué.** El usuario: «Quiero iterar más rápido». Capa 1: escenarios sin interfaz. Capa 2 (Peekaboo manejando la UI real): **no empezada**, necesita permisos de grabación de pantalla y accesibilidad.

**Cómo.** Pipeline de producción sobre `BenchOutput` en tiempo real (latencia de reproducción simulada 250 ms) más rutas de eco hacia los reproductores del bench. En Release, ~1 min por escenario.

| Escenario | Comprueba | Estado |
|---|---|---|
| Eco (4) | La traducción oída por el micro no vuelve a la llamada (Q6) | Pasa |
| `voice-pitch` | La voz clonada no se desvía más de ±12 % del F0 de la referencia (8 frases, es-ES>en) | **Inestable**: la frase #6 da +13,6 % en ~2 de 5 ejecuciones |
| `pause-short` / `pause-long` | Vacilaciones del hablante sin perder palabras | Pasa (98 % palabras en pause-long) |
| `pause-resume` | Lo dicho en pausa no se envía | Pasa |
| Q3 grabación guiada | Flujo de grabar voz | **Pendiente:** necesita grabaciones del usuario |

Decisión pendiente: tolerancia de `voice-pitch` ±12 % o ±15 % ([[Decisiones pendientes]]).
