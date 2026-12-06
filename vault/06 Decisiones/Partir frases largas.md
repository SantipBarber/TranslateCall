---
type: decisión
status: vigente
fecha: 2026-11-13
tags: [latencia, traducción, tts]
summary: Las frases de ≥12 palabras se parten en la primera coma/punto y coma/dos puntos y cada parte suena en cuanto está lista; la siguiente frase se sintetiza por adelantado.
updated: 2026-12-04
---

# Partir frases largas

Volver a [[Decisiones]] · Feature: [[clause-split]]

**Contexto.** La traducción de Apple crece con la longitud (≈187 ms + 17,8 ms/palabra): las frases largas eran las peores.

**Decisión (usuario, «Sí, adelante», y opción B «hay que arriesgar»).** Partir en la primera `, ; :` si hay ≥5 palabras antes y ≥4 después; traducir juntas, decir cada parte cuando esté lista. Síntesis anticipada: la siguiente frase se sintetiza en cuanto acaba la actual (máx. una por delante). Interruptor en Ajustes › General › Ritmo (activo por defecto).

**Resultado (PR #23, #24).** en>es p50 1366 vs 1627 ms, p90 1696 vs 1958; chrF++ −0,48; hueco entre partes 0 ms. Ganancia neta estimada 100–150 ms (parte era deriva). Escucha del usuario: «Las pausas geniales».
