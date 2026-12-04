---
type: proceso
status: vigente
tags: [lecciones, audio, swift, tests, xcode]
summary: Trampas aprendidas a base de romper cosas — CoreAudio/AVAudioEngine, concurrencia Swift 6, tests y Xcode.
updated: 2026-12-04
---

# Lecciones técnicas

Volver a [[Flujo de desarrollo]] · Contexto: [[Rutas de audio y BlackHole]]

## Audio (CoreAudio / AVAudioEngine)
- **Nunca escribir `kAudioUnitProperty_StreamFormat` en la unidad HAL de entrada.** El 2026-10-03 colgó `coreaudiod`; solo se recupera con `sudo killall coreaudiod` o reinicio. Pon un timeout a toda sonda de audio manual.
- **Micrófono no predeterminado:** `inputNode` sigue informando el formato del micro por defecto. Un micro a otra frecuencia queda mudo o el tap lanza excepción. Arreglo (PR #4): instalar el tap a la frecuencia del hardware (`inputNode.inputFormat`), canales = min(cliente, hw).
- Tras `setCurrentDevice` en el AUHAL, esperar unos ms antes de leer formatos o instalar el tap (PR #30).
- **BlackHole 2ch a menudo no entrega muestras mientras nada suena en él:** nunca exigir muestras en silencio.
- `playerNode → mixer` con `format: nil` resuelve a estéreo; los buffers mono de TTS revientan. Reconectar con el formato del primer buffer.
- `AVAudioConverter.convert(to:from:)` no convierte frecuencia: usar la API con callback.
- El SRC de CoreAudio tiene ~16 muestras de retardo «en caliente»: margen de 8 frames en aserciones.
- `AVAudioFile` debe crearse con el formato del primer buffer.
- Ruido `HALC_ShellObject … -10877` en consola: inofensivo.

## Concurrencia (Swift 6, `SWIFT_DEFAULT_ACTOR_ISOLATION=MainActor`)
- **`AsyncStream` admite un solo iterador:** se recrean por sesión (`startCapture()` devuelve el stream de la sesión).
- Los `nonisolated(unsafe)` que el compilador marca como innecesarios **son necesarios**: no quitarlos. opengrep prohíbe `nonisolated(unsafe)` nuevo en `Core/STT` y `Core/Translation`.
- `configureEngine()` debe ser `nonisolated` o el tap hereda `@MainActor` y falla en el hilo de audio.
- **Carreras de sesión:** comprobar `sessionGeneration` en `defer` de manejadores; decidir la pausa al recibir, no al entregar (PR #21, #22).
- La generación en streaming de mlx-audio **no se puede cancelar**: la puerta `MLXInferenceGate` se mantiene cerrada todo el stream (QS-1).

## Tests
- **Los unitarios nunca tocan modelos MLX reales:** dos inferencias Qwen3 solapadas tumban el proceso.
- Nada de `sleep` fijos de 50–100 ms: esperar a que termine con límite (`finish(_:within:)`); límites generosos (10 s) en el tier completo.
- Fuentes de nivel falsas: guardar las muestras emitidas antes de `start()`.
- Tests nuevos usan `ScratchDefaults.make(label)`, nunca `UserDefaults(suiteName:)` (dejaba ~20 000 plists en `~/Library/Preferences`, PR #25).
- Los techos de latencia de traducción en integración fallan con el Mac cargado (Spotlight, vídeo, otra sesión): repetir antes de sospechar del código.
- `cmd | grep -q` con `pipefail` da SIGPIPE falsos: captura primero a una variable.

## Xcode y build
- Xcode 27 ignora `selectedTests`/`skippedTests`/tags del xctestplan con Swift Testing → `-only-testing`/`-skip-testing` en el justfile.
- `xcodebuild` no pasa variables de entorno al test host → rutas derivadas de `#filePath`; las de runner con prefijo `TEST_RUNNER_`.
- Las previews no se capturan sin pantalla: renderizar con `NSHostingView` en ventana fuera de pantalla (Form y ScrollView salen en blanco con `ImageRenderer`).
- Presupuesto de líneas (SwiftLint): `AudioCoordinator+Pipeline.swift` va a ~398/400; código nuevo en extensiones.
- EventSource 1.4.1 rompía el build con Xcode 27.1 (escaneo de dependencias Clang); arreglado subiendo a 1.5.1 (PR #13).

## Traducción de Apple
- Necesita contexto SwiftUI (`.translationTask`). La hoja de descarga se ancla a la vista con el modificador: una ventana oculta no puede mostrarla. Ver [[TranslationBridge en ventana fuera de pantalla]].
