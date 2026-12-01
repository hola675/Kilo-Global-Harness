# LIRO-01 — Responsable único por capacidad
Versión: 0.8.0 | Fecha: 2026-12-01
Estado: CANDIDATE, NO_INSTALL. Investigación documental, no auditoría integral de repositorios externos.

| Capacidad | Responsable candidato | Decisión |
|---|---|---|
| Agentes, herramientas, conversación y programación | Kilo nativo | Conservar; no duplicar orquestador |
| LLM local GGUF | Kilo Local Model Server | Verificar versión instalada; no añadir Ollama si no está disponible |
| Trece módulos especializados: OCR, embeddings, traducción, audio, visión, voz y generación de imágenes | RunOnWeb | Único SDK especializado; capacidades activadas individualmente tras validar necesidad, licencia y runtime |
| Búsqueda exacta y navegación | Kilo nativo | Serena/LSP solo para carencia estructural concreta; no duplicar índices |
| Caché, ranking híbrido | Laboratorio LAI | Retirar si Kilo cubre necesidad, mantener sin servicio hasta medir |
| Almacenamiento | SQLite del runtime | Solo si procede; no instalar segunda base |
| Admisión de recursos y selección de habilidades | Harness | Conservar política nativa y candidatos sujetos a evaluación |

## Investigación complementaria
- https://kilo.ai/docs/desktop/features/local-inference : servidor GGUF nativo; exposición real no verificada. https://github.com/Kilo-Org/kilocode/blob/main/packages/kilo-docs/pages/customize/context/codebase-indexing.md : indexación semántica documentada; no asumir que la extensión y Desktop comparten exposición. Medir primero; no habilitar pipeline redundante.
- https://github.com/midudev/runonweb.ai : candidato único. https://github.com/midudev/runonweb.ai/blob/main/MODELS.md : inventario y licencias declarados, validar cada peso. SDK con carga remota por defecto en referencia fijada. https://huggingface.co/docs/transformers.js/custom_usage : recursos locales y opciones de carga; no usar como segundo motor; verificar que la versión fijada del SDK permite configuración realmente efectiva. Si no, bloquear únicamente ejecución offline real hasta resolver de forma mínima y auditable; evaluar ejecución conectada con autorización y controles propios.
- https://github.com/tobi/qmd : BM25, RRF, recuperación y reranking, pero motor GGUF propio. Referencia conceptual, no instalar ni añadir expansión/reranker por defecto; medir solo técnicas deterministas ante brecha.
- https://github.com/mozilla/pdf.js : candidato para extraer capa textual y renderizar páginas PDF sin IA. OCR RunOnWeb solo cuando no existe texto utilizable. No incorporar si extracción nativa basta.
- https://github.com/mwilliamson/mammoth.js : candidato para extraer texto de DOCX sin LLM; no renderizar HTML no confiable ni resolver referencias externas. No incorporar si extracción nativa basta.
- https://github.com/ajv-validator/ajv : validación JSON Schema, no IA; usar solo si los contratos existentes no cubren necesidad. No instalar por rutina.

## Puertas
Inventariar capacidades de Kilo realmente expuestas y autorizadas; ejecutar pruebas negativas y comparar rendimiento. No descargar modelos ni librerías, editar configuración Desktop, exponer servicios o adoptar código externo hasta auditoría de versión, licencia, integridad, coste y alcance. F09/F10/F11 conservan sus puertas. Si no hay necesidad actual, mantener en catálogo sin activar; no introducir duplicados. Si una capacidad no está disponible, declarar BLOCKED o degradar a herramienta nativa suficiente; no activar un segundo motor silenciosamente. No sustituir fallback lexical determinista por otro proveedor IA.

## Política de continuidad online, híbrida y offline — LIRO-02-R1

Aprobación del operador: maximizar todas las capacidades útiles, conectado o desconectado, sin descartar por tamaño, necesidad de conexión o falta temporal de recursos. Responsable único por capacidad, no exclusividad offline. Mantener catálogo completo; disponibilidad y activación se evalúan individualmente.

- Online: Kilo puede usar modelos remotos y herramientas externas autorizadas. RunOnWeb puede obtener recursos necesarios de fuentes aprobadas; la inferencia de sus módulos sigue siendo local. Adquisición y transmisión de contenido del usuario son operaciones distintas; no enviar documentos a terceros sin autorización.
- Híbrido: preferir procesamiento local especializado y reutilización de recursos ya disponibles; combinar con el modelo Kilo y herramientas remotas cuando aporten valor.
- Offline: no iniciar conexiones ni descargas; usar recursos locales verificables, capacidades nativas y modelos locales de Kilo si están efectivamente disponibles. La restricción de egress de LIRO-02 pertenece a este modo, no a todos los modos.
- Si falta un recurso: conservar la capacidad en catálogo, indicar motivo y ofrecer alternativa determinista/nativa cuando sea suficiente; no sustituir automáticamente proveedor de IA, no fingir continuidad de razonamiento si no hay LLM disponible. No declarar tarea completa por una operación degradada insuficiente.
- No descartar módulos pesados; preparar bajo demanda según misión, licencia, hardware, espacio, coste y autorización. Conservar cachés útiles; no mantener inferencia residente innecesaria. Preaprovisionamiento según necesidades reales, no descarga masiva.
- Disponibilidad de red no equivale a permiso de red, ni a evidencia de aislamiento; detección automática solo a partir de señales verificadas, no lanzar sondeos externos por rutina. Cambios de modo no elevan permisos, no cambian silenciosamente el modelo principal, no reenvían operaciones inciertas y preservan contexto/identidad.

Catálogo completo y estados: tests/local-ai/MODULES.md. Sin nuevas dependencias, sin activación global. F09/F10/F11 y revisión independiente conservan sus puertas.

LIRO-04: document-plan.mjs planifica extracción nativa y OCR selectivo por unidad, reutilizando planModel y sin incorporar PDF.js/Mammoth. Ver DOCUMENT-INTELLIGENCE.md. No ejecutor ni extracción real.

LIRO-05: preflight de identidad binaria Kilo en diagnóstico existente y oráculos focalizados de capacidades nativas. Ver NATIVE-CAPABILITIES.md; runtime y revisión independiente pendientes. No otro motor ni nuevo inventario global.

LIRO-06: optimización de recuperación y admisión configurable en componentes existentes; perfiles por defecto intactos y no exclusión de modelos grandes por techo fijo. Mantener team-context-recovery y resource-optimization como procedimientos nativos de continuidad y optimización; no crear otro registro de estado ni cargar ambas por rutina. No se acredita reducción de tokens ni reanudación tras corte eléctrico. Ver HYBRID.md, RESOURCES.md y CERTIFICATION.md.

LIRO-07: endurecimiento del ciclo de vida RunOnWeb, preservación de la búsqueda textual y dossier de aceptación. No autorización de runtime, no revisión independiente acreditada. Consultar ACCEPTANCE.md y CERTIFICATION.md.

OP-04: continuidad por estados observados en autoridad nativa (team-context-recovery 0.3.0); bloqueo de reenvío en planModel/planDocument, permisos separados y reutilización local condicionada. Sin nuevo registro de tareas, persistencia, scheduler ni detección automática de red. Ver MODEL-MANAGER.md y DOCUMENT-INTELLIGENCE.md; continuidad real NOT_RUN.

OP-05: matriz de oportunidades por competencia y handoff a Code mediante skills existentes. Los 13 módulos permanecen en catálogo; un productor por resultado, reutilización de evidencia y no elevación de permisos. Véase OP-05-SPECIALISTS.md. Integración nativa NOT_RUN.
