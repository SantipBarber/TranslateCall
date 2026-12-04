---
type: arquitectura
status: vigente
tags: [arquitectura, pipeline, audio]
summary: El recorrido completo de una frase en las dos direcciones, etapa por etapa, con los tipos Swift que intervienen.
updated: 2026-12-04
---

# Pipeline de traducción

Volver a [[Mapa del proyecto]] · Código: [[Mapa del código]] · Latencia por etapa: [[Historial de latencia]]

Cascada clásica **VAD → STT → traducción → TTS**, dos instancias en paralelo (saliente y entrante), orquestadas por `AudioCoordinator` ([[Sesión de llamada (AudioCoordinator)]]).

```mermaid
flowchart LR
  subgraph Saliente["Saliente: tú → la otra persona"]
    M[Micrófono<br/>AudioManager] --> EG[MicEchoGate]
    EG --> V1[VAD<br/>Silero / Energía]
    V1 --> S1[STT<br/>Apple · Parakeet · Whisper]
    S1 --> TC1[TurnCommitter]
    TC1 --> T1[Apple Translation]
    T1 --> CS1[ClauseSplitter]
    CS1 --> TTS1[TTS<br/>Voz clonada · Kokoro · AVSpeech]
    TTS1 --> BH[(BlackHole 2ch)]
    BH --> APP[App de llamadas]
  end
  subgraph Entrante["Entrante: la otra persona → tú"]
    APP2[App de llamadas] --> SC[ScreenCaptureKit<br/>SystemAudioCaptureService]
    SC --> V2[VAD] --> S2[STT] --> TC2[TurnCommitter] --> T2[Apple Translation] --> TTS2[TTS] --> AUR[Auriculares]
  end
```

## Etapas
| Etapa | Qué hace | Tipos | Notas |
|---|---|---|---|
| Captura saliente | Micro a 48 kHz → 16 kHz mono para los modelos; tap a la frecuencia del hardware | `AudioManager`, `SessionAudioStream` | Un stream por sesión ([[Lecciones técnicas]]) |
| Captura entrante | Audio de la app de llamadas | `SystemAudioCaptureService` (SCStream) | Necesita permiso de grabación de pantalla |
| Anti-eco | Silencia el micro mientras suena la traducción (modo altavoces) y descarta autoeco | `MicEchoGate`, `SelfEchoGuard`, `OutputRouteMonitor` | [[Eco y modo altavoces]] |
| VAD | Detecta inicio y fin de voz; trozos provisionales y finales | `VADProvider`, `SileroVADService`, `EnergyVADService`, `TentativeTracker` | [[Silero VAD]] |
| STT | Texto + confianza; descarta < 0,60 | `STTEngineSelector` → `AppleSpeechService` / `ParakeetSpeechService` / `WhisperSpeechService` | [[Apple Speech]] · [[Parakeet]] · [[WhisperKit]] |
| Turno | Traduce en el primer silencio, entrega al confirmar | `TurnCommitter` | [[Fin de turno y procesamiento anticipado]] |
| Traducción | Una sesión persistente por dirección | `TranslationEngineSelector` → `AppleTranslationService`, `TranslationBridge` | [[Apple Translation]] |
| Partir frase | ≥12 palabras → 2 partes | `ClauseSplitter`, `SentenceTranslation` | [[clause-split]] |
| TTS | Cola, fusión de frases, reintentos, respaldo, síntesis anticipada | `TTSEngineSelector`, `TTSPlaybackService`, `*UtteranceSynthesizer` | [[Qwen3-TTS]] · [[Kokoro]] · [[AVSpeech]] · [[Edge TTS]] |
| Salida | BlackHole (saliente) o salida elegida (entrante) | `TTSOutput` | [[Rutas de audio y BlackHole]] |
| Trazas | Evento por etapa con tiempos | `PipelineTracer`, `TracingDecorators` | [[Trazas y métricas]] |

## Respaldo y tolerancia a fallos
- TTS: si un motor falla o tarda (Qwen: 3 s al primer trozo), la frase sale con AVSpeech; tras 3 fallos se abre el *circuit breaker*.
- Traducción: un reintento con sesión reconstruida, luego se salta con aviso; watchdog de 5 s.
- VAD: Energía mientras Silero carga o si falla, recarga en segundo plano.
- Cola TTS: fusiona hasta 400 caracteres; aviso «la traducción va con retraso» a las 20 frases.
