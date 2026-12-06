---
type: índice
status: vigente
tags: [glosario]
summary: Términos, siglas e identificadores que aparecen en specs, backlog y PRs.
updated: 2026-12-04
---

# Glosario

Volver a [[Mapa del proyecto]]

| Término | Significado |
|---|---|
| **Saliente / entrante** | Tu voz hacia la otra persona / su voz hacia ti |
| **VAD** | Detección de actividad de voz ([[Silero VAD]]) |
| **STT** | Voz a texto ([[Apple Speech]], [[Parakeet]], [[WhisperKit]]) |
| **MT** | Traducción automática ([[Apple Translation]]) |
| **TTS** | Texto a voz ([[AVSpeech]], [[Kokoro]], [[Qwen3-TTS]], [[Edge TTS]]) |
| **ICL** | *In-context learning*: clonar la voz dando una referencia de audio + su transcripción en el prompt |
| **Cebado (priming)** | Pasar el final de la referencia por el decodificador antes de generar, para que la voz no se desvíe |
| **Provisional / commit / retract** | Procesar en el primer silencio, confirmar al cerrar el turno o descartar ([[Procesamiento anticipado del turno]]) |
| **Clause split** | Partir frases largas en dos ([[clause-split]]) |
| **Basic / Best local** | Perfiles del bench: motores del sistema / mejores motores locales con voz clonada |
| **p50 / p90** | Mediana / percentil 90 de latencia |
| **WER** | Tasa de error de palabras del STT |
| **chrF++ / COMET** | Métricas de calidad de traducción |
| **Corte (cut)** | Frase partida a mitad por el VAD |
| **Set PR / full** | Conjuntos del bench: rápido (~8 min) / completo (~3 h) |
| **SDD** | Spec-Driven Development: requirements → design → tasks → código ([[Flujo de desarrollo]]) |
| **`just pr`** | La puerta de calidad local que habilita fusionar |
| **Fx.y** | Feature de los hitos M1–M8.5 (p. ej. F8.5.4) |
| **REQ-…, NFR-…** | Requisitos funcionales y no funcionales de una spec |
| **D-x, Q-x, S-x, F-x, CS-x, P-x** | Decisiones del usuario en cada spec |
| **A-nn** | Problema conocido (p. ej. A27 Edge 403, A30 isSpeaking) |
| **UI-Bx, UI-Sx, UI-Fx, UI-Lx, QS-x** | Elementos del [[Backlog M9]] (UI core, settings, first-run, latencia, Qwen streaming) |
| **G1–G4** | Puertas de medida de qwen-streaming |
| **Q1–Q7** | Hallazgos de la checklist Task 18 (Q6 = bucle de eco) |
| **pi** | Agente con modelos baratos al que se delegan tareas mecánicas ([[Delegación en pi]]) |
| **TCC** | Sistema de permisos de macOS (disco, micro, pantalla) |
| **HAL / AUHAL** | Capa de hardware de Core Audio |
