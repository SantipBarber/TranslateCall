---
type: arquitectura
status: vigente
tags: [sesión, concurrencia, audiocoordinator]
summary: El orquestador de la llamada — ciclo de vida, pausa, ensayo, generaciones de sesión — y las reglas de concurrencia que lo mantienen correcto.
updated: 2026-12-04
---

# Sesión de llamada (AudioCoordinator)

Volver a [[Pipeline de traducción]] · Código: `TranslateCall/Core/Audio/AudioCoordinator*.swift` (9 ficheros, ~1 230 líneas)

`@MainActor final class AudioCoordinator` crea y conecta las dos direcciones, publica el estado para la UI y aplica:
- **Start:** comprobación previa (idiomas descargados, modelos en disco), calentamiento de traducción y de Qwen.
- **Pausa** ([[Pausa detiene ambas direcciones]]): `PauseGate`; lo oído en pausa se descarta al recibir.
- **Generación de sesión:** `sessionGeneration` evita que manejadores de una sesión vieja toquen la nueva (UI-B2).
- **Ensayo** (`+Rehearsal`, `SessionPhase.rehearsing`): sesión real solo saliente, invisible para el resto de la app ([[ui-first-run]]).
- Extensiones: `+Pipeline`, `+Translation`, `+Delivery`, `+Committer`, `+EchoGate`, `+Session`, `+Monitor`, `+Rehearsal`.

Capa de UI encima: `AudioViewModel` (394 líneas, al límite) y `CallSessionModel` (alertas, ventana, panel). Contenedor: `AppContainer` (raíz de dependencias, dueño de la ventana de traducción fuera de pantalla).
