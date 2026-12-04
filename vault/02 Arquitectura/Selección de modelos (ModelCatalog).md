---
type: arquitectura
status: vigente
tags: [modelos, catálogo, selección]
summary: Cómo se elige motor por etapa y par de idiomas — ModelCatalog.json, elecciones por par, política de nube, descargas y precarga.
updated: 2026-12-04
---

# Selección de modelos (ModelCatalog)

Volver a [[Pipeline de traducción]] · Decisión: [[Modelos solo si están en disco]] · Feature: [[ui-settings]]

**Catálogo** (`TranslateCall/Core/Models/ModelCatalog.json`, v2): orden de preferencia por etapa e idioma.
```json
"stt":         { "en": ["parakeet","whisper","appleSpeech"], "default": ["whisper","appleSpeech"] }
"ttsOutgoing": { "en": ["voiceClone","kokoro","avSpeech"],    "default": ["voiceClone","avSpeech"] }
"ttsIncoming": { "en": ["kokoro","avSpeech"],                  "default": ["avSpeech"] }
"engines":     { "edgeTTS": { "unavailable": true } }
```
**Resolución:** elección del usuario para ese par (si es usable) → primer motor del catálogo que soporte el idioma y esté en disco → respaldo (Apple Speech / AVSpeech). La voz clonada manda si «Usar mi voz» está activo y hay perfil para el idioma. Edge solo si la política de nube lo permite.

**Piezas:** `ModelCatalog`, `ModelChoice`, `PairModelChoices`, `CloudPolicy`, `ModelCache` (¿está en disco?), `ModelDownloads` (descargas en la fila), `ModelPreloader` (carga al arrancar y al cambiar de par), selectores `STTEngineSelector`/`TTSEngineSelector`/`TranslationEngineSelector`.

**Riesgos:** carpeta parcial tras cancelar descarga; progreso indeterminado (UI-S2); `stateStream` de un solo consumidor (UI-S4). El catálogo podría reescribirlo el bench con los resultados (D-2), no automatizado.
