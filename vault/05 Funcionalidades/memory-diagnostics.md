---
type: funcionalidad
status: hecho
hito: M9
pr: "#32"
fecha: 2026-12-06
aliases: [Diagnóstico de memoria]
tags: [memoria, diagnóstico, 8gb]
summary: Durante cada sesión la app anota en el registro (categoría Memory) el Mac, los motores de cada sentido, su memoria cada 5 s, los avisos de memoria y un resumen; sale por «Exportar logs…».
updated: 2026-12-06
---

# Diagnóstico de memoria

Volver a [[M9 Producto final]] · Por qué: [[Perfil para Macs de 8 GB]] · Cifras: [[Memoria por perfil]] · Componente: [[Sesión de llamada (AudioCoordinator)]]

Spec: `specs/m9-product/memory-diagnostics/`. PR #32, fusionada el 2026-12-06. Solo mide: no cambia el comportamiento ni la interfaz.

## Qué anota (categoría `Memory`, nivel `.notice`)

- `Machine <modelo> · <chip> · <N> GB RAM · <macOS>` al empezar.
- `Engines <outgoing|incoming> <VAD|STT|TTS|Translation> <motor>(<idioma>)`. La voz nombra el motor real dentro de `TTSPlaybackService`, p. ej. `[voiceClone, fallback avSpeech]`.
- `Memory footprint N MB · peak N MB` cada 5 s. La primera línea avisa de que los motores de Apple corren en procesos del sistema y no cuentan.
- `Memory pressure WARNING|CRITICAL · footprint N MB`.
- `Memory summary <duración> · peak · median · <n> samples · process peak N MB` al parar.

## Cómo usarlo

1. Llamada de al menos 10 minutos con el perfil que se quiera medir.
2. **Antes de cerrar la app:** Ajustes › Avanzado › «Exportar logs…».
3. Si macOS cerró la app (por ejemplo, por falta de memoria):
   `log show --last 2h --predicate 'subsystem == "com.spbarber.TranslateCall" AND category == "Memory"'`

## Piezas

`MemoryProbe` (`task_info`, `sysctl`), `MemorySessionMonitor` (muestreo con reloj inyectable, fuente de presión de memoria, resumen), y el cableado en `AudioCoordinator` (arranca tras activar la sesión y para en `stop()`, también en el ensayo del asistente).
