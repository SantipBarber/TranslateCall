---
type: componente
status: vigente
etapa: Traducción
licencia: "Sistema (Apple)"
ubicación: local, paquetes de idioma
tags: [componente, traducción, apple]
summary: Único motor de traducción: framework Translation de Apple, on-device; es la etapa más lenta (~530 ms en en>es).
updated: 2026-12-04
---

# Apple Translation

Volver a [[Componentes]] · Decisión: [[TranslationBridge en ventana fuera de pantalla]]

- Framework **Translation** de Apple (macOS 15+), paquetes de idioma descargados por el sistema. `AppleTranslationService`, `TranslationBridge`, `TranslationEngineSelector` (Opus-MT y LibreTranslate solo como comentarios).
- ~20 idiomas; pares sin inglés pivotan por inglés.
- **Coste:** ≈187 ms + 17,8 ms por palabra (en>es). p50 532 ms en en>es, 334 ms en es-ES>en. El puente no añade nada. → La mayor etapa de la latencia.
- Requiere firma con certificado de desarrollo (no ad hoc) y contexto SwiftUI.
- **Opciones de mejora** ([[Informe de latencia]]): medir `.lowLatency` (macOS 26.4+); traductor propio (Opus-MT ~75M, EuroLLM-1.7B en MLX con streaming y ucraniano, TranslateGemma); traducción en streaming de prefijos.
