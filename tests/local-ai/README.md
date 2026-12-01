# Laboratorio LAI — recuperación local
Versión del archivo: 0.1.0 | Última modificación: 2026-11-30

Ejecutar desde raíz: `node tests/local-ai/retrieval-baseline.mjs`.
Sin dependencias externas, red, lectura de proyectos ni escritura persistente. Corpus sintético español/inglés y símbolos exactos. La referencia lexical usa coincidencia de tokens normalizados; no equivale a búsqueda nativa Kilo/Serena. Dos consultas de paráfrasis intentan exponer límites lexicales. No ajustar fixtures después de observar resultados sin versionarlos.

Registrar SHA256 del fixture, identidad de Node, top1, recall@3, MRR@3 y latencia. Comparar después con capacidades nativas expuestas, RunOnWeb WASM/WebGPU únicamente ante necesidad demostrada, en idéntico corpus y consultas. Separar carga inicial de ejecución caliente; medir memoria pico, almacenamiento, tráfico, precisión, errores y tokens realmente enviados. No inferir ahorro de tokens desde recall.

Puerta: diagnóstico Windows y pruebas reales pendientes. No instalar paquetes ni descargar modelos de forma automática. Una mejora sintética no justifica MCP propio; evaluar corpus representativo autorizado, privacidad, licencias y revisión independiente antes de activación. Mantener búsqueda exacta para símbolos. No se modifica configuración global.
