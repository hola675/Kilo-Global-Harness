# Equipo nativo — diseño de roles
Versión del archivo: 0.21.1 | Última modificación: 2026-12-07

Nueve definiciones candidatas implementadas; F05 DONE_POC_LIMITED con evidencia histórica y laboratorio retirado. Baseline histórica F06: [manifiesto](../../registry/manifest.json), f06Candidate; Bastión 0.3.0 por coherencia normativa, restantes 0.2.0, permisos sin cambios en esa base. Para candidatos F08 posteriores consultar f08Candidate y cabeceras de los perfiles; las versiones F05/F06 no representan el inventario vigente de especialización. La fuente histórica no estaba autorizada para instalación global; el candidato piloto posterior usa el inventario de distribución separado, sin certificación integral. Las secciones F05 siguientes describen su estado histórico, no la versión actual. Identificadores team-* derivados de nombre de archivo, mode: subagent, description y permission en frontmatter, cuerpo como prompt. Definiciones neutrales respecto al modelo; selección central por el operador, común por defecto. No depender solo del fallback al padre. Admitir modelos gratuitos/de pago/suscripción autorizados; no fijar el modelo provisional en roles distribuidos. Code, general y explore nativos no se duplican.

| Rol | Responsabilidad | Capacidades candidatas |
|---|---|---|
| team-architect | requisitos técnicos, contratos, arquitectura, decisiones | lectura, escritura de diseños asignados, investigación, pruebas de concepto |
| team-frontend | UI/UX, accesibilidad, web y diseño de interacción | lectura, edición, shell, navegador y MCP de diseño autorizados |
| team-backend | APIs, dominio, integraciones | lectura, edición, shell, pruebas, MCP pertinentes |
| team-data | esquemas, consultas, migraciones, sincronización | lectura, edición, pruebas con datos ficticios; no producción automática |
| team-platform | Windows, Linux, CI/CD, DevOps, desktop si aplica | edición, shell y diagnósticos; despliegue/infra sensible con permiso |
| team-research | investigación técnica, fuentes, comparación y conocimiento | lectura, web/docs con ask y coordinación propia autorizada; sin edición de archivos, shell ni delegación |
| team-quality | pruebas, regresiones, revisión funcional | lectura y ejecución de pruebas; fixture separado; no editar el objeto certificado |
| team-security | amenazas, dependencias, permisos y seguridad | lectura y pruebas controladas; no cambios destructivos |
| team-editorial | documentación, UX writing, textos claros y precisos | edición de documentación y contenido asignado, revisión de lenguaje |

## Permisos
Matriz de intención, no configuración efectiva: constructores pueden leer/escribir/ejecutar dentro de asignación; investigadores leen y reportan; revisores ejecutan comprobaciones seguras y no mutan entregable revisado. MCP por necesidad y capacidad; skills accesibles según permisos nativos. Profundidad nativa inicial 1; delegación anidada opt-in solo con caso probado, lista autorizada y profundidad/concurrencia medida. No heredar globalmente los permisos de Code; comprobar guardas de sesión padre, agente propio y Desktop. Code coordina. No asumir que prompt impide escrituras; verificar enforcement nativo y límites de shell/MCP. El snapshot Desktop deshabilita sandbox de agente: checkout separado reduce colisiones, no confina filesystem. Restringir herramientas o usar aislamiento técnico verificable si requerido. Probar permisos positivos y negativos con cada rol.
## Alta de rol
Crear solo cuando no cubre un rol existente, demostrar beneficio, definir descripción discriminante, responsabilidades, entradas/salidas, herramientas, permisos, ejemplos de routing, eval y versionado.

## Evidencia de laboratorio y consecuencia de diseño
F03.4A reportó read operativo y herramientas edit/write/apply_patch/bash/task ausentes en lector; hash del fixture inalterado confirmado por operador. Ausencia de herramienta no es rechazo de llamada, ni demuestra confinamiento. No extrapolar esta matriz a constructores: F03.4B prueba edit y bash positivos con agente separado. En roles de desarrollo buscar capacidad efectiva de editar y ejecutar pruebas; en roles de revisión/investigación evitar mutación no necesaria. No usar permisos de un rol lector como plantilla indiscriminada del equipo. El glob de rutas ocultas tuvo resultados vacíos en esta muestra; usar read de directorio conocido como alternativa de lectura autorizada, sin concluir defecto general.

F03.4B reportó seis herramientas del constructor operativas; F03.4D reportó selección explícita correcta del lector. Evidencia y limitaciones en [laboratorio](../../tests/F03-LABORATORIO.md). Mantener contratos de trabajo y verificación independientes del modelo; adaptar alcance a capacidades observadas, sin reducir aceptación. Política vigente en [plan maestro](../../docs/PLAN-MAESTRO.md).

## Implementación F05.1–F05.2
F05.1–F05.2: nueve archivos Markdown candidatos team/agents/team-*.md, versión individual 0.1.0, frontmatter description/mode/permission y cuerpo de prompt, sin modelo fijado. Fuente CLI 7.8.27 fijada: packages/opencode/src/config/agent.ts carga agent/agents/**/*.md y extrae nombre de ruta y prompt del cuerpo; config/markdown.ts parsea frontmatter; agent/agent.ts combina permisos de rol, sesión y configuración; subagent-permissions.ts hereda denies/external_directory de sesión y task/todowrite según reglas. No confundir fuente estática con exposición o enforcement real. Baseline candidata default deny de herramientas no listadas; read/glob/grep/skill, board y todo allow; task y external_directory deny; edición allow para frontend/backend/data/platform/editorial, ask para architect, deny para research/quality/security; bash ask para architect/frontend/backend/data/platform/quality/security, deny para research/editorial; webfetch/websearch ask para architect/research/security y deny demás. Shell ask no garantiza inmutabilidad, edición allow no confina a rutas contractuales y permiso externo puede depender del techo de sesión; usar laboratorio descartable y autorización. MCP no listado queda denegado por default; acceso por tool exacta/perfil se evalúa F09. Code/general/explore nativos intactos. Pruebas estáticas de estructura y matriz, runtime NOT_RUN. F05 continúa IN_PROGRESS; F06 no depende de instalar equipo, pero activación definitiva bloqueada.

| Definición | Edit | Bash | Webfetch/websearch |
|---|---|---|---|
| [team-architect](team-architect.md) | ask | ask | ask |
| [team-frontend](team-frontend.md) | allow | ask | deny |
| [team-backend](team-backend.md) | allow | ask | deny |
| [team-data](team-data.md) | allow | ask | deny |
| [team-platform](team-platform.md) | allow | ask | deny |
| [team-research](team-research.md) | deny | deny | ask |
| [team-quality](team-quality.md) | deny | ask | deny |
| [team-security](team-security.md) | deny | ask | ask |
| [team-editorial](team-editorial.md) | allow | deny | deny |

La matriz común permite board_read/board_post y todowrite como candidatos, no demuestra exposición. Las reglas del rol se combinan con permisos de configuración y sesión: comprobar resultado, no asumir aislamiento. Revisores no editan el objeto revisado; shell ask exige revisar efectos incluso si un test escribe caches o fixtures. Los límites de edición por tarea son contractuales hasta disponer de control granular verificable. Agentes no pueden autoconcederse permisos; MCP se habilitará por perfil autorizado y evidencia, no indiscriminadamente.

## Refinamiento individual de identidades (F05)
[Investigación comparada de especialistas](../../docs/INVESTIGACION-ESPECIALISTAS.md): fuentes fijadas, metodología y propuesta de nueve alias. Atlas (team-architect) v0.2.0 implementado con criterio propio, routing discriminante, fronteras, metodología y entrega. Lumen (team-frontend) v0.2.0 integra diseño de producto, implementación frontend, accesibilidad, estados y validación visual proporcional. Nexo (team-backend) v0.2.0 incorpora invariantes de dominio, contratos, autorización, concurrencia, fallos y validación de efectos. Prisma (team-data) v0.2.0 refuerza modelado, integridad, migración, consultas, recuperación y sincronización local-first. Forja (team-platform) v0.2.0 refuerza diagnóstico, automatización, cadena de suministro, distribución, recuperación y operación autorizada. Faro (team-research) v0.2.0 refuerza recuperación dirigida, trazabilidad, contraste de versiones/capacidades, alternativas y protección de información. Veritas (team-quality) v0.2.0 refuerza revisión independiente, pruebas evolutivas, selección por riesgo y evidencia vigente; no edita objeto ni tests. Bastión (team-security) v0.2.0 refuerza amenazas, permisos/MCP, secretos, cadena de suministro y verificación defensiva focalizada. Ágora (team-editorial) v0.2.0 refuerza lenguaje claro, UX writing, documentación, significado, localización y contenido profesional. Los nueve perfiles candidatos son v0.2.0. No usar alias como ID de Task ni afirmar exposición de displayName sin prueba. Permisos de Atlas sin cambios; rol asesor con edición/shell/web ask. El resto de matriz se conserva. F05.2-R concluye en diseño; F05.3 es el siguiente paso de laboratorio, con pruebas comparativas focalizadas y modelo autorizado. Runtime NOT_RUN; no instalar globalmente.

## Faro — candidato F08 consolidado
[team-research](team-research.md) 0.3.0: diez especializaciones documentales A–J en [technical-documentation](../skills/technical-documentation/SKILL.md) 0.12.0 y [referencia](../skills/technical-documentation/references/research-documentation-intelligence.md) 0.11.1. La habilidad selecciona conocimiento según brecha; el perfil conserva identidad, método, límites y entrega. Baseline F05/F06 y resultados históricos no acreditan esta revisión. Estado: DOCUMENTARY_COMPLETE_INDEPENDENT_REVIEW_PENDING; conciliación del autor, runtime NOT_RUN, no instalable; permisos sin cambios. Inventario vigente de este candidato en f08Candidate.researchEditorialCandidate.faroCandidate.consolidation.

## Ágora — candidato F08 consolidado
[team-editorial](team-editorial.md) 0.3.0: diez especializaciones documentales A–J en [editorial-writing](../skills/editorial-writing/SKILL.md) 0.12.0 y [referencia](../skills/editorial-writing/references/editorial-intelligence.md) 0.11.1. Selector contextual único en habilidad; perfil conserva identidad, método, límites y retorno. Estado DOCUMENTARY_COMPLETE_INDEPENDENT_REVIEW_PENDING; conciliación del autor, runtime NOT_RUN, no instalable, permisos intactos. Inventario vigente: f08Candidate.researchEditorialCandidate.agoraCandidate.consolidation. Versiones históricas F05/F06 y especializaciones no acreditan esta revisión. La familia Faro/Ágora queda consolidada documentalmente; conciliación transversal de los nueve perfiles y revisión independiente siguen pendientes.

## Conciliación transversal de perfiles — inventario candidato vigente
Revisión focalizada del autor sobre 504fd47f5860893f668e386a6adf4ad1dea8a1da: nueve frontmatters, responsabilidades, fronteras, entregas pertinentes, política candidata 0.24.0, cuatro skills de equipo y garantías de los seis contratos F08. No es lectura semántica exhaustiva de todas las referencias ni revisión independiente. Las tablas F05/F06 y consolidaciones individuales anteriores son históricas; esta tabla identifica los archivos candidatos vigentes, incluyendo el delta posterior de conciliación integral descrito al final.

| Alias | ID de definición | Versión vigente | edit | bash | webfetch/websearch |
|---|---|---|---|---|---|
| Atlas | [team-architect](team-architect.md) | 0.3.0 | ask | ask | ask |
| Lumen | [team-frontend](team-frontend.md) | 0.4.3 | allow | ask | deny |
| Nexo | [team-backend](team-backend.md) | 0.3.0 | allow | ask | deny |
| Prisma | [team-data](team-data.md) | 0.3.1 | allow | ask | deny |
| Forja | [team-platform](team-platform.md) | 0.3.1 | allow | ask | deny |
| Veritas | [team-quality](team-quality.md) | 0.3.0 | deny | ask | deny |
| Bastión | [team-security](team-security.md) | 0.4.0 | deny | ask | ask |
| Faro | [team-research](team-research.md) | 0.3.0 | deny | deny | ask |
| Ágora | [team-editorial](team-editorial.md) | 0.3.0 | allow | deny | deny |

Todos mantienen mode subagent, default deny, read/glob/grep/skill/board_read/board_post/todowrite allow, task/external_directory deny y ningún modelo individual. Esta es declaración de configuración, no inventario de herramientas expuestas, aislamiento ni enforcement probado. Atlas asesora y solo escribe diseños/contratos/PoC expresamente asignados con permiso; Lumen/Nexo/Prisma/Forja construyen dentro de alcance; Ágora edita contenido asignado; Faro investiga sin escribir/ejecutar; Veritas y Bastión evalúan sin editar objeto ni pruebas. Ninguno sustituye a Code ni amplía autorizaciones. No se habilita delegación anidada.

El reparto operativo por resultado, fronteras mixtas y transferencia mínima está en [team-routing](../skills/team-routing/SKILL.md) 0.6.0, sección 3. No duplicar allí reglas de task-contract, coordination y context-recovery, ni cargar toda la matriz por rutina. Dos precisiones de perfil: Lumen 0.4.2 distingue revisión independiente de aceptación por Code; Forja 0.3.1 distingue representación/interacción de estados de contenido textual de Ágora. Siete perfiles intactos, nueve frontmatters conservados. Estado AUTHOR_FOCUSED_DOCUMENTARY_RECONCILIATION_INDEPENDENT_PENDING. Inventario del delta en f08Candidate.audit.specialistReconciliation; no modifica baselines históricos, casos, expansión suspendida ni puertas. Runtime NOT_RUN; no instalar globalmente.

## Conciliación integral de Code y especialistas con el catálogo de 45 habilidades

Base revisada: `3e30d15e2f2e5b82ec7c6757bfe0560f26a3ee08`. Contraste documental del autor entre política candidata 0.24.0, liderazgo nativo, nueve perfiles, team-routing 0.6.0 y catálogo 0.161.0. No sustituye revisión independiente ni auditoría semántica exhaustiva de referencias. Las siguientes relaciones documentan responsabilidades, no un catálogo de permisos, un pack, una lista de cargas ni una asignación exclusiva de skills. No se requieren estas tablas en runtime: cada agente usa la descripción nativa de la habilidad, su contrato y sus capacidades efectivas.

| Identidad | Competencia primaria y conocimiento especializado pertinente | Frontera de autoridad |
|---|---|---|
| Code (nativo) | Dirección, requisitos, selección, contratos de tarea, coordinación, recuperación, integración y aceptación | Único líder; ejecuta N1 y alcance propio; no reemplaza por comodidad a especialistas ni simula independencia. Sin archivo code.md ni modelo fijo. |
| Atlas | architecture-decisions (común), integration-contracts para estructura y fronteras | Propone decisiones; Code acepta lo compartido; autoridad empresarial no inferida. |
| Lumen | ux-product-design, design-system, frontend-engineering, accessibility; visual-ui-review para autoinspección | Implementa interacción; consume semántica confirmada; Veritas emite dictamen independiente, Code acepta. |
| Nexo | backend-api, integration-contracts para servicio y efectos | Implementa reglas confirmadas; Prisma garantiza persistencia, Bastión contrasta seguridad. |
| Prisma | database-modeling, data-migrations, local-first-sync | Garantías persistentes, autoridad y conciliación; Nexo concreta significado y efectos, Forja operación. |
| Forja | desktop-tauri, windows-powershell, linux-infrastructure, devops-ci, performance-profiling | Host, target, integración nativa, build y operación; medición atribuida al dueño del cuello de botella. |
| Veritas | test-automation, code-review, visual-ui-review cuando corresponda | Evalúa objeto estable sin editarlo ni sus pruebas; no sustituye auditoría de Bastión. |
| Bastión | threat-modeling, dependency-audit | Dictamen defensivo y riesgo; constructor corrige; Code integra, operador conserva autorización de riesgo. |
| Faro | technical-documentation para investigación, fuentes y evidencia | Lectura e investigación autorizadas; no escribe ni ejecuta ni decide arquitectura por cuenta propia. |
| Ágora | editorial-writing; technical-documentation para procedimiento documental compartido | Escribe contenido asignado, preserva hechos/contratos; no modifica comportamiento ni publica. |

Las 13 comunes se distribuyen por procedimiento: Code conserva team-routing, team-task-contract, team-coordination y team-context-recovery en dirección; un especialista puede usar el procedimiento pertinente dentro de su encargo sin asumir dirección. requirements-acceptance fija criterios; architecture-decisions resuelve estructura; implementation-discipline gobierna construcción; systematic-debugging diagnostica; focused-testing mantiene garantías (Code adopta la línea base); git-workflow gobierna cambios Git autorizados con escritor único; tool-mcp-discovery verifica capacidad efectiva; secure-development guía construcción segura; skill-authoring gobierna evolución controlada, sin promoción ni instalación automática. No exigir cargas de comunes a cada hijo ni duplicar el trabajo del líder.

Las cinco contextuales son seleccionables por cualquier identidad autorizada solo ante la incógnita correspondiente: project-intelligence (identidad y contexto de proyecto), codebase-navigation (símbolo, flujo y consumidores), technology-adaptation (compatibilidad), environment-intelligence (entorno efectivo) y business-domain-intelligence (semántica y autoridad empresarial). Code transfiere hechos vigentes ya conocidos; el hijo resuelve brechas propias sin repetir descubrimiento suficiente. Una skill no habilita shell, web, escritura, acceso externo ni delegación denegados.

Las seis complementarias son igualmente transversales y residuales: critical-reasoning (inferencia), creative-problem-solving (mecanismos), systems-thinking (impactos compuestos), decision-intelligence (elección), knowledge-synthesis (evidencia distribuida) y resource-optimization (esfuerzo/recursos). Usar solo si el procedimiento primario no resuelve la pregunta; no convertirlas en etapa previa, cadena o habilidad obligatoria por agente. Code integra los retornos; ninguna síntesis equivale a aceptación.

Para colaboración, conservar autoridad del requisito, dueño del resultado, escritor único y evidencia por criterio. Compartir con Code hechos, versiones, restricciones, contratos y salidas estables; continuar trabajo independiente autorizado y no liberar dependientes por retorno sin aceptación. Ante capacidad ausente, comunicar límite y conservar garantía pendiente, no suplir identidad ni eludir permisos. La selección de skill, invocación real, referencia consultada, aplicación y evidencia son hechos distintos. No atribuir cumplimiento, ejecución, rendimiento ni autonomía demostrada a esta revisión.

Delta: Lumen 0.4.3 elimina la expresión ambigua «aceptación independiente» de su entrega; ocho perfiles y nueve frontmatters intactos. Registro de esta intervención en f08Candidate.teamSkillReconciliation; el registro specialistReconciliation conserva su evidencia histórica. Las 45 habilidades, política, contratos y casos permanecen intactos. Siguiente intervención documental: coherencia de política, contratos y activación; AUD02/AUD07, revisión independiente, auditoría semántica exhaustiva y runtime siguen pendientes. No instalar ni certificar.

## Distribución global piloto
Los nombres de tools `kgh-*` son identificadores candidatos del perfil global, no nombres observados en todos los roles. La configuración, catálogo y alcance de cada integración se comprueban antes de habilitarla. No se crean agentes por proyecto.
