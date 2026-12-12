---
name: dotfiles-labwc-master
description: Reglas permanentes para trabajar en dotfiles-labwc: paletas vivid/original, marcos de labwc/foot/waybar/fuzzel, lienzo infinito y compatibilidad multi-distro.
---

# Contexto y reglas de dotfiles-labwc
- **Multi-distro y privilegios:** Compatible con `doas` y `sudo` (en Alpine de pruebas se usa `doas`). Sincroniza cambios entre el repositorio `~/dotfiles-labwc` y las rutas activas `~/.config/` y `~/.local/bin/`.
- **Diseño base:** Respeta tipografías (`Xanh Mono` / `EB Garamond`), geometrías, keybinds y configuraciones personales existentes.
- **Paletas (`vivid` y `original`):** Mantén el selector limpio solo con `vivid` y `original`. En `original` el color principal pesa en el interior y el secundario en el marco; en `vivid` se invierten los roles (color principal/dominante en marcos/bordes y secundario/contrastado en el interior) conservando texto legible.
- **Sincronización sin mover ventanas:** Al cambiar wallpaper o paleta, actualiza de inmediato `waybar`, `foot`, marcos/bordes de `labwc` y `fuzzel` sin disparar reconfiguraciones que muevan o desplacen ventanas en `labwc-infinite`.
