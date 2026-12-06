---
type: componente
status: vigente
etapa: STT
licencia: "CC-BY-4.0 (modelo NVIDIA) / FluidAudio"
ubicación: local, ~600 MB
tags: [componente, stt, parakeet, fluidaudio]
summary: STT de alta calidad y muy rápido (Parakeet TDT 0.6B v3 en CoreML); el catálogo lo usa para inglés.
updated: 2026-12-04
---

# Parakeet

Volver a [[Componentes]] · Hito: [[M6 Voz mejorada]]

- NVIDIA Parakeet TDT 0.6B **v3** compilado a CoreML vía **FluidAudio** (`ParakeetSpeechService`, `ParakeetModelManager`).
- v3 cubre 25 idiomas europeos (ES, EN, UK…; WER ES 3,45 %, UK 6,79 %, ~190× tiempo real en M4 Pro según investigación), pero `ModelCatalog.json` lo pone **solo en inglés**. **Oportunidad:** medir Parakeet v3 en es-ES frente a Apple Speech (WER es-ES>en hoy 14 %).
- Necesita ≥1 s de audio: se rellena con silencio.
- STT del perfil «Best local» en inglés.
