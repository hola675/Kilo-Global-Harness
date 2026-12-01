# LAI-09 — composición e integración candidata
Versión: 0.1.0 | Fecha: 2026-12-01

Composición de laboratorio opt-in: createLocalAILab recibe documentos sintéticos y configuración confiable del operador; búsqueda textual predeterminada, semántica explícitamente autorizada, proveedor inyectado, admisión por presupuesto para misses, caché SQLite en memoria, recuperación híbrida, status y close. Timeout activa cuarentena; consultas posteriores degradan a lexical; el cierre se niega mientras la promesa de operación siga activa. No equivale a cese físico; los adaptadores reales aún no acreditan cancelación cooperativa. No crear instancias para evadir cuarentena. Autorización booleana es contrato de caller confiable, no autenticación ni control de acceso por agente. No usar proyectos reales, credenciales, red ni configuración global. No inicia servicio ni carga skills. La recomendación LAI-08 queda separada.

Evidencia local: Node 22.16.0 Linux, node --test local-ai-lab.test.mjs, 7/7 PASS, 0 fallos. SQLite real en memoria; proveedor y memoria disponible simulados. Node emite advertencia ExperimentalWarning para node:sqlite. Se reconstruyeron localmente dependencias leídas de GitHub; la atribución al commit requiere MATCH de todos los blobs:
- local-ai-lab.mjs b97657d900f4d35e3484fef64f55285a66d6c60e
- local-ai-lab.test.mjs f3230bd3c97640c432190acbe07992e6f58c06f8
- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- embedding-provider.mjs 2b869a1cf7b0a153a231c3f9b456742e82372367
- hybrid-retrieval.mjs 198691849129788e18f14b025fb6fabe3a4c0170
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- resource-manager.mjs f5c7145d354b08a40f27eeaced493609bf4627b1

Puerta Kilo: F09 primero inventariar herramientas reales en Code y especialista; distinguir exposición, permiso e invocación. Evaluar búsqueda nativa y ejecución local autorizada sobre mismos fixtures; medir utilidad, latencia, consumo y reducción real de contexto. Si suficiente, retirar adaptación adicional. Solo si F09/F10/F11 justifican MCP, diseñar contrato mínimo stdio con permisos efectivos por rol/proyecto, pruebas negativas, límites y supervisión; no usar API privada, tokens internos ni perfil administrado. Sin JSON de activación ni servidor MCP en esta fase. Windows, inferencia real, aislamiento de red, revisión independiente y activación Kilo NOT_RUN. No modificar manifest de instalación ni declarar F09/F10 aprobadas.
