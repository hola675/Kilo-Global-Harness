# LIRO-01 — Responsable único por capacidad
Versión: 0.1.0 | Fecha: 2026-12-01
Estado: CANDIDATE, NO_INSTALL. Investigación documental, no auditoría integral de repositorios externos.

| Capacidad | Responsable candidato | Decisión |
|---|---|---|
| Agentes, herramientas, conversación y programación | Kilo nativo | Conservar; no duplicar orquestador |
| LLM local GGUF | Kilo Local Model Server | Verificar versión instalada; no añadir Ollama si no está disponible |
| OCR, embeddings, traducción, audio, visión y voz | RunOnWeb | Único SDK especializado; capacidades activadas individualmente tras validar necesidad, licencia y runtime |
| Búsqueda exacta y navegación | Kilo nativo | Serena/LSP solo para carencia estructural concreta; no duplicar índices |
| Caché, ranking híbrido | Laboratorio LAI | Retirar si Kilo cubre necesidad, mantener sin servicio hasta medir |
| Almacenamiento | SQLite del runtime | Solo si procede; no instalar segunda base |
| Admisión de recursos y selección de habilidades | Harness | Conservar política nativa y candidatos sujetos a evaluación |

## Investigación complementaria
- https://kilo.ai/docs/desktop/features/local-inference : servidor GGUF nativo; exposición real no verificada. https://github.com/Kilo-Org/kilocode/blob/main/packages/kilo-docs/pages/customize/context/codebase-indexing.md : indexación semántica documentada; no asumir que la extensión y Desktop comparten exposición. Medir primero; no habilitar pipeline redundante.
- https://github.com/midudev/runonweb.ai : candidato único. https://github.com/midudev/runonweb.ai/blob/main/MODELS.md : inventario y licencias declarados, validar cada peso. SDK con carga remota por defecto en referencia fijada. https://huggingface.co/docs/transformers.js/custom_usage : recursos locales y opciones de carga; no usar como segundo motor; verificar que la versión fijada del SDK permite configuración realmente efectiva. Si no, bloquear ejecución real hasta resolver de forma mínima y auditable.
- https://github.com/tobi/qmd : BM25, RRF, recuperación y reranking, pero motor GGUF propio. Referencia conceptual, no instalar ni añadir expansión/reranker por defecto; medir solo técnicas deterministas ante brecha.
- https://github.com/mozilla/pdf.js : candidato para extraer capa textual y renderizar páginas PDF sin IA. OCR RunOnWeb solo cuando no existe texto utilizable. No incorporar si extracción nativa basta.
- https://github.com/mwilliamson/mammoth.js : candidato para extraer texto de DOCX sin LLM; no renderizar HTML no confiable ni resolver referencias externas. No incorporar si extracción nativa basta.
- https://github.com/ajv-validator/ajv : validación JSON Schema, no IA; usar solo si los contratos existentes no cubren necesidad. No instalar por rutina.

## Puertas
Inventariar capacidades de Kilo realmente expuestas y autorizadas; ejecutar pruebas negativas y comparar rendimiento. No descargar modelos ni librerías, editar configuración Desktop, exponer servicios o adoptar código externo hasta auditoría de versión, licencia, integridad, coste y alcance. F09/F10/F11 conservan sus puertas. Si no hay brecha, descartar. Si una capacidad no está disponible, declarar BLOCKED o degradar a herramienta nativa suficiente; no activar un segundo motor silenciosamente. No sustituir fallback lexical determinista por otro proveedor IA.
