---
type: plan
status: en curso
tags: [roadmap, v1.0, plan]
summary: Fases desde la v0.10 actual hasta una v1.0 pública, con criterio de salida en cada fase.
updated: 2026-12-06
---

# Hoja de ruta hacia v1.0

Volver a [[Mapa del proyecto]] · Por qué: [[Brechas para el lanzamiento]] · Pendientes de decidir: [[Decisiones pendientes]]

> **2026-12-05:** decidido el primer usuario real: el propio usuario y 2–3 personas cercanas, en 2–4 semanas ([[Primer usuario real - tú y tu entorno]]). Las fases 0 y 1 son el objetivo inmediato; de la 2 en adelante sigue siendo borrador. Las fases van en orden, pero dentro de cada una se puede trabajar en paralelo.

| Fase | Objetivo | Trabajo principal | Criterio de salida |
|---|---|---|---|
| **0. Consolidar** | Cerrar lo empezado | Checklist M1–M13 del asistente; publicar v0.11.0; decisiones 1–3 de [[Decisiones pendientes]] (las 6–7 se aplazan); certificado Developer ID y build notarizado; medir el pico de memoria por perfil y elegir el perfil para Macs de 8 GB; instalable en los Macs de 2–3 personas cercanas | v0.11.0 etiquetada e instalada fuera de tu Mac |
| **1. Prueba de realidad** (2–4 semanas desde 2026-12-05) | Saber si funciona fuera del laboratorio | Tú y 2–3 personas cercanas; 3–5 llamadas reales de 30–60 min (ES↔EN, Teams/Zoom/Meet) midiendo memoria, CPU, cortes, latencia; instalación limpia en otro usuario de macOS y en otro Mac (ideal 16 GB / M1–M2); fijar requisitos mínimos | Lista de fallos reales priorizada; requisitos mínimos escritos |
| **2. Robustez** | Que no falle en llamadas | Arreglar lo que salga en la fase 1; arranque en frío; diagnóstico enviable; retirar o arreglar Edge; decidir fork (QS-7) | Llamada de 60 min sin intervención |
| **3. Distribuible** | Que otro lo instale solo | Developer ID + notarización + DMG + Sparkle; primera ejecución desde cero (BlackHole, modelos, permisos); UI-F1; licencias y privacidad; localización ES | DMG notarizado que una persona no técnica instala y usa siguiendo solo la app |
| **4. Beta privada** | Validar valor con usuarios | 5–15 testers (perfiles de [[Usuarios y casos de uso]]); canal de feedback; [[ui-voice-clone]]; medir uso y satisfacción | Métricas acordadas (p. ej. ≥70 % repetiría, ≥4/5) |
| **5. v1.0** | Lanzamiento | Web, modelo de negocio aplicado, alemán medido, pulido UI | Publicación |

**Aparcado conscientemente** hasta después de la beta: fine-tuning de voz, fin de turno semántico, Qwen 1.7B, traductor propio, iOS.

## Avance 2026-12-06 (fase 0)
- ✅ Developer ID y perfil de notarización.
- ✅ Memoria medida en el bench y diagnóstico en la app ([[memory-diagnostics]]).
- ⏳ Prueba en el MacBook de 8 GB de Nerea; perfil para 8 GB ([[Perfil para Macs de 8 GB]]); v0.11.0 notarizada; checklist M1–M13.
