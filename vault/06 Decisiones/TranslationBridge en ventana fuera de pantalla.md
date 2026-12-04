---
type: decisión
status: vigente
fecha: 2026-10-07
tags: [traducción, apple-translation, swiftui]
summary: Una sesión de traducción persistente por dirección, alojada en una ventana fuera de pantalla propiedad de AppContainer; calentamiento al pulsar Start.
updated: 2026-12-04
---

# TranslationBridge en ventana fuera de pantalla

Volver a [[Decisiones]] · Componente: [[Apple Translation]] · Feature: [[M8.5 Estabilización]] (F8.5.4, PR #7)

**Contexto.** La API de traducción de Apple solo da una `TranslationSession` dentro de una vista SwiftUI con `.translationTask()`. Antes la sesión vivía en la ventana principal: al cerrarla se perdía la traducción (y causaba BUG-1 con idiomas recién descargados).

**Decisiones del usuario (F8.5.4):**
- D-2: los puentes viven en una `TranslationHostWindow` fuera de pantalla, propiedad de `AppContainer`.
- D-3: las descargas de idioma van por `.translationTask` en la `LanguagePairView` visible (una ventana oculta no puede mostrar la hoja del sistema).
- D-4: una sesión persistente por dirección sobre una cola FIFO.
- D-1: si falla una frase, un reintento con sesión reconstruida; luego se salta con aviso no modal.
- D-5: timeout de 5 s. D-7: `TranslationSession` directa de macOS 26 fuera de alcance.

**Medido (puerta D-6).** Crear sesión cuesta 10–20 ms; la traducción está limitada por inferencia (~250–280 ms). La ganancia real fue el **calentamiento en Start** (primera frase 1,1 s → ~400 ms). En 2026-11-13 se midió que el puente añade ≈0 ms frente a la API directa: el coste es de Apple (≈187 ms + 17,8 ms/palabra en en>es).

**Consecuencias.** Hubo que arreglar efectos de una ventana «siempre visible»: menú «Abrir ventana», Dock, Cmd-H.
