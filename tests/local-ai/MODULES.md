# RunOnWeb — catálogo completo y continuidad
Versión: 0.1.3 | Fecha: 2026-12-01
Estado: SOURCE_REVIEWED, NO_INSTALL. Fuente fijada https://github.com/midudev/runonweb.ai/tree/878f193348e76af50d97c539972ef383f6be824e (README, packages/web/src/data/models.ts, exports del SDK). Tamaños de descarga orientativos declarados por upstream; no equivalen a RAM/VRAM. Licencias por variante pendientes de auditoría. Todos conservados; ninguno certificado en runtime real.

| Módulo | Función y uso | Descarga orientativa | Consideraciones |
|---|---|---|---|
| ocr | Extraer texto de capturas, planos escaneados y documentos | 6/31/139 MB | Tiny chino/inglés; small candidato para español; URLs directas y CDN en fuente fijada |
| embed | Recuperación semántica y contexto | 23 MB WASM / 45 MB WebGPU | MiniLM; evaluar español y código; upstream no expone modelPath; ajuste local OP-02 preparado, no activo |
| translate | Traducción de documentación e interfaces | 21–55 MB por par; variante multilingüe ~640 MB | Firefox Translations WASM; modelPath expuesto en rama de traducción por pares; verificar cierre completo |
| stt | Transcribir reuniones y notas de voz | tiny.en ~40 MB WASM / 150 MB GPU | Default inglés; variante Whisper multilingüe y language es para español; medir tamaño real |
| clean | Corrección y limpieza de transcripciones | ~365–413 MB | S1-mini; revisar términos de denominación y calidad en español |
| caption | Describir imágenes, capturas y assets | cientos de MB, cifras upstream difieren | LFM2.5-VL-450M, español entre idiomas; licencia con umbral de ingresos; puede alucinar |
| detect | Detectar objetos de imágenes | ~29 MB WASM | RF-DETR Nano; clases COCO, no sustituye inspección técnica |
| depth | Estimar profundidad visual | ~27 MB WASM / 50 MB GPU | Depth Anything V2 Small; no medición métrica certificada |
| remove-bg | Retirar fondos de assets | ~219 MB WASM | BEN2; WebGPU condicional según runtime; upstream reintenta en WASM, no admitir fallback no autorizado |
| classify | Clasificación semántica por etiquetas | ~750 MB o ~2.7 GB | Kev, evaluar precisión y español; cargar variante según misión |
| emoji | Sugerir emojis para contenido | ~4 MB WASM | text2emoji-tiny; función editorial opcional |
| tts | Generar voz para accesibilidad y presentaciones | ~28–326 MB según variante | KittenTTS inglés; Supertonic multilingüe incluye español, licencia OpenRAIL-M; verificar voces |
| image | Crear imágenes originales para diseño | ~3.4–3.9 GB WebGPU | Bonsai Image; evaluar GPU, licencia y recursos, sin excluir por tamaño |

## Fases de disponibilidad por módulo
SOURCE_REVIEWED -> PACKAGE_APPROVED -> CONNECTED_VERIFIED -> OFFLINE_VERIFIED cuando sea viable. Las dos verificaciones runtime son independientes: no exigir OFFLINE_VERIFIED para operar conectado de forma autorizada. No asumir que todas usan el cargador común. Registrar backend, variante, fuentes y licencia, recursos auxiliares, tamaño real, hashes, idioma, memoria pico, calidad, modo autorizado y resultado. Registrar UNAVAILABLE temporalmente con motivo; conservar catálogo. Un solo SDK especializado; no introducir otro motor por falta temporal de recursos.

Prioridad de preparación sugerida: OCR small, embeddings, traducción por pares y transcripción multilingüe por utilidad en español; después visión, voz y generación según demanda. Prioridad no es exclusión ni autorización de descarga. Kilo y herramientas externas conservan sus funciones online propias. No equiparar descargar pesos a enviar datos del usuario. Aislamiento técnico obligatorio para certificar modo offline; conexión autorizada y fuente aprobada para modo online/híbrido. No prometer disponibilidad permanente de funciones externas ni continuidad de agentes sin un modelo local efectivo.

LIRO-03: model-manager.mjs planifica disponibilidad de las trece familias en online/híbrido/offline, con backend explícito y evidencia de variante aportada por caller confiable. No instala ni activa; ver MODEL-MANAGER.md.

OP-02: preparación verificable de fuente para embed, sin instalación ni cambio de disponibilidad de los otros doce módulos. No extrapolar opciones de TextEmbedder a otros cargadores. Ver OP-02-RUNTIME.md.

OP-03: 13 interfaces de módulos revisadas en fuente fijada, criterios de validación individual y recursos auxiliares en OP-03-MODULE-VALIDATION.md. El catálogo no implica que la totalidad de las variantes/backends funcionen ni aprueba sus licencias. Todos los ensayos de inferencia real permanecen NOT_RUN.
