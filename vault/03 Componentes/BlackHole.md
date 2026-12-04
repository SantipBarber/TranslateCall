---
type: componente
status: vigente
etapa: Ruta de audio
licencia: "GPL-3.0"
ubicación: driver del sistema
tags: [componente, audio, driver, blackhole]
summary: Driver de audio virtual que convierte la voz traducida en un micrófono para la app de llamadas; lo instala el usuario.
updated: 2026-12-04
---

# BlackHole

Volver a [[Componentes]] · Decisión: [[BlackHole como micrófono virtual]] · Rutas: [[Rutas de audio y BlackHole]]

- Existential Audio **BlackHole 2ch**, 48 kHz. Se instala aparte (`brew install blackhole-2ch` o .pkg). La app lo detecta por nombre o UID exactos (`BlackHoleDevice`).
- **Licencia GPL-3.0:** redistribuirlo dentro del instalador obliga a revisar cumplimiento; pedir que lo instale el usuario lo evita, pero añade fricción. Alternativas: driver propio (AudioServerPlugIn), o Core Audio taps / dispositivos agregados de macOS 14.2+ — **por investigar** ([[Brechas para el lanzamiento]]).
- Comportamiento: no entrega muestras en silencio.
- Riesgo de producto R4 del roadmap: «usuarios no instalan BlackHole».
