---
type: plan
status: en curso
tags: [distribución, firma, notarización, release]
summary: Qué existe hoy para empaquetar y publicar la app y qué falta, paso a paso.
updated: 2026-12-06
---

# Distribución y lanzamiento

Volver a [[Brechas para el lanzamiento]] · Decisión base: [[Sin sandbox y firma de desarrollo]]

## Lo que existe
`scripts/build-release.sh` (de M5, v0.5.0): `xcodebuild archive` → `-exportArchive` con `ExportOptions.plist` (`developer-id`, hardened runtime) → `notarytool submit --wait` + `stapler` → `hdiutil` DMG. Entitlements: audio-input, speech-recognition, screen-capture. Info.plist generado (textos de permiso de micro y reconocimiento). `scripts/release-notes.md` describe la 0.5.0.

## Lo que falta
1. ✅ **Certificado Developer ID Application** (2026-12-05): «SANTIAGO PEREZ BARBER (8H8Q5Q22R6)», cuenta individual de pago, caduca 2028-01-04. Falta quitar `8A6PXCGB7U` del ajuste general del proyecto.
2. ✅ Perfil de `notarytool` `TranslateCallProfile` en el llavero (contraseña de app «TranslateCall»). **Falta** probar una notarización completa con MLX/CoreML embebidos.
3. Actualizar script: versión desde `MARKETING_VERSION`, notas desde CHANGELOG, `just release`.
4. **Actualizaciones:** Sparkle 2 (EdDSA, appcast) o similar.
5. **Primera ejecución sin nada instalado:** BlackHole (enlace/instalador), paquetes de idioma de Apple, modelos (Hugging Face; ¿mirror propio?), permisos.
6. Web mínima: descarga, requisitos, privacidad, ayuda, contacto.
7. Desinstalación limpia (modelos en `~/.cache/huggingface`, preferencias, perfiles de voz).
8. Opcional: Homebrew cask.

**Mac App Store:** no viable mientras la app necesite estar sin sandbox (BlackHole/captura). Reevaluar si se cambia BlackHole por Core Audio taps.
