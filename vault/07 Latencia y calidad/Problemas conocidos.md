---
type: pendiente
status: vigente
tags: [bugs, known-issues]
summary: Problemas conocidos abiertos que afectan al uso o a los tests (A27 Edge 403, A30 isSpeaking tardío, descargas parciales, inestabilidad de voice-pitch…).
updated: 2026-12-04
---

# Problemas conocidos

Volver a [[Backlog M9]]

| Id | Problema | Impacto | Mitigación |
|---|---|---|---|
| A27 | **Edge TTS responde 403** desde 2026-10-17 | El único motor en la nube no funciona; aparece como «No disponible temporalmente» | Arreglar o retirar ([[Edge TTS]]); UI-S1 |
| A30 | Desde macOS 27.2, `isSpeaking` pasa a falso 190–280 ms tarde | Un test de integración marcado `withKnownIssue` | Medir si es HAL o salto al main actor |
| A28 | El host de tests de integración salió a mitad una vez (modo altavoces) | Posible falso rojo en `just pr` | Vigilar |
| — | Cuelgue intermitente del host de tests (SIGSEGV en `objc_release`), visto 2 veces en el bench | Falso rojo | Sospecha: cierre por línea de `TranslationHostWindow` |
| A29 | `LanguagePairManagerTests` usa `UserDefaults.standard` en suite paralela | Inestable 1/4 | Pasar a `ScratchDefaults` |
| — | Descarga cancelada del clon deja carpeta parcial (661 MB) que puede contar como «en disco» | Fallo al cargar el modelo | Diseñar limpieza al cancelar |
| — | `voice-pitch` falla ~2/5 a ±12 % | Rojo intermitente | Decidir tolerancia |
| QS-1 | La generación de mlx-audio no se puede cancelar: la puerta drena hasta 5–8 s | La frase siguiente cae a AVSpeech | Fallo rápido `gateBusyAbandoned` |
| — | Arranque en frío: primera frase 2,1–3,8 s pese al calentamiento | Primera impresión lenta | Revisar calentamiento |
| UI-S2 | Las descargas muestran barra indeterminada | UX | Progreso real |
| — | El log exportado muestra el locale como `<private>`; ningún log dice qué motor STT/TTS está activo | Soporte difícil | Añadir trazas |

Historia: BUG-1 (traducción vacía con idioma recién descargado) resuelto por F8.5.4; BUG-2 (sin voz AVSpeech en ucraniano) mitigado (macOS 26.2 trae voz uk; Edge como alternativa).
