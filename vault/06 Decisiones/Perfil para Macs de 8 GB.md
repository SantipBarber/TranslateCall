---
type: decisión
status: provisional
fecha: 2026-12-05
tags: [producto, memoria, motores, voz]
summary: En Macs de 8 GB el reconocimiento será Apple Speech, optimizado al máximo; la voz clonada se intentará conservar limitando memoria. Entrenar la voz fuera del Mac es aceptable; las conversaciones nunca salen del Mac.
updated: 2026-12-06
---

# Perfil para Macs de 8 GB

Volver a [[Decisiones]] · Origen: [[Primer usuario real - tú y tu entorno]] · Cifras: [[Memoria por perfil]]

## Contexto

Al menos una de las primeras personas usuarias (Nerea) tiene un MacBook Neo con 8 GB (A18 Pro). Medido en el bench (Mac mini de 24 GB, 2026-12-05): el perfil mejor (Parakeet + voz clonada) usa 4,9 GB de mediana y 5,7 GB de pico. Con macOS y la app de videollamada, en 8 GB no cabe.

## Decisión (usuario, 2026-12-05)

- **Reconocimiento:** en 8 GB, **Apple Speech** (ya local), que hay que optimizar al máximo.
- **Voz:** el modelo de voz clonada (Qwen3-TTS 0.6B en 8 bits) pesa menos de 1 GB. La memoria se va en Parakeet y en la caché de MLX. Se intentará que la voz clonada quepa limitando esa caché, antes de renunciar a ella.
- **Privacidad:** entrenar o clonar la voz con frases de ejemplo en un servidor de terceros (Colab o similar) es aceptable. **Las conversaciones nunca salen del Mac.** Matiza [[Todo en el dispositivo, nube opcional]] y [[Entrenar la voz en el Mac del usuario]].

## Pendiente

- Medir con el [[memory-diagnostics|diagnóstico de memoria]] en el MacBook de Nerea (llamadas de 10 min con básico, Kokoro y voz clonada).
- Experimento: límite de caché de MLX y Apple Speech en vez de Parakeet ([[Backlog M9]]).
- Con esas cifras, la app elegirá el perfil según la RAM (siguiente PR).
