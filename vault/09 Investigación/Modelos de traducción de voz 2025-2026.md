---
type: investigación
status: vigente
fecha: 2026-12-05
tags: [investigación, modelos, tts, traducción, 8gb]
summary: Repaso de modelos de traducción de voz en directo, TTS con clonación ligeros y opciones de Apple (2025–2026). Qwen3-LiveTranslate es solo API; Personal Voice solo inglés; la voz clonada que ya usamos (Qwen3-TTS 0.6B) es la mejor candidata ligera.
updated: 2026-12-06
---

# Modelos de traducción de voz 2025-2026

Volver a [[Investigación]] · Relacionado: [[Modelos TTS alternativos]] · [[Perfil para Macs de 8 GB]] · [[Qwen3-TTS para la voz clonada]]

> Investigación de un subagente (Haiku) con búsqueda web, 2026-12-05. Lo no verificado va marcado. **Corrección tras cruzarlo con el código:** la app ya usa `Qwen3-TTS-12Hz-0.6B-Base-8bit`, no el 1.7B; los ~5 GB medidos no son el modelo de voz (ver [[Memoria por perfil]]).

Investigación de solo lectura. Lo que no pude verificar en fuentes primarias va marcado como **[no verificado]**. Las cifras de RAM son estimaciones salvo que se indique otra cosa.

## Resumen

| Modelo | Tipo | Fecha | Pesos abiertos / licencia | ES | EN | Tamaño | Streaming / latencia reportada | Port Apple Silicon | Fuente principal |
|---|---|---|---|---|---|---|---|---|---|
| Qwen3-LiveTranslate (Flash / Flash-Realtime; 3.5 y 3.8 según terceros) | S2S live (API) | 2025–2026 | **No** (solo API de Alibaba) | [no verificado] | sí | n/d | ~2.8 s por token (Qwen3.5, según Alibaba) | No | [Alibaba Model Studio](https://help.aliyun.com/en/model-studio/model-qwen3-livetranslate-flash) |
| Qwen3-Omni-30B-A3B | Omni (voz+texto, habla de salida) | sep 2025 | Sí, Apache 2.0 | sí (entrada 19 idiomas, salida 10) [no verificado en detalle] | sí | 30B MoE (~60 GB bf16) | Streaming de voz según README | No verificado | [GitHub](https://github.com/QwenLM/Qwen3-Omni), [paper](https://arxiv.org/abs/2509.17765) |
| **Hibiki-Zero 3B** (Kyutai) | S2S simultáneo | feb 2026 (arXiv 2602.11072) | Sí, **CC BY-NC-SA 4.0 (no comercial)** | fuente ES → EN (solo X→EN) | destino | 3B | LAAL 3.1 s (ES→EN corto), 5.6 s (largo); End Offset 2.3–2.6 s | Sí, comunitario (INT4 ~2.7 GB, INT8 ~3.9 GB según Soniqo) [no verificado] | [HF](https://huggingface.co/kyutai/hibiki-zero-3b-pytorch-bf16), [arXiv](https://arxiv.org/html/2602.11072) |
| Hibiki (original) | S2S simultáneo | feb 2025 | Sí (licencia [no verificada]) | No (solo FR→EN) | sí | 1B / 2B | Ver paper ICML 2025 | **Sí, oficial MLX** (`kyutai/hibiki-1b-mlx-bf16`) | [Kyutai](https://kyutai.org/2025/02/10/hibiki.html) |
| SeamlessStreaming (Meta) | S2S/T2T streaming | 2023 | Sí (licencia [no verificada]; probablemente CC-BY-NC) | sí | sí | ~2.3B [no verificado] | ~2 s (Meta) | No verificado | [Meta](https://ai.meta.com/resources/models-and-libraries/seamless-communication-models/) |
| Canary-1B-v2 (NVIDIA) | ASR + traducción voz→texto | ago 2025 | Sí, licencia ambigua (NVIDIA dice permisiva; verificar) | sí (25 idiomas) | sí | 1B | Batch, no streaming verificado | No verificado | [arXiv 2509.14128](https://arxiv.org/html/2509.14128v2), [blog NVIDIA](https://blogs.nvidia.com/blog/speech-ai-dataset-models) |
| Parakeet-TDT-0.6B-v3 (NVIDIA) | ASR | ago 2025 | Sí, NVIDIA Open Model License | sí | sí | 0.6B | ASR, no traduce | Sí (comunidad, ya en la app) | [arXiv 2509.14128](https://arxiv.org/html/2509.14128v2) |
| Voxtral Realtime (Mistral) | ASR streaming | feb 2026 | Sí, Apache 2.0 | [no verificado] | sí | 4B | 480 ms de retardo, ~Whisper | No verificado | [arXiv 2602.11298](https://arxiv.org/abs/2602.11298) |
| TranslateGemma 4B/12B/27B (Google) | Texto→texto (MT) | 15 ene 2026 | Sí, Gemma Terms of Use ("open weights") | sí (55 idiomas) | sí | 4B / 12B / 27B | n/a | Ver HF [no verificado] | [Google](https://blog.google/innovation-and-ai/technology/developers-tools/translategemma/) |
| **Qwen3-TTS-12Hz-0.6B-Base** (Qwen) | TTS + clonación 3 s | ene 2026 [fecha de release no verificada] | Sí, **Apache 2.0** | **sí** | **sí** | ~0.9B por metadatos HF (nombre 0.6B) | "latencia extremo-a-extremo desde 97 ms" (Qwen, no independiente) | **Sí**: mlx-audio; port Swift con pico <2.0 GB (un paper) | [HF](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-0.6B-Base), [GitHub](https://github.com/QwenLM/Qwen3-TTS) |
| Qwen3-TTS-12Hz-1.7B-Base | TTS + clonación | ene 2026 | Sí, Apache 2.0 | sí | sí | 1.7B (bf16 4.23 GiB) | — | Sí (mlx-audio) | [HF](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-Base) |
| Chatterbox (Resemble AI) + ports MLX | TTS + clonación | 2025 | [no verificado] | sí (versión multilingüe) [no verificado] | sí | [no verificado] | [no verificado] | Sí, comunitario (`chatterbox-mlx`, `mlx-community/chatterbox-5bit`) | [HF](https://huggingface.co/ResembleAI/chatterbox) |
| NeuTTS-Air (Neuphonic) | TTS + clonación 3 s | 2025 | Sí, **Apache 2.0** | [no verificado; probablemente solo EN] | sí | ~0.5B (360M activos) | [no verificado] | GGUF Q8/Q4 (llama.cpp); sin port MLX verificado | [GitHub](https://github.com/neuphonic/neuTTS), [HF](https://huggingface.co/neuphonic/neutts-air) |
| CSM-1B (Sesame) | TTS conversacional | mar 2025 | Sí, Apache 2.0 | [no verificado] | sí | 1.55B (HF) | ~120 ms primer audio (comunidad, MLX int8) | Sí, comunitario (`mlx-community/csm-1b`, `senstella/csm-1b-mlx`) | [HF](https://huggingface.co/sesame/csm-1b) |
| Kyutai TTS 1.6B | TTS streaming | jul 2025 | Sí [licencia no verificada] | **no** | sí | 1.8B según HF | Streaming por "delayed streams" | Sí (Kyutai) [no verificado] | [Kyutai](https://kyutai.org/tts/), [HF](https://huggingface.co/kyutai/tts-1.6b-en_fr) |
| Orpheus 3B (Canopy Labs) | TTS LLM streaming | 2025 | Sí, Apache 2.0 | [no verificado] | sí | 3B | ~200 ms (README) | No oficial; GGUF de terceros | [GitHub](https://github.com/canopyai/Orpheus-TTS) |
| Kokoro-82M (hexgrad) | TTS (voces fijas, sin clonación) | dic 2024 | Sí, Apache 2.0 | sí | sí | 82M | — | Sí (ya usado en la app) | [HF](https://huggingface.co/hexgrad/Kokoro-82M) |
| Personal Voice (Apple) | Clonación de voz del usuario | 2023 (iOS/macOS 17+) | Propietario | **No** (solo inglés según Apple) | sí | sistema | — | Nativo | [Apple](https://support.apple.com/guide/mac-help/mchl4b5f02ec/mac) |
| Live Translation / Call Translation API (Apple) | Traducción de llamadas | WWDC25 (jun 2025) | Propietario | FaceTime 1 a 1: español (España) | sí | sistema | — | Nativo | [Apple newsroom](https://www.apple.com/newsroom/2025/06/apple-intelligence-gets-even-more-powerful-with-new-capabilities-across-apple-devices/) |

## 1. Traducción de voz simultánea (S2S / live)

**Qué es "Qwen Audio 3.1".** No encontré ningún modelo con ese nombre. La familia que mejor encaja es **Qwen3-LiveTranslate** de Alibaba: Qwen3-LiveTranslate-Flash (basado en Qwen3-Omni, 18 idiomas), Qwen3.5-LiveTranslate-Flash-Realtime (mayo 2026, 60 idiomas de entrada, voz de salida en 29, ~2.8 s) y, según fuentes secundarias, Qwen3.8-LiveTranslate (~2.3 s). **Son solo API de pago, sin pesos abiertos.** No pude confirmar que el español esté en la lista oficial de idiomas de los modelos realtime. Fuentes: [Alibaba Model Studio](https://help.aliyun.com/en/model-studio/model-qwen3-livetranslate-flash), [MarkTechPost](https://www.marktechpost.com/2026/05/20/alibaba-qwen-team-introduces-qwen3-5-livetranslate-flash-real-time-multimodal-interpretation-across-60-languages-at-2-8-second-latency/).

**Qwen3-Omni** (Alibaba, 22 sep 2025): pesos abiertos, **Apache 2.0**, variantes Instruct / Thinking / Captioner, MoE 30B con 3B activos. Es el único modelo omni abierto y de habla streaming de Qwen. Con 30B de parámetros no cabe en 8 GB ni cuantizado [estimación]. Fuentes: [GitHub](https://github.com/QwenLM/Qwen3-Omni), [paper](https://arxiv.org/abs/2509.17765). Ojo: Qwen2.5-Omni-3B tiene licencia de investigación no comercial.

**Kyutai Hibiki-Zero** (feb 2026, ICML 2026): el más relevante de la categoría para un Mac.
- Traduce **FR, ES, PT, DE → EN**. No traduce EN → ES: haría falta otro modelo para la dirección inversa.
- Entrenado sin datos alineados a nivel de palabra, con RL (GRPO) para bajar la latencia.
- Resultados ES→EN (Tabla 1 del paper): corto (Europarl-ST) ASR-BLEU 33.9, End Offset 2.3 s, LAAL 3.1 s; largo (Audio-NTREX-4L) ASR-BLEU 31.5, LAAL 5.6 s. Seamless en las mismas pruebas: 33.6 / 2.7 s y 25.2 / 6.5 s. El paper no publica Hibiki en español.
- **Licencia: CC BY-NC-SA 4.0 según la model card de Hugging Face (no comercial).** Un resumen de Soniqo dice CC-BY-4.0; la card oficial manda. Esto importa si la app se distribuye con fines comerciales.
- Original y necesita GPU CUDA en PyTorch. Versiones MLX comunitarias (`huybik/hibiki-zero-3b-mlx-q4`) requieren parches de moshi-mlx. Un guía de Soniqo cita INT4 ~2.7 GB e INT8 ~3.9 GB [no verificado].
- Hibiki (original, 2025) tiene **MLX oficial** de Kyutai (`kyutai/hibiki-1b-mlx-bf16`, 2B también), pero solo FR→EN.
- Fuentes: [HF Hibiki-Zero](https://huggingface.co/kyutai/hibiki-zero-3b-pytorch-bf16), [arXiv 2602.11072](https://arxiv.org/html/2602.11072), [HF MLX Hibiki](https://huggingface.co/kyutai/hibiki-1b-mlx-bf16/tree/main).

**Meta Seamless.** No encontré sucesor de SeamlessStreaming en 2025–2026. La familia sigue siendo la de 2023 (SeamlessM4T v2, SeamlessStreaming ~2 s de latencia según Meta). Fuente: [Meta](https://ai.meta.com/resources/models-and-libraries/seamless-communication-models/). Licencia [no verificada].

**Google.** No encontré un modelo abierto de traducción de voz simultánea en 2025–2026. TranslateGemma (15 ene 2026) es **solo texto** (4B/12B/27B, 55 idiomas, Gemma Terms of Use). El 4B está pensado para móvil y edge. Puede sustituir la fase de traducción si Apple Translation no basta, pero no hace voz. Fuente: [Google](https://blog.google/innovation-and-ai/technology/developers-tools/translategemma/).

**NVIDIA.** Canary-1B-v2 (ago 2025): ASR y traducción voz→texto en 25 idiomas (incluidos ES y EN) en un único modelo de 1B. Podría sustituir STT + traducción en una sola pasada. Licencia ambigua (verificar la ficha de HF) y no encontré port MLX ni medición de streaming. Canary-Qwen-2.5B es solo inglés. Parakeet-TDT-0.6B-v3 es solo ASR (ya lo tiene la app). Fuentes: [arXiv 2509.14128](https://arxiv.org/html/2509.14128v2), [NVIDIA](https://blogs.nvidia.com/blog/speech-ai-dataset-models).

**Mistral Voxtral Realtime** (feb 2026): ASR streaming de 4B, 13 idiomas, Apache 2.0, retardo de 480 ms. No encontré capacidad de traducción. Fuente: [arXiv 2602.11298](https://arxiv.org/abs/2602.11298).

**Moshi, StreamSpeech** y otros de 2024: quedan fuera de los 12 meses y no los revisé en esta investigación.

## 2. TTS y clonación ligeros (candidatos para <2 GB)

**Qwen3-TTS-12Hz-0.6B-Base** (Apache 2.0): el candidato más concreto.
- Clonación con 3 s de referencia, requiere transcripción de la referencia (`ref_text`). Idiomas: ZH, EN, JA, KO, DE, FR, RU, PT, ES, IT.
- Qwen informa de latencia extremo a extremo "desde 97 ms" (cifra del fabricante, sin medir en Mac).
- Memoria: el único dato es un paper sobre un port en Swift de MLX con pico <2.0 GB [no verificado en otros casos]. No encontré medición con mlx-audio. Hay que medirlo en la app.
- Port MLX: mlx-audio soporta Qwen3-TTS con variantes Base.
- Importante: el 1.7B Base (bf16 4.23 GiB) es lo que probablemente pesa ~5 GB en la app. El 0.6B debería ser bastante menor. Conviene confirmar qué checkpoint usa la app actualmente.
- Fuentes: [HF 0.6B Base](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-0.6B-Base), [HF 1.7B Base](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-Base), [mlx-audio](https://github.com/Blaizzy/mlx-audio).

**NeuTTS-Air** (Neuphonic, Apache 2.0): ~0.5B (360M activos). Clonación con 3 s de audio. Ejecutable en móvil/portátil; formatos GGUF Q8 y Q4 en Hugging Face. Tamaños GGUF de NeuTTS-Air no encontrados (los de NeuTTS-Nano son 253 MB Q8). Español [no verificado]. Fuente: [GitHub](https://github.com/neuphonic/neuTTS).

**Chatterbox** (Resemble AI): clonación zero-shot. Hay ports MLX comunitarios (`chatterbox-mlx` en PyPI, "hasta 2.4x más rápido"; `mlx-community/chatterbox-5bit`; versión multilingüe en fp16). Licencia, tamaño y memoria [no verificados]. Fuentes: [PyPI](https://pypi.org/project/chatterbox-mlx/), [HF](https://huggingface.co/ResembleAI/chatterbox).

**CSM-1B** (Sesame, Apache 2.0): TTS conversacional de 1.55B. Ports MLX oficiales de la comunidad. Latencia de primer audio ~120 ms (un usuario, int8, sin benchmark independiente). Clonación y español [no verificados]. Fuente: [HF](https://huggingface.co/sesame/csm-1b).

**Kyutai TTS 1.6B** (jul 2025): streaming de texto y audio simultáneos, pero **solo inglés y francés**. La clonación no está abierta: usa embeddings precalculados por motivos de abuso. Kyutai también publicó Pocket TTS de 100M, para CPU [sin verificar más]. Fuentes: [Kyutai](https://kyutai.org/tts/), [HF](https://huggingface.co/kyutai/tts-1.6b-en_fr).

**Orpheus 3B** (Canopy Labs, Apache 2.0): clonación zero-shot y streaming (~200 ms según README). Es 3B, así que no cabe en 2 GB sin cuantizar a 4 bits [estimación]. Sin port MLX oficial. Fuente: [GitHub](https://github.com/canopyai/Orpheus-TTS).

**Kokoro-82M** (hexgrad, Apache 2.0): sigue siendo el modelo abierto más ligero y el que ya usa la app. No tiene clonación (voces fijas). No encontré un sucesor de 2026 con pesos abiertos. Fuente: [HF](https://huggingface.co/hexgrad/Kokoro-82M).

## 3. Apple

**Personal Voice** (macOS, Apple Silicon):
- Según las fuentes de Apple (anuncio de 2023 y páginas de soporte), **solo está disponible en inglés**. No encontré ninguna lista oficial que incluya español. Fuente: [Apple Mac Help](https://support.apple.com/guide/mac-help/mchl4b5f02ec/mac).
- Uso: Live Speech y apps de terceros que el usuario autorice en Ajustes. Uso personal y no comercial según la ayuda de Apple. No he confirmado en la documentación de AVSpeechSynthesizer las condiciones de uso por apps de terceros.
- Calidad y estabilidad: en betas de iOS 26 hubo reportes de regresión (`AVSpeechSynthesisVoice` ignora voces elegidas y Personal Voice en "Mac (Designed for iPad)"). No encontré confirmación de que estén corregidos.
- Conclusión: como clonación de voz para español no sirve. Solo clonaría la voz del usuario en inglés.

**Translation framework** (`TranslationSession`): traducción de texto en el dispositivo. La documentación de Apple dice que se procesa en el dispositivo. Hay conflicto sobre la versión mínima de macOS (la página indica 15.0; un foro habla de macOS 26). Es lo que ya usa la app.

**Live Translation / Call Translation API** (WWDC25, junio 2025): Apple anunció una API para que apps de comunicación traduzcan llamadas. Live Translation en FaceTime 1 a 1 soporta español (España) junto con inglés (EE. UU./Reino Unido), francés, alemán y portugués (Brasil). Requiere Apple Intelligence. No encontré la documentación oficial de Call Translation API, sus idiomas ni si funciona en macOS con audio propio de una app. **Es la pieza más prometedora a verificar, porque podría sustituir toda la cadena en llamadas**, pero la información viene de prensa. Fuentes: [Apple newsroom](https://www.apple.com/newsroom/2025/06/apple-intelligence-gets-even-more-powerful-with-new-capabilities-across-apple-devices/), [Macworld/TechCrunch vía búsqueda](https://techcrunch.com/?p=3016764).

**Foundation Models framework** (macOS 26): acceso al LLM on-device de Apple. Sirve para texto, no para voz.

**No revisado en esta investigación:** `SpeechAnalyzer` / `SpeechTranscriber` (STT on-device de macOS 26) y el uso de memoria de las APIs de Apple.

## Lo más prometedor para Mac de 8 GB

1. **Qwen3-TTS-12Hz-0.6B-Base (MLX, Apache 2.0)** para sustituir la clonación de 1.7B. Es el único candidato que cubre ES y EN con clonación de 3 s, licencia permisiva y port MLX existente. Hay que medir el pico real en la app: solo hay un dato de un port distinto (<2.0 GB). Es la mejora de RAM más directa.
2. **Hibiki-Zero 3B (MLX INT4, ~2.7 GB estimado)** como traducción S2S completa en una dirección (ES→EN). Es la única alternativa abierta de voz a voz simultánea con ES. Limitaciones: solo ES→EN (hace falta otro modelo para EN→ES), **licencia no comercial**, y el pico de RAM con el resto de la cadena en 8 GB es dudoso. Sirve para evaluar, no para producto sin revisar la licencia.
3. **Canary-1B-v2 (NVIDIA, 25 idiomas incl. ES/EN)** para hacer STT y traducción en un solo modelo de ~1B en lugar de dos. Es la vía para reducir la cadena. Hay que verificar la licencia, buscar un port MLX o Core ML y medir latencia; ninguna de las tres cosas está confirmada en esta investigación.

Descartados para 8 GB: Qwen3-Omni (30B), Orpheus 3B, CSM-1B y Qwen3-LiveTranslate (solo API, sin pesos abiertos). Personal Voice no sirve para español.

**Punto a comprobar antes de decidir:** la Call Translation API de Apple. Si llega a macOS con audio propio, podría reemplazar la cadena completa sin modelos propios en RAM.

## Pendiente de verificar

- Idiomas oficiales de Qwen3-LiveTranslate realtime (si incluye ES).
- Licencia de Canary-1B-v2 y Chatterbox; español de NeuTTS-Air, CSM y Chatterbox.
- Memoria real de Qwen3-TTS 0.6B Base con mlx-audio en un Mac de 8 GB.
- Documentación de Call Translation API (idiomas, requisitos, macOS mínimo).
- Fecha exacta de release de Qwen3-TTS (los datos de esta investigación dicen enero 2026).
