---
type: producto
status: vigente
tags: [idiomas, alcance]
summary: Qué idiomas soporta cada etapa y cuáles son prioridad; qué está medido y qué no.
updated: 2026-12-04
---

# Idiomas y alcance

Volver a [[Visión y propuesta de valor]] · Decisiones: [[Prioridad de idiomas ES EN DE]] · [[Ucraniano en cascada básica]] · [[Español de España y de Latinoamérica por separado]]

| Nivel | Idiomas | Cascada | Medido en bench |
|---|---|---|---|
| **Prioridad 1** | ES↔EN | Optimizada: Silero + anticipado, Parakeet (EN) / Apple Speech, Apple Translation, voz clonada Qwen3-TTS o Kokoro/AVSpeech | **Sí** (en>es, es-ES>en, es-419>en) |
| **Prioridad 2** | DE↔EN, ES↔DE | Igual; alemán con verbo final rinde menos con anticipación | **No** (falta quien grabe) |
| Minoritarios | Ucraniano y otros | Básica: Silero, Whisper/Parakeet v3, Apple Translation, AVSpeech o Edge uk-UA. Sin clon | No |
| Resto | Lo que soporten Apple Translation (~20 idiomas) y los STT/TTS | Básica | No |

Límites por motor: Apple Translation ~20 idiomas (pares no-EN pivotan por inglés, +~300 ms según docs); Qwen3-TTS ~10 idiomas sin ucraniano; Kokoro y Parakeet (v2) centrados en inglés; WhisperKit 99+.

Fuera de alcance por ahora: idiomas no soportados por Apple Translation (guía en `docs/CUSTOM_LANGUAGES.md` y `docs/FINE_TUNING_GUIDE.md` con Opus-MT, ejemplo aragonés).
