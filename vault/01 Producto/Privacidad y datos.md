---
type: producto
status: vigente
tags: [privacidad, rgpd, datos, seguridad]
summary: Qué datos toca la app, dónde se quedan y qué hay que actualizar antes de publicar (Edge TTS rompe el «nada sale del Mac»).
updated: 2026-12-04
---

# Privacidad y datos

Volver a [[Visión y propuesta de valor]] · Decisión: [[Todo en el dispositivo, nube opcional]] · Fuente: `docs/PRIVACY_SECURITY.md`

## Lo que se cumple hoy
- Audio, transcripción y traducción se procesan **en el Mac**. El audio de la llamada no se guarda.
- Perfiles de voz (referencia ~8 s + transcripción) en disco local, **cifrados con AES-256-GCM** (CryptoKit, clave en el Llavero; formato `.vpf`, F7.1, `VoiceProfileStore`).
- `Resources/PrivacyInfo.xcprivacy` declara cero recogida de datos.
- Sin telemetría ni analítica.
- Red: descarga de paquetes de idioma (Apple) y de modelos (Hugging Face) **solo cuando el usuario lo pide**.

## Excepción
- **[[Edge TTS]]** (opcional, consentimiento): envía **el texto traducido** a Microsoft (`speech.platform.bing.com`). Hoy no funciona (403, A27). `PRIVACY_SECURITY.md` sigue diciendo «no data leaves this device»: hay que corregirlo o retirar Edge.

## Pendiente antes de publicar
- Política de privacidad y términos reales (no existen; los correos `privacy@translatecall.app` del doc son marcadores).
- Revisar el resto de promesas del doc frente al código (el cifrado de perfiles sí está implementado).
- La voz es dato biométrico (RGPD art. 9): consentimiento explícito al grabar y borrado fácil.
- Informar al otro interlocutor: la llamada se transcribe/traduce localmente (recomendable avisar; requisitos legales según país).
- Licencias de modelos y de [[BlackHole]] (GPL-3.0) si se empaqueta. Ver [[Licencias y dependencias]].
