---
name: code-quality-auditor
description: Audita scripts de shell, código Rust y archivos de configuración multi-distro para garantizar portabilidad, manejo seguro de privilegios y cero regresiones.
---

# Checklist de calidad y portabilidad
- Soporta tanto `doas` como `sudo` detectando cuál está disponible en el sistema sin asumir uno fijo.
- Evita prompts interactivos bloqueantes dentro de menús gráficos o lanzadores (`fuzzel`, `waybar`, scripts de sesión).
- Mantén compatibilidad multi-distro (Alpine, Arch, Artix, Void, Chimera, NixOS, Debian, BSD) evitando dependencias exclusivas de systemd cuando exista alternativa portable.
- Verifica sintaxis (`sh -n` / `cargo check`) antes de entregar cambios.
