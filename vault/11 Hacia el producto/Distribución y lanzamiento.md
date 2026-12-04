---
type: plan
status: borrador
tags: [distribución, firma, notarización, release]
summary: Qué existe hoy para empaquetar y publicar la app y qué falta, paso a paso.
updated: 2026-12-04
---

# Distribución y lanzamiento

Volver a [[Brechas para el lanzamiento]] · Decisión base: [[Sin sandbox y firma de desarrollo]]

## Lo que existe
`scripts/build-release.sh` (de M5, v0.5.0): `xcodebuild archive` → `-exportArchive` con `ExportOptions.plist` (`developer-id`, hardened runtime) → `notarytool submit --wait` + `stapler` → `hdiutil` DMG. Entitlements: audio-input, speech-recognition, screen-capture. Info.plist generado (textos de permiso de micro y reconocimiento). `scripts/release-notes.md` describe la 0.5.0.

## Lo que falta
1. **Certificado Developer ID Application** en la cuenta de Apple Developer (¿la cuenta es de pago? dos Team ID en el proyecto: `8H8Q5Q22R6` y `8A6PXCGB7U` → unificar).
2. Perfil de `notarytool` en el llavero; probar notarización completa con las librerías MLX/CoreML embebidas (metallib, modelos compilados).
3. Actualizar script: versión desde `MARKETING_VERSION`, notas desde CHANGELOG, `just release`.
4. **Actualizaciones:** Sparkle 2 (EdDSA, appcast) o similar.
5. **Primera ejecución sin nada instalado:** BlackHole (enlace/instalador), paquetes de idioma de Apple, modelos (Hugging Face; ¿mirror propio?), permisos.
6. Web mínima: descarga, requisitos, privacidad, ayuda, contacto.
7. Desinstalación limpia (modelos en `~/.cache/huggingface`, preferencias, perfiles de voz).
8. Opcional: Homebrew cask.

**Mac App Store:** no viable mientras la app necesite estar sin sandbox (BlackHole/captura). Reevaluar si se cambia BlackHole por Core Audio taps.
