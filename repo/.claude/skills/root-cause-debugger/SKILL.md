---
name: root-cause-debugger
description: Guía la investigación y resolución definitiva de errores técnicos en scripts, servicios, compositores Wayland, Rust y sistemas Linux/BSD.
---

# Protocolo de depuración de raíz
1. **Aislar la causa real:** Verifica la cadena completa de ejecución (permisos, rutas activas vs repositorio, señales/recargas, procesos en segundo plano) antes de proponer cambios.
2. **Evitar efectos colaterales:** Comprueba que la solución no rompa el estado de sesión, geometrías ni compatibilidad entre distribuciones.
3. **Validar:** Indica qué archivos cambiaron, cuál era la causa raíz en lenguaje claro y los pasos exactos para comprobar el arreglo.
