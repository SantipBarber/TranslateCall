---
type: funcionalidad
status: hecho
hito: M9
pr: "#14"
fecha: 2026-11-03
aliases: [Voice-clone streaming, Streaming de la voz clonada]
tags: [latencia, clonación, qwen, fin-de-turno]
summary: Voz clonada usable en llamada — streaming de Qwen3-TTS, referencia corta de 8 s, calentamiento y procesamiento anticipado del turno; de ~8 s a <1,5 s.
updated: 2026-12-04
---

# qwen-streaming

Volver a [[M9 Producto final]] · Spec: `specs/m9-product/qwen-streaming/` · Componente: [[Qwen3-TTS]]

**Problema.** En Release cada frase clonada tardaba 5–8 s: síntesis sin streaming y referencia de 31 s re-codificada en cada llamada. El usuario: «así no es funcional».

**Decisiones del usuario.** Q-1 objetivo p50 < 1,5 s; Q-2 streaming **y** referencia corta («Todo»); Q-3 la vista previa sigue sin streaming; Q-5 1,5 s es puerta de aceptación e incluye recortar el fin de turno; Q-6 [[Procesamiento anticipado del turno]] primero; Q-7 fin de turno semántico como investigación aparte ([[Fin de turno semántico]]).

**Diseño.** `generateStream` con `streamingInterval` 0,32; 3 s máximo al primer trozo y si no AVSpeech; `MLXInferenceGate` cerrada todo el stream; calentamiento; grabación guiada; `TentativeTracker` + `TurnCommitter`.

**Resultado.** G4 (2026-11-02): en>es p50 1518 → repetido 1498 ms ✅ (justo); 0 huecos, 0 respaldos. Ver [[Historial de latencia]].

**Derivados.** [[Referencia de voz corta]], A30, QS-1…QS-8 en [[Backlog M9]]. Checklist manual Task 18 sustituida en gran parte por [[Tests de escenario]].
