---
type: investigación
status: vigente
fecha: 2026-10-17
tags: [latencia, investigación, estado-del-arte]
summary: Informe de partida de M9 — dónde está la latencia, qué hace la competencia, qué modelos sirven y cuáles se descartan por licencia o lentitud.
updated: 2026-12-04
---

# Informe de latencia

Volver a [[Investigación]] · Fuente: `reports/Reducir latencia traducción de voz.md` y `research_notes/Reducir latencia traducción de voz/` (**sin versionar**, excluidos en `.git/info/exclude`: si se quieren conservar, mover a `docs/research/`)

## Diagnóstico (octubre de 2026)
~1,1–1,3 s de fin de voz a primer audio, de los que **0,72 s eran espera de VAD** (pausa 0,6 s + trozos de 256 ms). STT 0,10–0,23 s, traducción ~0,26 s, TTS 0,05–0,11 s. Mayoría de cifras de proveedor, pocas medidas en Apple Silicon → origen de [[Medir antes de optimizar]].

## Referencias de mercado
Intérpretes humanos 3–5 s. DeepL Voice: 1–2 frases de retraso. Gemini Live Translate: «varios segundos». Palabra: <1 s sin cifras. LiveKit (agente de voz): 2,85 s total.

## Descartados
| Opción | Por qué |
|---|---|
| Hibiki-Zero (Kyutai) | 1,9–2,3 s, solo hacia inglés, CC BY-NC-SA, más lento que tiempo real en M2 Max |
| SeamlessStreaming | 2,4–3,2 s, CC-BY-NC, sin port a Apple Silicon |
| NAST-S2x, StreamSpeech, SimulS2S-LLM | Solo FR→EN |
| NLLB-200 | CC-BY-NC |
| Kyutai STT, Moonshine streaming | Sin ES/DE |

**Conclusión:** los modelos voz-a-voz extremo a extremo son más lentos y no comerciales; la cascada optimizada gana.

## Ideas que salieron de aquí → estado hoy
| Idea | Estimación | Estado (2026-12-04) |
|---|---|---|
| STT+MT especulativos tras pausa corta | 350–500 ms | **Hecho** como [[Procesamiento anticipado del turno]] |
| Qwen3-TTS en streaming | ~1 s+ con clon | **Hecho** ([[qwen-streaming]]) |
| Síntesis por cláusulas | Frases largas | **Hecho** ([[clause-split]]) |
| VAD con tramas de 32 ms (FluidAudio usa 256 ms) | ~110 ms | Pendiente |
| Smart Turn v3 tras 200–250 ms | 300–450 ms | Pendiente → ver [[Fin de turno semántico]] |
| Apple Translation `.lowLatency` vs `.highFidelity` (macOS 26.4+) | ? | Pendiente, barato de medir |
| Parciales en streaming (SpeechAnalyzer / Nemotron 3.5) + pasada final Parakeet v3 | 100–230 ms | Pendiente |
| Opus-MT (Apache-2.0, ~75M) como traductor | posible <100 ms | Pendiente (sin wrapper Swift verificado) |
| Canary-1B-v2 CoreML (STT+MT en uno, CC-BY-4.0) | 100–200 ms | Apuesta |
| LLM traductor MLX con salida en streaming (EuroLLM-1.7B, con ucraniano) | Primeras palabras antes | Apuesta |
| Re-traducción de prefijo estable | Grande en ES↔EN; poco en DE→X | Apuesta |

Objetivo teórico inferido: 0,55–0,86 s al primer audio.
