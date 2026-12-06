---
type: medición
status: vigente
fecha: 2026-12-05
tags: [memoria, bench, 8gb]
summary: Memoria del proceso por perfil del bench (Mac mini M4 24 GB): básico 85 MB de mediana y 1,85 GB de pico; mejor (Parakeet + voz clonada) 4,9 GB de mediana y 5,7 GB de pico.
updated: 2026-12-06
---

# Memoria por perfil

Volver a [[Benchmark (tcbench)]] · Decisión: [[Perfil para Macs de 8 GB]] · Herramienta en la app: [[memory-diagnostics]]

## Medición 2026-12-05 (bench, Mac mini M4 24 GB, Mac en reposo)

Medido con `footprint` sobre el proceso de test del bench (`just bench pr basic|best`), una muestra cada 2 s.

| Perfil | Motores | Mediana | p90 | Pico |
|---|---|---|---|---|
| básico | Apple Speech + Apple Translation + AVSpeech | 85 MB | — | 1,85 GB (breve) |
| mejor | Parakeet + Apple Translation + voz clonada Qwen3-TTS 0.6B 8 bits | 4,87 GB | 5,29 GB | 5,73 GB |

## Lectura

- Los motores de Apple corren en procesos del sistema: su memoria no aparece aquí.
- Faltan Kokoro, la interfaz de la app y una app de videollamada al lado.
- El modelo de voz clonada pesa menos de 1 GB, así que la mayor parte del perfil mejor es Parakeet y, probablemente, la caché de MLX. Experimento pendiente en [[Backlog M9]].
- En 8 GB (unos 3 GB para macOS y 0,5–1,5 GB para la videollamada) el perfil mejor tal cual no cabe.

## Próxima medición

Llamadas reales en el MacBook de Nerea (8 GB) con [[memory-diagnostics]]: básico, Kokoro y voz clonada, al menos 10 min cada una.
