---
type: arquitectura
status: vigente
tags: [eco, audio, half-duplex]
summary: Cómo se evita que la traducción vuelva a entrar por el micro — auriculares por defecto, puerta de eco y filtro de autoeco.
updated: 2026-12-04
---

# Eco y modo altavoces

Volver a [[Pipeline de traducción]] · Decisión: [[Auriculares por defecto y filtro de eco]]

| Pieza | Cuándo actúa | Qué hace |
|---|---|---|
| Modo auriculares (defecto) | Siempre | Ambas direcciones vivas a la vez |
| `OutputRouteMonitor` | Detecta salida por altavoces | Sube el modo efectivo a «altavoces» aunque el usuario no lo marque |
| `MicEchoGate` | Modo altavoces | Rellena con ceros el micro mientras suena la traducción entrante + 300 ms (antes del VAD) |
| `SelfEchoGuard` | Siempre | Descarta un texto que solapa ≥0,8 en palabras con lo que acaba de sonar (0,6 durante o 2 s después), mín. 5 palabras, ventana 20 s |

Historia: M4 usaba half-duplex (`HalfDuplexManager`, 315 ms de transición), eliminado en F8.5.3. Pendiente estratégico: cancelación de eco acústica real (AEC), que permitiría altavoces sin cortar.
