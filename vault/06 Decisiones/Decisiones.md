---
type: índice
status: vigente
tags: [decisiones]
summary: Índice de decisiones de producto y arquitectura, con fecha y estado.
updated: 2026-12-06
---

# Decisiones

Volver a [[Mapa del proyecto]] · Pendientes de decidir: [[Decisiones pendientes]]

```base
filters:
  and:
    - file.inFolder("06 Decisiones")
    - type == "decisión"
views:
  - type: table
    name: Decisiones
    order: [file.name, fecha, status, summary]
    sort:
      - property: fecha
        direction: ASC
```

## Por tema
- **Producto:** [[Todo en el dispositivo, nube opcional]] · [[Prioridad de idiomas ES EN DE]] · [[Ucraniano en cascada básica]] · [[Español de España y de Latinoamérica por separado]] · [[Entrenar la voz en el Mac del usuario]] · [[Primer usuario real - tú y tu entorno]] · [[Perfil para Macs de 8 GB]]
- **Audio y llamadas:** [[BlackHole como micrófono virtual]] · [[Sin sandbox y firma de desarrollo]] · [[Auriculares por defecto y filtro de eco]] · [[Pausa detiene ambas direcciones]]
- **Motores:** [[TranslationBridge en ventana fuera de pantalla]] · [[Qwen3-TTS para la voz clonada]] · [[Referencia de voz corta]] · [[Fork de mlx-audio-swift]] · [[Modelos solo si están en disco]] · [[Umbral de confianza STT 0.60]]
- **Latencia:** [[Medir antes de optimizar]] · [[Procesamiento anticipado del turno]] · [[Partir frases largas]]
