---
type: producto
status: vigente
tags: [ui, ux, diseño]
summary: Cómo es la app para el usuario tras el rediseño de M9 — ventana de preparación, panel en llamada, barra de menús, Ajustes y asistente de primera ejecución.
updated: 2026-12-04
---

# Experiencia de usuario

Volver a [[Visión y propuesta de valor]] · Spec: `specs/m9-product/ui-redesign/design-brief.md` · Prototipo: `design/translatecall.pen` (42 pantallas claro/oscuro, abrir solo con pencil)

## Principios (usuario, 2026-10-17)
- **Sencillez tipo Teams:** elige app de llamadas (la detecta o la abre), tu idioma y el suyo; modelos automáticos.
- **Privacidad visible:** etiqueta «En el dispositivo»; nube solo en Avanzado con consentimiento.
- **Discreción en llamada:** panel pequeño que no roba el foco; sin modales durante la llamada.
- Modo oscuro en todo; ningún texto desbordado.

## Pantallas (implementadas)
| Pantalla | Qué hace | Feature |
|---|---|---|
| Ventana de preparación (420 pt) | App de llamadas, par de idiomas, «Usar mi voz», Start | [[ui-core]] |
| Panel de estado flotante | Compacto/expandido, estado por dirección, transcripción, avisos | [[ui-core]] |
| Barra de menús | Estado, Start/Pause/Stop sin ventana | [[ui-core]] |
| Hoja «Avanzado…» por par | Modelos probados, recomendado preseleccionado, descargas en la fila | [[ui-settings]] |
| Ajustes: General, Voces, Avanzado | Ritmo (partir frases), perfiles de voz, voz estándar por idioma, VAD, métricas, exportar logs | [[ui-settings]] |
| Asistente de primera ejecución | Permisos → BlackHole → micro de la app de llamadas → prueba real con ensayo de traducción | [[ui-first-run]] |
| Grabación de voz guiada | Texto en pantalla, aviso de nivel bajo | [[qwen-streaming]] (provisional) |

## Falta
- **Feature 4 `ui-voice-clone`**: flujo de teleprompter con pausas marcadas (‖), comprobaciones en vivo, escuchar y guardar. **Sin spec.**
- Etiqueta de latencia en el panel (UI-L1).
- Pulido pendiente: UI-B6/B7/B8/B10/B11/B12, UI-S6 (localización, VoiceOver). Ver [[Backlog M9]].
- **Localización** al español y otros idiomas (la UI está en inglés).
