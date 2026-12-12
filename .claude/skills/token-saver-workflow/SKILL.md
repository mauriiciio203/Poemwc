---
name: token-saver-workflow
description: Optimiza el consumo de tokens y contexto al explorar repositorios, ejecutar comandos, leer logs y editar código. Úsalo en tareas de programación, revisión de archivos y depuración.
---

# Reglas de ahorro de tokens
- Nunca leas directorios generados o pesados (`target/`, `node_modules/`, `.git/`, binarios, cachés).
- Antes de abrir archivos completos, localiza líneas exactas con búsqueda puntual (`rg` / `grep`) y lee solo el bloque necesario.
- Filtra las salidas de pruebas, compilación o logs mostrando únicamente errores, advertencias relevantes o el resumen mínimo.
- Al editar código, aplica cambios quirúrgicos en lugar de reescribir archivos largos sin necesidad.
- Responde de forma directa, sin introducciones largas ni repeticiones del enunciado.
