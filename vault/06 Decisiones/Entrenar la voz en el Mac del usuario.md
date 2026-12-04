---
type: decisión
status: en espera
fecha: 2026-11-07
tags: [fine-tuning, qwen, privacidad]
summary: Si se afina Qwen3-TTS con la voz del usuario, se entrena en su propio Mac, fuera de horas y avisando; la voz no sale del equipo.
updated: 2026-12-04
---

# Entrenar la voz en el Mac del usuario

Volver a [[Decisiones]] · Investigación: [[Fine-tuning de Qwen3-TTS]]

**Decisión (usuario, 2026-11-07).** Afinar para latencia, memoria y calidad («Todo»). Primero con la voz del usuario, después para todos. **Local, no Colab**: la voz es biométrica (RGPD); lento está bien, de noche y avisando.

**Estado.** Spike funciona (época 5 buena) pero con pico de **24,8 GB** en un Mac de 24 GB → hace falta LoRA o lotes menores. **Bloqueado por las grabaciones del usuario** (`FineTune/recordings` vacía a 2026-12-04).
