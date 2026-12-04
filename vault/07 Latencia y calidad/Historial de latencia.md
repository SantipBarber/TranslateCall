---
type: medición
status: vigente
tags: [latencia, bench, cifras]
summary: Cómo ha bajado la latencia (fin de la voz → primer audio traducido) desde la referencia de octubre hasta noviembre de 2026, etapa por etapa.
updated: 2026-12-04
---

# Historial de latencia

Volver a [[Mapa del proyecto]] · Herramienta: [[Benchmark (tcbench)]] · Método: [[Medir antes de optimizar]]

**Qué se mide:** desde que el hablante deja de hablar hasta el primer audio de la traducción. p50 en ms salvo indicación. Mac mini M4.

**Objetivo de M9 (NFR-QS-01):** < **1,5 s** p50 con la voz clonada en ES↔EN. Investigación previa estimaba 0,55–0,86 s como techo teórico ([[Informe de latencia]]).

## Evolución (línea en>es salvo indicación)

| Fecha | Momento | Perfil | VAD | STT | Traducción | TTS 1.er audio | **Total p50** | p90 |
|---|---|---|---|---|---|---|---|---|
| 2026-10-07 | Presupuesto tras F8.5.4 (es>en, estimado) | Basic | ~720 | 100–230 | 250–280 | 50–110 | ~1,1–1,3 s | — |
| 2026-10-18 | **Referencia** bench (Debug, commit 70d08d7) | Basic | 911 | 307 | 716 | 113 | **2075** | — |
| 2026-10-18 | Voz clonada sin streaming, en la app | Best | — | — | — | — | ~7200 por frase | — |
| 2026-10-31 | Fase 1 clone streaming (voz de 31 s) | Best | — | — | — | — | 2130–2230 | — |
| 2026-10-31 | + Procesamiento anticipado (fase 3) | Basic / Best | — | — | — | — | ~1100–1200 / ~1700–1800 | — |
| 2026-11-02 | G4 completo (voz de 8 s) | Best | 400 | 143 | 563 | 383 | **1518** (repetido 1498) | 1822 |
| 2026-11-03 | mlx-audio-swift 0.1.8 + fork | Best | — | — | — | 360–386 | 1455–1495 | — |
| 2026-11-13 | + caché de referencia (#17) | Best | 399 | 141 | 532 | 285 | **1359** | 1581 |
| 2026-11-14 | + partir frases (#23) | Best | — | — | — | — | **1366** (off: 1627) | 1696 |

Otras líneas el 2026-11-13 (Best): es-419>en **1307**/1502 · es-ES>en **1187**/1350. Referencia Basic de octubre: es-419>en 1842 · es-ES>en 1608.

## Lectura
- **De ~2,1 s a ~1,2–1,4 s** en un mes, con voz clonada incluida.
- La etapa más grande sigue siendo la **traducción de Apple** (en>es p50 ~530 ms, crece con la longitud: ≈187 ms + 17,8 ms/palabra). El puente añade ≈0.
- El VAD bajó de ~900 a ~400 ms gracias al [[Procesamiento anticipado del turno]].
- **Arranque en frío**: la primera frase llegó a 2,1–3,8 s; existe calentamiento pero hay que vigilarlo.
- Variación entre ejecuciones: ≤1,3 % p50 en set completo; ruido fuerte si el Mac está ocupado.

## Calidad en el mismo periodo
WER en>es 6,5 % (11-13), es-ES>en 14 %; cortes a mitad de frase ~1 %; chrF++ 47–54 en la referencia, −0,48 con partir frases.

## Pendiente
- **QS-6:** la referencia (`bench/baseline.json`) solo guarda Basic; Best no tiene referencia formal.
- Sin bench desde el 2026-11-14 (main ha cambiado con #29/#30, que no tocan el pipeline).
