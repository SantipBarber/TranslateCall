---
type: investigación
status: en espera
tags: [fin-de-turno, vad, poc, qs-2]
summary: Detectar que el hablante terminó por el sentido, no solo por el silencio. Tres PoCs; el mejor (LoRA sobre Qwen) no llega al criterio honrado. Falta data real de conversación.
updated: 2026-12-04
---

# Fin de turno semántico

Volver a [[Investigación]] · Backlog: QS-2 en [[Backlog M9]] · Fuentes: `specs/m9-product/qwen-streaming/research-end-of-turn.md`, `~/Desarrollo/poc-namo-turn/` (report.md, report2.md, report3_conclusion.md)

**Criterio de «suficientemente bueno»:** aceptar ≥80 % de frases completas manteniendo ≤5 % de frases cortadas juzgadas completas (CA@5).

| PoC | Qué | Resultado |
|---|---|---|
| 1 | Namo Turn Detector (Apache-2.0) zero-shot | **Falla**: AUC 0,41–0,46 (azar). 6 ms |
| 2 | LLMs pequeños por prompt (Qwen2.5-0.5B, Qwen3-0.6B/1.7B) | AUC 0,87 (es) / 0,90 (en), pero CA@5 0–69 % → no cumple. 17–40 ms |
| 3 | LoRA sobre Qwen + regla de última palabra | AUC 0,97–0,998; ES 100 %/5,3 %, EN 97,5 %/6,6 % con umbrales de validación → **casi**, no cumple el lado de cortes. <50 ms |

Descartados: LiveKit turn-detector (licencia), TEN y VAP (idiomas). Smart Turn v3.2 (BSD-2, 8 MB, audio) sin probar aquí.

**Errores típicos:** listas y números a medias, cortes tras verbo, contracciones de ASR sin apóstrofo. Una regla trivial de «última palabra funcional» queda cerca de los modelos.

**Cuello de botella:** datos reales de conversación con cortes reales. Notebook de Colab sin probar en GPU.

**Hoy:** pausa fija + [[Procesamiento anticipado del turno]] funciona; esto es mejora futura, no bloqueo.
