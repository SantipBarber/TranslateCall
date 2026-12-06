---
type: proceso
status: vigente
tags: [entorno, xcode, tcc, mac]
summary: Máquina, toolchain y trampas del entorno (TCC, caché de SwiftPM en volumen externo, Metal Toolchain, carga del Mac).
updated: 2026-12-04
---

# Entorno de desarrollo

Volver a [[Flujo de desarrollo]] · Guía completa: `docs/DEVELOPMENT_SETUP.md`

- **Máquina:** Mac mini M4, 24 GB (Mac16,10), macOS 27.2.x, Xcode 27.x. Es a la vez la máquina de CI pesada (`just pr`) y la de bench.
- **Caché de SwiftPM** enlazada a `/Volumes/SpBarberDev/Development/Caches/org.swift.swiftpm`. Si macOS TCC retira el acceso (pasa tras reiniciar Claude Code o la terminal), **todo build falla** con «Operation not permitted». Comprobar: `ls /Volumes/SpBarberDev/Development/Caches/org.swift.swiftpm`; el usuario vuelve a dar acceso al disco y reinicia.
- **Metal Toolchain:** tras actualizar Xcode puede faltar → `xcodebuild -downloadComponent MetalToolchain`. `xcrun -f metal` encuentra un stub aunque no esté; usa `xcrun metal --version`.
- **Firma:** certificado Apple Development (no ad hoc), lo exige el framework Translation. Ver [[Sin sandbox y firma de desarrollo]].
- **Preferencias de la app:** `plutil -p ~/Library/Preferences/com.spbarber.TranslateCall.plist` (`defaults read` desde la shell con sandbox da una caché vieja).
- **Inspeccionar la app sin grabación de pantalla:** AppleScript/AX (System Events `entire contents`, `AXPress`).
- **Ruido en las medidas:** Apple Intelligence (`generativeexperiencesd`) carga su modelo de 3B durante los bench; también renders de vídeo, grabaciones o modelos locales de otras sesiones. Repite las líneas raras.
- **Carga del Mac:** un solo trabajo pesado de RAM a la vez (fine-tuning, emulador, Docker, bench). Kernel panic por saturación el 2026-11-20. Ejecuta `carga-mac` antes.
- **Modelos descargados:** `~/.cache/huggingface/hub/` (Qwen3-TTS en `mlx-audio/…Qwen3-TTS-12Hz-0.6B-Base-8bit`, ~1,9 GB); caché del bench en `~/Library/Caches/TranslateCallBench/`.

Relacionado: [[Lecciones técnicas]]
