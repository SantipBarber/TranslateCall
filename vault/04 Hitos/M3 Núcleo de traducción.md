---
type: hito
status: hecho
fecha: 2026-03-08
tags: [hito, m3]
summary: Traducción de Apple integrada con el patrón bridge, gestión de pares de idiomas y primer pipeline de punta a punta en un sentido.
updated: 2026-12-04
---

# M3 Núcleo de traducción

Volver a [[Hitos]] · Siguiente: [[M4 Pipeline completo]] · Specs: `specs/m3-translation-core/`

| Feature | Qué | Decisiones clave |
|---|---|---|
| F3.1 TranslationBridge | `AppleTranslationService` + `TranslationBridgeModel` + vista con `.translationTask` | `AppContainer` como raíz de dependencias; una operación pendiente (luego causa de BUG-1) |
| F3.2 Pares de idiomas | `LanguagePairManager`: estado instalado/soportado, descarga vía el bridge | Persistencia en UserDefaults con BCP-47 |
| F3.3 Pipeline en un sentido | STT → traducción → TTS en `AudioViewModel` | Secuencial; descartar segmento si suena TTS (half-duplex simple) |

Evolución del bridge: stub (M1) → uno (M3) → dos (M4) → [[TranslationBridge en ventana fuera de pantalla]] (M8.5).
