---
type: funcionalidad
status: hecho
hito: M9
pr: "#23, #24"
fecha: 2026-11-14
aliases: [Clause split, Partir frases]
tags: [latencia, traducción, tts]
summary: Frases largas partidas en dos y síntesis de la siguiente frase por adelantado; −~260 ms en frases largas, sin pérdida audible.
updated: 2026-12-04
---

# clause-split

Volver a [[M9 Producto final]] · Decisión: [[Partir frases largas]] · Spec: `specs/m9-product/clause-split/`

**Decisiones (CS-1…CS-5).** Partir al entregar (no en traducción ni VAD); regla medida offline (`, ; :`, ≥12 palabras, ≥5 antes, ≥4 después); ambos sentidos y todos los perfiles; interruptor en Ajustes; síntesis anticipada incluida («B, hay que arriesgar»).

**Aceptación REQ-CS-40.** en>es p50 1366 vs 1627 ms y p90 1696 vs 1958; chrF++ −0,48 (≤2 ✅); hueco entre partes 0/0 ms (113 frases); escucha OK («Las pausas geniales»); `just scenario all` ✅.

**Componentes.** `ClauseSplitter`, `SentenceTranslation`, `TurnCommitter`, `TTSPlaybackService(+Worker, +Attempt)`, trazas `translatedAll`, `ttsPartBuffer`, `handoffGapMs`, ajuste `conversation.clauseSplit`.

**Seguimiento (#24):** segunda parte en minúscula, interruptor en Ajustes › General › Ritmo, `tcbench --baseline-from-run` conserva la configuración. Publicado en **v0.10.0**.
