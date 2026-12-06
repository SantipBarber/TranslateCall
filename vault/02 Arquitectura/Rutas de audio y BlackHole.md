---
type: arquitectura
status: vigente
tags: [audio, blackhole, coreaudio, rutas]
summary: Por dónde entra y sale cada sonido — micro, BlackHole, ScreenCaptureKit, auriculares — y qué configura el usuario.
updated: 2026-12-04
---

# Rutas de audio y BlackHole

Volver a [[Pipeline de traducción]] · Decisión: [[BlackHole como micrófono virtual]] · Componente: [[BlackHole]]

| Ruta | Origen → destino | Configura |
|---|---|---|
| Tu voz | Micro elegido en TranslateCall → STT | Usuario en la app (cambio en caliente desde F8.5.1) |
| Tu traducción | TTS → **BlackHole 2ch** → micro de la app de llamadas | Usuario en Zoom/Teams/Meet: micrófono = «BlackHole 2ch» |
| Su voz | App de llamadas → ScreenCaptureKit (audio de esa app) → STT | Elegir la app en la ventana principal |
| Su traducción | TTS → salida elegida («Su voz suena en…») | Ajustes; auriculares por defecto |
| Monitor (prueba) | Tu traducción también por la salida del sistema | Ajustes › Avanzado › Métricas |

**Asistente** ([[ui-first-run]]): comprueba permisos, que BlackHole 2ch existe (nombre o UID exactos), nivel del micro y que una frase llega de verdad a la entrada de BlackHole; luego un ensayo de traducción real. **No** puede comprobar todavía que la app de llamadas use BlackHole como micro (UI-F1).

**Trampas:** BlackHole no entrega muestras en silencio; nunca tocar formatos HAL; micros a otra frecuencia ([[Lecciones técnicas]]). Con 3 motores a la vez se vio sobrecarga `HALC_ProxyIOContext::IOWorkLoop` (M8).
