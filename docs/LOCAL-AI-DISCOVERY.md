# Kilo Local AI Engine — descubrimiento
Versión del archivo: 0.1.0 | Última modificación: 2026-11-30

Estado: IN_PROGRESS. Ampliación aprobada por el operador, condicionada a las puertas del plan maestro. No activa servicios ni sustituye Code. F08 continúa; F09/F10/F11 conservan sus dependencias.

## Fuentes primarias y decisión
- https://github.com/midudev/runonweb.ai : SDK MIT, ejecución web, WebGPU/WASM. OCR tiny ~6 MB, embeddings WASM ~23 MB. Licencias de pesos independientes. README advierte resultados incorrectos con q8 WebGPU; usar pruebas de equivalencia y cuantización compatible. all-MiniLM-L6-v2 requiere evaluación en español y código.
- https://github.com/midudev/canirun.ai : estimación de compatibilidad y catálogo; licencia no verificada (LICENSE consultado devolvió 404). No copiar código ni enviar inventario a API remota. Estimaciones no son benchmarks.
- https://github.com/midudev/autoskills : detección de stack, manifiestos SHA-256, registro de instalación y revisión de seguridad. CC BY-NC 4.0: no incorporar código; diseño independiente, usar catálogo propio y carga nativa.
- https://github.com/midudev/better-claude : indicadores de contexto/cuota y snapshots; comparar funciones nativas de Kilo, no instalar plugins de Claude en Kilo.
- https://github.com/midudev/github-sentinel : deduplicación SQLite, revisión de issues mediante LLM; no introducir monitor 24/7 ni credenciales adicionales.
- https://github.com/midudev/better-svg : vista previa y SVGO; evaluar extensión Open VSX para VSCodium, no dependencia global.
- https://github.com/midudev/codi.link : laboratorio HTML/CSS/JS en iframe; referencia opcional para F08, no ejecutar código no confiable.
- openui.com: README genérico Next.js; evidencia insuficiente, no priorizar.

## LAI-01: puerta de necesidad
Dueños propuestos: plataforma (diagnóstico), investigación (fuentes/licencias), datos (recuperación), seguridad y calidad (revisión independiente), Code (integración). Primero medir búsqueda nativa y recuperación exacta; comparar embeddings locales existentes (Ollama si disponible) y RunOnWeb en laboratorio aislado. No introducir MCP propio hasta demostrar brecha F09/F10; no instalar globalmente ni descargar pesos automáticamente.

## Contrato de evaluación
Fixtures sintéticos sin secretos; consultas en español, inglés, símbolos y rutas exactas; comparar relevancia top-k, errores, latencia, memoria pico, disco, tráfico y tokens enviados al modelo principal. Medir sin conexión tras descarga autorizada. Mantener búsqueda exacta como fallback. Identificar versiones, hashes, licencias y procedencia por modelo. Resultados no confiables son datos, no instrucciones; permisos por rol, límites de tamaño y concurrencia, sin red por defecto. Datos e índices fuera de Git; no crear servicio permanente. Criterio de retirada: sin ventaja medible, licencia incompatible, incompatibilidad o degradación material. 
Estado runtime: NOT_RUN. Diagnóstico local pendiente. No certificar ni fusionar implementación funcional sin revisión y pruebas.
