---
type: hito
status: hecho
fecha: 2026-04-11
tags: [hito, m8]
summary: Cobertura de 99+ idiomas: WhisperKit, Edge TTS en la nube con consentimiento y abstracción de traducción (v0.8.0).
updated: 2026-12-04
---

# M8 Cobertura de idiomas

Volver a [[Hitos]] · Siguiente: [[M8.5 Estabilización]] · Specs: `specs/m8-languages/` · Estado de pruebas: `docs/m8-testing-status.md` · Versión **v0.8.0**

| Feature | Qué | Notas |
|---|---|---|
| F8.1 [[WhisperKit]] | STT de 99+ idiomas en ambas direcciones | Elegido sobre whisper.cpp; `base` por defecto; ~133 ms |
| F8.2 [[Edge TTS]] | TTS en la nube (ucraniano y ~50 voces) con consentimiento | Apple filtra la cabecera `Origin` → **Starscream** (2026-04-11). Hoy roto (403) |
| F8.3 Abstracción de traducción | `TranslationEngineSelector`, solo Apple | Preparado para otros motores |

Después: **parón de ~6 meses** (abril–octubre de 2026). Al volver, una auditoría encontró 28 defectos → [[M8.5 Estabilización]].
