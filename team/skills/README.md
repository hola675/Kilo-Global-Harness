# Programa de skills propias
Versión del archivo: 0.162.1 | Última modificación: 2026-12-07

Estado: núcleo común candidato completo (13/13), revisión transversal estática F06-AUD-R; descubrimiento e invocaciones parciales reportadas, certificación funcional R2 limitada y laboratorio retirado a cuarentena. Revisión independiente estática reportada R5.1 sin contradicciones normativas materiales; Q7/Q13 PASS_REPORTED, integridad externa 78/78 y nueve invocaciones de skills reportadas. F06 DONE_POC_LIMITED; brechas de runtime en F07/F09/F12, archivo del fixture Q pendiente. F08: inventario candidato de 45 skills y contraste documental de las cuatro familias; evaluación funcional e independiente pendiente. Aprendizaje F11 pendiente. El piloto global usa un registro de distribución separado; no declarar instalación ni release final sin evidencia. La versión normativa de cada componente está en su cabecera/metadata; [inventario de candidato actual](../../registry/manifest.json) permite comprobar correspondencia, no es instalador. Las secciones de evolución F06/F08 registran versiones y evidencias históricas de su revisión, no vigencia ni transferencia de PASS.

## Selección transversal (catálogo de desarrollo)

Las cuatro familias no son fases, packs ni permisos. Las comunes gobiernan procedimientos de ingeniería/dirección; las especializadas resuelven garantías del dominio técnico; las contextuales aportan hechos materiales desconocidos; las complementarias resuelven brechas de inferencia, alternativas, interacciones, elección, síntesis o eficiencia. Aplicar primero el control base y el procedimiento que ya satisface el resultado; añadir otro solo por una pregunta distinta no cubierta. No exigir consulta de este catálogo en runtime ni cargar por nombre del agente, stack o referencia cruzada.

| Frontera | Diferenciar resultado, sin cadena de carga |
|---|---|
| Intención / negocio / servicio | requirements-acceptance fija objetivo/criterio; business-domain-intelligence esclarece semántica y autoridad; backend-api implementa regla confirmada. |
| Proyecto / código / continuidad | project-intelligence identifica proyecto; codebase-navigation localiza símbolo/relación; team-context-recovery recupera sesión y efectos pendientes; no repetir descubrimiento suficiente. |
| Entorno / capacidad / compatibilidad | environment-intelligence determina condición efectiva; tool-mcp-discovery acredita capacidad autorizada; technology-adaptation contrasta API/versión/target; Forja opera solo su alcance. |
| Estructura / integración / alternativas | architecture-decisions fundamenta propuesta estructural de Atlas; Code decide dentro de autorización; integration-contracts especifica frontera real; creative-problem-solving genera mecanismos ausentes; decision-intelligence trata elección residual sin sustituir decisión estructural. |
| Dominio / datos / interacción | Atlas modela fronteras con semántica confirmada; Nexo concreta efectos; Prisma garantiza persistencia/replicación/migración; Lumen representa estados y acciones, no inventa confirmaciones. |
| Experiencia / identidad / contenido | ux-product-design define recorrido; design-system identidad compartida; frontend-engineering construye; accessibility técnica inclusiva; editorial-writing contenido; visual-ui-review inspección visual. Code asigna escritor; Veritas revisa independientemente. |
| Calidad / prueba / inferencia | focused-testing gobierna línea base y cobertura; test-automation diseña/evalúa oráculos; code-review revisa cambios; systematic-debugging diagnostica causa; critical-reasoning contrasta inferencia residual. No transferir PASS. |
| Seguridad / suministro | secure-development gobierna construcción segura; threat-modeling revisa exposición y controles; dependency-audit profundiza riesgo de componentes; no duplicar revisión ni mutar objeto del revisor. |
| Investigación / síntesis | technical-documentation obtiene/documenta fuentes según rol; knowledge-synthesis combina evidencia existente entre ámbitos; Ágora redacta, Code integra y acepta. |
| Sistema / rendimiento / esfuerzo | systems-thinking analiza efectos compuestos; performance-profiling mide producto; resource-optimization reduce desperdicio del trabajo; team-coordination ejecuta dependencias y concurrencia. |

Conservar evidencia por objeto, revisión, condición y criterio en el contrato existente, con acceso efectivo del receptor autorizado. Coordinar operación incierta por identidad e intención, sin repetición por falta de respuesta: ausencia acreditada sin ejecutor previo capaz de producir efecto o deduplicación efectiva vigente, autorización actual; preservar escritor exclusivo hasta cese/aislamiento. La selección de otra habilidad no sustituye una garantía obligatoria ni concede permiso. Veritas/Bastión emiten dictámenes técnicos independientes cuando corresponda; Code decide aceptación dentro de autorización. Consultar el registro crossFamilySemanticReview del manifiesto para alcance de contraste, no como dependencia runtime. Las referencias detalladas, casos y resultados históricos permanecen en sus fuentes; no copiar conocimiento privado ni transformar una lectura o selección en ejecución, autorización o certificación.

## F06 — núcleo común (13)

| Skill | Responsabilidad primaria |
|---|---|
| [team-routing](team-routing/SKILL.md) | Decidir quién interviene, cohesión, fronteras de resultados y nivel de reparto; no ejecutar el DAG. Candidata 0.6.0, conciliación focalizada del autor, revisión independiente pendiente. |
| [team-task-contract](team-task-contract/SKILL.md) | Entregar alcance, entradas, aceptación y handoff; no ordenar ejecución. Candidata 0.3.0, revisión documental. |
| [team-coordination](team-coordination/SKILL.md) | Ejecutar dependencias, concurrencia, recursos, retornos y Swarm; no reconstruir contexto perdido. Candidata 0.4.0, revisión documental. |
| [team-context-recovery](team-context-recovery/SKILL.md) | Recuperar contexto material e identidad tras interrupción; no reintentar defectos técnicos. Candidata 0.3.0, revisión documental. |
| [requirements-acceptance](requirements-acceptance/SKILL.md) | Precisar intención, requisitos y aceptación; no seleccionar arquitectura. |
| [architecture-decisions](architecture-decisions/SKILL.md) | Decidir límites, alternativas, contratos y reversibilidad; no construir el cambio. |
| [implementation-discipline](implementation-discipline/SKILL.md) | Construir incremento completo, preservar trabajo y limpiar con evidencia. |
| [systematic-debugging](systematic-debugging/SKILL.md) | Diagnosticar causa, aislar y corregir; no usar reintentos como solución. |
| [focused-testing](focused-testing/SKILL.md) | Establecer y mantener calidad desde primera intervención material; auditar, consolidar pruebas y verificar delta. Candidata 0.3.0; protocolo 0.2.0. |
| [git-workflow](git-workflow/SKILL.md) | Administrar ramas, índice, refs, integración y consolidación; no sustituir certificación. |
| [tool-mcp-discovery](tool-mcp-discovery/SKILL.md) | Resolver capacidad efectiva, permisos y alternativas de herramientas; no ampliar privilegios. |
| [secure-development](secure-development/SKILL.md) | Construir controles seguros por riesgo; no sustituir revisión independiente de Bastión. |
| [skill-authoring](skill-authoring/SKILL.md) | Investigar, crear, evaluar, mejorar y retirar skills; no activar globalmente. |

Code carga por necesidad real de procedimiento, no por asociación temática. Las referencias entre skills delimitan responsabilidades, no cadenas de carga; los límites globales se mantienen si falta una skill. Los especialistas utilizan habilidades pertinentes dentro del contrato y permisos efectivos. No hay un orquestador propio ni una skill por agente. Consultar [protocolo de línea base de calidad](focused-testing/references/quality-baseline.md) para adopción inicial nueva/existente o revalidación material. Inventario común actual en `f08Candidate.commonRefinementCandidate`; conservar histórico F06/F07, sin transferir PASS. Revisión independiente y runtime de la nueva versión pendientes.

## F08 — especialización (21 ID candidatos)
Inventario vigente por responsabilidad (versiones en cada cabecera y manifiesto; evidencias históricas en secciones de evolución):

| Ámbito | Skills candidatas |
|---|---|
| Experiencia e interfaz | [ux-product-design](ux-product-design/SKILL.md), [design-system](design-system/SKILL.md), [frontend-engineering](frontend-engineering/SKILL.md), [accessibility](accessibility/SKILL.md), [visual-ui-review](visual-ui-review/SKILL.md) |
| Servicio e integración | [backend-api](backend-api/SKILL.md), [integration-contracts](integration-contracts/SKILL.md) |
| Persistencia y sincronización | [database-modeling](database-modeling/SKILL.md), [data-migrations](data-migrations/SKILL.md), [local-first-sync](local-first-sync/SKILL.md) |
| Plataforma y operación | [desktop-tauri](desktop-tauri/SKILL.md), [windows-powershell](windows-powershell/SKILL.md), [linux-infrastructure](linux-infrastructure/SKILL.md), [devops-ci](devops-ci/SKILL.md), [performance-profiling](performance-profiling/SKILL.md) |
| Calidad y seguridad | [test-automation](test-automation/SKILL.md), [code-review](code-review/SKILL.md), [threat-modeling](threat-modeling/SKILL.md), [dependency-audit](dependency-audit/SKILL.md) |
| Investigación y edición | [technical-documentation](technical-documentation/SKILL.md), [editorial-writing](editorial-writing/SKILL.md) |

Las cinco skills de interfaz disponen de PoC dirigida histórica de alcance limitado; las otras familias tienen revisiones documentales y evaluaciones pendientes según contrato. No atribuir esa evidencia a la revisión vigente sin revalidación.
Arquitectura candidata y fronteras de conocimiento: [F08.3](../../docs/ARQUITECTURA.md#f083--arquitectura-candidata-de-conocimiento-especializado), requisitos en [investigación F08.2](../../docs/INVESTIGACION-SKILLS.md). Revisión pendiente; no son skills aceptadas ni cuota. Activar desktop-tauri solo si proyecto lo exige; local-first-sync cuando exista ese requisito; no imponer stack ni proveedor. F08 requiere puerta F06 superada.

## F08-C08 — Inteligencia complementaria (6 candidatas)

| Skill | Activador diferencial |
|---|---|
| [critical-reasoning](critical-reasoning/SKILL.md) | Validez de una inferencia material incierta. |
| [creative-problem-solving](creative-problem-solving/SKILL.md) | Necesidad de un mecanismo alternativo. |
| [systems-thinking](systems-thinking/SKILL.md) | Consecuencias de interacciones entre componentes. |
| [decision-intelligence](decision-intelligence/SKILL.md) | Elección material entre opciones viables. |
| [knowledge-synthesis](knowledge-synthesis/SKILL.md) | Integración de evidencias heterogéneas existentes. |
| [resource-optimization](resource-optimization/SKILL.md) | Desperdicio material del proceso de trabajo. |

Selección por necesidad residual: si el procedimiento común o especializado ya resuelve la cuestión, no cargar complementaria. Si hay varias necesidades distintas, reutilizar evidencia vigente y entregar por el contrato existente; no imponer secuencia, pack, informe ni delegación. El catálogo no otorga permisos: Code conserva dirección y aceptación, los especialistas sus fronteras y el usuario sus decisiones reservadas. Las seis habilidades complementarias están en 0.2.1 tras conciliación documental del autor; siguen candidatas, 48 casos NOT_RUN y revisión independiente pendiente.

Aplicar la selección transversal anterior: síntesis no acepta resultados, optimización no reduce garantías ni gobierna ejecución, creatividad no aprueba diseños y decisión no altera autoridad.

## F08 — Inteligencia contextual (5 candidatas)

| Skill | Activador diferencial |
|---|---|
| [project-intelligence](project-intelligence/SKILL.md) | Identidad y contexto general del proyecto materialmente desconocidos. |
| [codebase-navigation](codebase-navigation/SKILL.md) | Ubicación o consumidores del código materialmente desconocidos. |
| [technology-adaptation](technology-adaptation/SKILL.md) | Compatibilidad de versiones, API o target incierta. |
| [environment-intelligence](environment-intelligence/SKILL.md) | Condiciones efectivas de ejecución inciertas. |
| [business-domain-intelligence](business-domain-intelligence/SKILL.md) | Semántica o reglas del negocio desconocidas o contradictorias. |

Seleccionar por pregunta residual, no por perfil ni familia. Reutilizar evidencia del contrato; no repetir reconocimiento, búsqueda o comprobaciones ya suficientes. La habilidad contextual aporta hechos; la común o especializada conserva su procedimiento y autoridad. Las cinco habilidades contextuales están en 0.2.1 tras conciliación documental del autor; revisión independiente pendiente. Las cinco candidatas no son instalables; 40 casos NOT_RUN.

Una ruta conocida con consumidores desconocidos sí activa navegación. La compatibilidad, semántica, viabilidad y cobertura no certifican el comportamiento; aplicar las fronteras de selección transversal anteriores.

Inventario actual: 13 comunes + 21 especializadas + 6 complementarias + 5 contextuales = 45 redactadas. F11 no cuenta como redactada. Ampliaciones suspendidas hasta dictamen de auditoría; 20 perfiles y diez capacidades de blindaje son propuestas, no cuotas.

## F11 — aprendizaje (1)
team-learning. Integrar observaciones, deduplicación, propuestas, staging, evaluación y revisión; no activar antes de su propia certificación.

## Perfiles contextuales
[F08.10 — perfiles y selección contextual](../../docs/ARQUITECTURA.md#f0810--perfiles-y-selección-contextual): siete perfiles combinables, modificadores transversales y selección por resultado, no copias ni cargas automáticas. AGENTS.md y documentación del proyecto contienen hechos/reglas aplicables; no introducir datos privados en habilidades globales. Catálogo de desarrollo, no dependencia runtime.

## F08.4.11 — Lumen Design Intelligence
Cinco habilidades conservadas; catálogo contextual original en [design-intelligence](design-system/references/design-intelligence.md), selección explícita y contrato visual compartido. Carga/aplicación dirigida de 0.1.0 reportada en laboratorio previo; 0.2.0 con referencia 0.1.1, revalidación documental, aplicación dirigida, revisión estática, capturas e integridad final reportadas y PoC limitada aceptada. Certificación completa y comparación pendientes. Sin sexto agente/skill, buscador ejecutable o ImageGen incorporado. No confundir presencia de referencia con consulta ni certificación.

## F08.5 — Arquitectura y backend
Atlas conserva architecture-decisions común sin reauditoría ahora; backend-api e integration-contracts 0.1.1 candidatas revisadas directamente por estructura y semántica. Referencias [garantías de operación](backend-api/references/operation-guarantees.md) y [Architecture & Integration Intelligence](integration-contracts/references/architecture-integration-intelligence.md) 0.1.1, selección contextual sin nuevo motor. Contrato [F08-ARCHITECTURE-BACKEND](../../tests/F08-ARCHITECTURE-BACKEND.md) preservado, AB01–AB08 NOT_RUN; revisión independiente y runtime pendientes. Por decisión del operador no se prepara laboratorio nuevo en esta ronda; cierre documental limitado, sin activar.

## F08.6 — Prisma Data Intelligence
Tres candidatas 0.1.0 revisadas directamente: [modelado](database-modeling/references/modeling-intelligence.md), [migración y recuperación](data-migrations/references/migration-recovery.md) y [sincronización](local-first-sync/references/sync-intelligence.md). Contrato [F08-DATA](../../tests/F08-DATA.md), D01–D10 NOT_RUN; sin laboratorio, ejecución, revisión independiente ni activación. Selección contextual sin motor obligatorio.

## F08.7 — Forja Platform Intelligence
Cinco candidatas 0.1.0 revisadas directamente: Tauri cuando confirmado, Windows/PowerShell, Linux, CI/CD y rendimiento. Referencias bajo demanda por plataforma, garantía y síntoma; no instalar herramientas ni imponer proveedores. Contrato [F08-PLATFORM](../../tests/F08-PLATFORM.md), PL01–PL10 NOT_RUN, sin laboratorio, ejecución, revisión independiente ni activación.

## F08.8 — Veritas Quality Intelligence y Bastión Security Intelligence
Cuatro candidatas 0.1.0 revisadas directamente: oráculos y revisión de código, amenazas y dependencias. Cuatro referencias bajo demanda, sin runner, scanner o permiso añadido. Contrato [F08-QUALITY-SECURITY](../../tests/F08-QUALITY-SECURITY.md), QS01–QS10 NOT_RUN; sin laboratorio, ejecución, revisión independiente ni activación. Los revisores no modifican objeto ni pruebas; conservar focused-testing y secure-development.

## F08.9 — Faro Research Intelligence y Ágora Editorial Intelligence
Dos candidatas 0.1.0 revisadas directamente: [evidencia y documentación](technical-documentation/references/research-documentation-intelligence.md) y [claridad editorial](editorial-writing/references/editorial-intelligence.md). Faro solo lectura y web autorizada; Ágora escritura textual asignada, sin web/shell. Contrato [F08-RESEARCH-EDITORIAL](../../tests/F08-RESEARCH-EDITORIAL.md), RE01–RE08 NOT_RUN. 21/21 especializadas escritas, revisión documental o PoC limitada según familia; no certificación ni activación. Perfiles contextuales preparados en F08.10; revisión común y transversal pendientes.

## F08.10-R2 — Dirección y coordinación
Cuatro comunes refinadas en versión candidata: selección por resultado, no por pack; contrato con parte/versión y conocimiento pertinente; aceptación explícita y liberación de consumidores listos sin esperar oleadas; conciliación de contrato y resultado incierto; continuidad preservando evidencia, identidad y propiedad. Inventario actual en manifiesto, DR01–DR10 NOT_RUN, revisión independiente pendiente. Sin nuevas capacidades ni cambios de política/roles.

## Método y evidencia
Aplicar [skill-authoring](skill-authoring/SKILL.md) como procedimiento único de creación/evolución. Fuentes iniciales y criterios: [FUENTES](../../docs/FUENTES.md); contraste por habilidad: [investigación](../../docs/INVESTIGACION-SKILLS.md); [evaluación F06](../../tests/F06-SKILLS.md); secuencia y estado de puertas: [roadmap](../../docs/ROADMAP.md); historia resumida: [changelog](../../CHANGELOG.md). No duplicar estos registros aquí. Validar comandos con efectos únicamente en entorno autorizado e inspeccionado.

## F08.10-R3 — Ingeniería de software (2026-11-29)
Cuatro skills comunes requirements-acceptance, architecture-decisions, implementation-discipline y systematic-debugging 0.3.0: refinamiento focalizado de aceptación parcial, contratos estables, handoff e invalidación selectiva de evidencia, diagnóstico compartido. Base b496ffaffe7023a37cd7ca72265a8a54d4909470; lectura directa de cuatro objetos y reutilización de investigación F06/F07/R2, sin nueva prueba externa. Nueve de trece revisadas documentalmente; IE01–IE10 NOT_RUN, independiente pendiente. Manifiesto 0.120.0, F08 0.23.0, común 0.3.0. Política y roles sin cambios; no instalación ni release. Siguiente R4.

## F08.10-R4 — Operación, seguridad y evolución (2026-11-28)
Refinamiento documental focalizado: git-workflow 0.3.0, tool-mcp-discovery 0.3.0, secure-development 0.3.0 y skill-authoring 0.3.0. Base 38067182a3e61ab44992a116250dde3f6ada7b92; reutilización de investigación previa y evidencia de discrepancia Git R3, sin nuevas pruebas externas. Trece de trece revisadas por autor; OP01–OP10 NOT_RUN, revisión independiente pendiente. Manifiesto 0.121.0, F08 0.24.0, común 0.4.0. Política y roles intactos; sin activación ni release. Siguiente F08.11 revisión transversal y F08.12 consolidación.


Historial C02–X06 y fuentes: [investigación](../../docs/INVESTIGACION-SKILLS.md) y [changelog](../../CHANGELOG.md). Estado vigente: manifiesto y tablas de este catálogo.

## F08-A02-R1 — Auditoría correctiva
NC04 y NC05: team-task-contract y team-context-recovery 0.3.0, retorno compacto sin pérdida de garantías y comprobación de versión efectiva de compactación. Revisión documental parcial; NC01/02/03/06 pendientes de contraste. Manifiesto 0.136.0, F08 0.39.0, comunes 0.5.0. Runtime NOT_RUN, independiente pendiente, expansión suspendida.

## F08-A02-R3 — Delimitación operativa (2026-11-29)
Routing 0.5.0 y Coordination 0.4.0: competencias nativas prevalecen, reparto separado de ejecución, aceptación contractual separada de liberación, recuperación activa separada de continuidad. NC01/02/03/06 tratados documentalmente; equivalencia funcional no demostrada. Manifiesto 0.137.0, F08 0.40.0, comunes 0.6.0. Lectura y contraste normativo pendientes de cierre; runtime NOT_RUN, independiente pendiente, expansión suspendida.

## F08-A02-R4 — Cierre documental común (2026-11-29)
13 habilidades leídas; contraste con política 0.24.0 y descripciones/permisos declarados de nueve agentes. Skill-authoring 0.3.0 distingue corrección candidata de promoción y respeta puerta de auditoría. Secure-development sin delta necesario. Manifiesto 0.138.0, F08 0.41.0, comunes 0.7.0. Revisión de autor, independiente pendiente, runtime NOT_RUN; expansión suspendida. Siguiente A03 especializadas.

## F08-A02-R4 — Cierre documental común (2026-11-29)
Secure Development y Skill Authoring 0.3.0: disponibilidad especializada condicionada, puerta de expansión y separación reparto/ejecución. Lectura acumulada 13/13; contraste focalizado de política y nueve agentes sin conflicto material identificado en fragmentos revisados. Manifiesto 0.138.0, F08 0.41.0, comunes 0.7.0. Revisión de autor, independiente pendiente, runtime NOT_RUN, expansión suspendida. Siguiente A03 especializadas.

## F08-A02-R4 — Cierre documental común (2026-11-29)
13 habilidades revisadas acumulativamente; contraste focalizado de política y cabeceras/límites de nueve agentes. Skill-authoring y secure-development 0.3.0: escritor autorizado, separación reparto/ejecución y disponibilidad efectiva de especialización. NC07/08 tratados; seis habilidades corregidas acumuladas. Manifiesto 0.138.0, F08 0.41.0, comunes 0.7.0. Revisión de autor, independiente pendiente, runtime NOT_RUN, expansión suspendida. Sigue A03 especializadas.

## F08-A03-R1 — Lumen (2026-11-29)
Cinco skills leídas, siete referencias inspeccionadas estructuralmente. Frontend-engineering, design-system y visual-ui-review 0.3.0: reutilización de evidencia, consulta por decisión residual y evaluación Crystal World según contrato aprobado. UX y accessibility conservadas. Manifiesto 0.139.0, F08 0.42.0, frontend 0.11.0. Evidencia histórica no transferida a versiones nuevas; runtime NOT_RUN, independiente pendiente, expansión suspendida. Sigue lectura de referencias y arquitectura/backend.

## F08-A03-R3 — Referencias frontend
Cinco skills y siete referencias leídas documentalmente. frontend-engineering 0.3.1 elimina dependencia B01–B10; design-intelligence 0.1.2 delimita Estancia a evaluación autorizada. Catálogo reconciliado: UX y accessibility 0.2.0, visual-ui-review y design-system 0.3.0. Manifiesto 0.141.0, F08 0.44.0, frontend 0.13.0. Runtime NOT_RUN, independiente pendiente, expansión suspendida. Sigue backend.

## F08 — Evolución Mundo de Cristal
Dirección artística derivada de imágenes del operador y exportación Vecidya dist.zip: World/Depth, capas de producción, Focal/Quiet/Solid Readable, narrativa, luz, alfa, motion y marca independiente. Referencia crystal-world 0.2.0; Lumen 0.3.0; UX 0.3.0, diseño/ingeniería/revisión visual 0.4.0. Manifiesto 0.142.0, F08 0.45.0, frontend 0.14.0. Sin copia de assets/CSS, sitio vivo NOT_VERIFIED, runtime NOT_RUN, independiente pendiente.

## Crystal World 2.0 — consolidación
Lumen 0.3.1; referencia [Crystal World](design-system/references/crystal-world.md) 0.3.1 y [color/tipografía/assets](design-system/references/color-type-assets.md) 0.1.1. Cinco capacidades integradas en referencias existentes, no nuevas skills. Runtime NOT_RUN, revisión independiente pendiente.

## Crystal Engineering
Frontend-engineering y design-system 0.5.0; plataforma y componentes 0.2.0. Contrato técnico contextual, sin biblioteca ejecutable ni nuevas skills. Runtime NOT_RUN.

## Crystal Quality Intelligence
Visual-ui-review 0.5.0, evidencia visual 0.2.0 y Veritas 0.2.1. Matriz CQ01–CQ09 contextual; sin nuevas skills ni permisos. Runtime NOT_RUN.

## Crystal Creative Intelligence
Design-system 0.6.0, design-intelligence 0.2.0 y Lumen 0.3.2. Protocolo creativo contextual; sin nuevas skills ni permisos. Runtime NOT_RUN.

## Crystal Asset Intelligence
Design-system 0.7.0, color-type-assets 0.2.0, design-intelligence 0.2.1. Producción contextual de recursos, sin adaptador ejecutable ni nuevas skills. Runtime NOT_RUN.

## Crystal UX Intelligence
UX-product-design 0.4.0 e interaction-contract 0.2.0. Protocolo contextual de navegación, continuidad y recuperación; sin nuevas skills. Runtime NOT_RUN.

## Crystal Adaptive Intelligence
Frontend-engineering 0.6.0, accessibility 0.3.0 y plataforma 0.3.0. Adaptación contextual sin detección invasiva ni nuevas skills. Runtime NOT_RUN.

## Consolidación Lumen
Cinco skills y siete referencias existentes; selección por decisión material, un contrato canónico, evidencia por habilidad y revisión independiente. Lumen 0.4.0. Inventario actual fijado en frontendCandidate.consolidation; pruebas históricas no acreditan el delta actual.

## Alineación transversal Lumen
Lumen 0.4.1 especializa handoff frontend con los roles existentes; las cuatro skills comunes de coordinación permanecen sin cambios. Inventario de versiones y blobs en coordinationAlignment; ejecución y revisión independiente pendientes.

## Atlas — Architecture Intelligence
Architecture-decisions 0.4.0, Atlas 0.2.1. Selección estructural contextual sin nuevas skills ni dependencias. Runtime NOT_RUN.

## Atlas — Domain Intelligence
Architecture-decisions 0.5.0 y Atlas 0.2.2. Modelado proporcional de dominio y contratos, sin nuevas skills. Runtime NOT_RUN.

## Atlas — Technology Intelligence
Architecture-decisions 0.6.0 y Atlas 0.2.3. Selección de tecnología y ciclo de vida sin duplicar technology-adaptation ni añadir skills. Runtime NOT_RUN.

## Atlas — Evolution Intelligence
Architecture-decisions 0.7.0 y Atlas 0.2.4. Evolución incremental, compatibilidad y retirada verificable sin nuevas skills. Runtime NOT_RUN.

## Atlas/Nexo — Integration Intelligence
Integration-contracts y referencia 0.2.0; Atlas 0.2.5 y Nexo 0.2.1. Selección contextual de canal y conciliación por operación, sin nuevas skills. Runtime NOT_RUN.

## Atlas — Resilience Intelligence
Architecture-decisions 0.8.0 y Atlas 0.2.6. Continuidad y recuperación contextual sin nuevas skills. Runtime NOT_RUN.

## Atlas — Architecture Governance
Architecture-decisions 0.9.0, Atlas 0.3.0. Siete capacidades documentales consolidadas; gobierno y selección contextual sin nuevas skills. Runtime NOT_RUN, revisión independiente pendiente.

## Nexo — Backend Intelligence
Backend-api y referencia 0.2.0; Nexo 0.2.2. Composición contextual y construcción verificable sin nuevas skills. Runtime NOT_RUN.

## Nexo — Business Logic Intelligence
Backend-api y referencia 0.3.0; Nexo 0.2.3. Reglas, transiciones, cálculos y oráculos contextuales sin nuevas skills. Runtime NOT_RUN.

## Nexo — API Intelligence
Backend-api y referencia 0.4.0; Nexo 0.2.4. Interfaces consumibles, límites y evolución compatible sin nuevas skills. Runtime NOT_RUN.

## Nexo — Transaction Intelligence
Backend-api y referencia 0.5.0; Nexo 0.2.5. Consistencia bajo concurrencia y recuperación con Prisma, sin nuevas skills. Runtime NOT_RUN.

## Nexo — Security Engineering
Backend-api y referencia 0.6.0; Nexo 0.2.6. Controles de aplicación y separación de auditoría independiente sin nuevas skills. Runtime NOT_RUN.

## Nexo — Performance Intelligence
Backend-api y referencia 0.7.0; Nexo 0.2.7. Eficiencia verificable, recursos y optimización contextual sin nuevas skills. Runtime NOT_RUN.

## Nexo — Async Processing Intelligence
Backend-api y referencia 0.8.0; Nexo 0.2.8. Trabajo diferido fiable y procesamiento contextual sin nuevas skills. Runtime NOT_RUN.

## Nexo — Backend Reliability y cierre documental
Backend-api y referencia 0.9.0; Nexo 0.3.0. Ocho capacidades internas documentadas, selección contextual, sin nuevas skills. Runtime NOT_RUN; revisión independiente pendiente.

## Prisma — Data Architecture Intelligence
Database-modeling y referencia 0.2.0; Prisma 0.2.1. Arquitectura de persistencia contextual sin nuevas skills. Runtime NOT_RUN.

## Prisma — Database Engineering
Database-modeling y referencia 0.3.0; Prisma 0.2.2. Garantías efectivas del motor y diagnóstico contextual sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Modeling Intelligence
Database-modeling y referencia 0.4.0; Prisma 0.2.3. Modelado contextual y garantías de representación sin nuevas skills. Runtime NOT_RUN.

## Prisma — Query Optimization Intelligence
Database-modeling y referencia 0.5.0; Prisma 0.2.4. Optimización verificable de consultas e índices sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Integrity Engineering
Database-modeling y referencia 0.6.0; Prisma 0.2.5. Garantías persistentes y conciliación contextual sin nuevas skills. Runtime NOT_RUN.

## Prisma — Migration Intelligence
Data-migrations y referencia 0.2.0; Prisma 0.2.6. Evolución verificable sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Synchronization Intelligence
Local-first-sync y referencia 0.2.0; Prisma 0.2.7. Protocolos y recuperación de réplicas sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Security Engineering
Database-modeling y referencia 0.7.0; Prisma 0.2.8. Protección de persistencia sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Recovery Intelligence
Data-migrations y referencia 0.3.0; Prisma 0.2.9. Recuperabilidad y continuidad sin nuevas skills. Runtime NOT_RUN.

## Prisma — Data Governance Intelligence y cierre documental de diez especializaciones
Database-modeling y referencia 0.8.0; Prisma 0.3.0. Catálogo, propiedad, linaje, contratos, calidad, clasificación y ciclo de vida contextuales, sin nuevas skills. Diez especializaciones documentales; runtime NOT_RUN, revisión integral independiente pendiente, no instalable.

## Prisma — Consolidación transversal
Prisma 0.3.1, database-modeling 0.8.1, contrato F08-DATA 0.2.0: activación de gobierno, selección contextual, coordinación y casos D11–D13. Revisión del autor; independiente pendiente, runtime NOT_RUN, no instalable.

## Forja — Platform Architecture Intelligence
Especialización 0.1.0 en linux-infrastructure 0.2.0 y Forja 0.2.1: inventario efectivo, alternativas, restricciones, transición y evidencia operativa. Windows/escritorio conservan sus habilidades propias. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Native Desktop Engineering
Especialización 0.1.0 en desktop-tauri 0.2.0 y Forja 0.2.2: matriz target, IPC, ciclo de vida, adaptadores y evidencia por capa. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Windows Automation Intelligence
Especialización 0.1.0 en windows-powershell 0.2.0 y Forja 0.2.3: compatibilidad CMD/5.1/7, propiedad, plan, journal, recuperación y oráculos de fallo parcial. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Linux Systems Engineering
Especialización 0.1.0 en linux-infrastructure 0.3.0 y Forja 0.2.4: servicios/init, almacenamiento, identidad, aislamiento, automatización y oráculos operativos, preservando sección A. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Network & Connectivity Intelligence
Especialización 0.1.0 en linux-infrastructure 0.4.0, windows-powershell 0.3.0 y Forja 0.2.5: diagnóstico por proceso y capas, proxy/túnel, red compartida, TLS, límites y retorno. Selección por host; sin duplicar roles. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Build & Dependency Engineering
Especialización 0.1.0 en devops-ci 0.2.0 y Forja 0.2.6: build local/CI, grafo y toolchain efectivos, diagnóstico por etapa, caché aprobada, resolución y reproducibilidad. No imponer CI ni gestor. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — DevOps & CI/CD Intelligence
Especialización 0.1.0 en devops-ci 0.3.0 y Forja 0.2.7: DAG, gates y matrices, runners, caché, confianza, concurrencia y promoción controlada. Sin imponer infraestructura. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Release & Distribution Engineering
Especialización 0.1.0 en devops-ci 0.4.0, desktop-tauri 0.3.0 y Forja 0.2.8: identidad de release, artefactos finales, procedencia, promoción, paquetes nativos, actualización, offline y recuperación. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Performance & Observability Intelligence
Especialización 0.1.0 en performance-profiling 0.2.0 y Forja 0.2.9: baseline, presupuestos, recursos, instrumentación por plataforma, observabilidad proporcional y gates de regresión. Sin imponer telemetría. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — Operational Resilience Engineering
Especialización 0.1.0 en linux-infrastructure 0.5.0, devops-ci 0.5.0 y Forja 0.2.10: continuidad, degradación, checkpoints, incidentes, recuperación y transición segura. Diez especializaciones documentadas; consolidación y contrato pendientes. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Forja — consolidación de Platform Intelligence
Diez especializaciones documentadas en cinco skills originales y trece secciones de referencia. Forja 0.3.0 consolida selección contextual y evidencia de invocación; performance-profiling 0.2.1 aclara activación. Contrato F08-PLATFORM 0.2.0, PL01–PL14 NOT_RUN. Revisión histórica inicial no acredita versiones actuales; revisión independiente pendiente. No instalable.

## Veritas — Quality Architecture Intelligence
Especialización 0.1.0 en code-review 0.2.0 y Veritas 0.2.2: mapa de garantías, evidencia proporcional, independencia, trazabilidad y aceptación. focused-testing conserva línea base y selección; test-automation diseño de oráculos. Sin modificar permisos ni Bastión. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Test Strategy Engineering
Especialización 0.1.0 en test-automation 0.2.0 y Veritas 0.2.3: matriz de garantías, niveles, motores, oráculos, fixtures, sensibilidad y coste. focused-testing conserva inventario, equivalencia, selección y línea base; el constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Unit Testing Intelligence
Especialización 0.1.0 en test-automation 0.3.0 y Veritas 0.2.4: contrato de unidad, oráculos, límites, dobles, asincronía, determinismo, motores existentes y sensibilidad. focused-testing conserva selección y equivalencia; el constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Integration Testing Engineering
Especialización 0.1.0 en test-automation 0.4.0 y Veritas 0.2.5: fronteras reales, API, contratos, persistencia, migraciones, IPC, mensajería, local-first, aislamiento y oráculos de efectos. focused-testing conserva selección y equivalencia; el constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — End-to-End Testing Intelligence
Especialización 0.1.0 en test-automation 0.5.0 y Veritas 0.2.6: recorridos, motores/targets reales, selectores, roles, efectos, recuperación y evidencia sanitizada. visual-ui-review, accessibility y focused-testing conservan sus ámbitos; constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Regression Testing Engineering
Especialización 0.1.0 en test-automation 0.6.0 y Veritas 0.2.7: identidad base/candidato, clasificación, reproducción, sensibilidad, regresiones por dimensión y revalidación. focused-testing conserva selección por impacto, equivalencia, reutilización y línea base; constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Visual & UX Quality Intelligence
Especialización 0.1.0 en code-review 0.3.0 y Veritas 0.2.8 para aceptación técnica transversal de interfaces. visual-ui-review 0.5.0 y visual-evidence 0.2.0 conservan rúbrica y CQ01–CQ09 como fuente canónica; no se modifican. Evidencia por tarea, perfiles, estados, accesibilidad, coste y revalidación; Lumen conserva diseño. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Compatibility Testing Engineering
Especialización 0.1.0 en test-automation 0.7.0 y Veritas 0.2.9: matriz de soporte, targets, WebView, motores antiguos, fallback, contratos, migraciones y distribución. No extrapolar combinaciones ni confundir build con ejecución. focused-testing y habilidades contextuales conservan sus ámbitos; constructor autorizado escribe. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Reliability & Acceptance Intelligence
Especialización 0.1.0 en code-review 0.4.0 y Veritas 0.2.10: contrato de fiabilidad, carga/estrés/resistencia, recuperación, efectos, evidencia y aceptación por criterio. Forja conserva medición/operación, Prisma datos, Nexo efectos, Bastión seguridad; focused-testing conserva selección y línea base. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — Quality Governance Engineering
Especialización 0.1.0 en code-review 0.5.0 y Veritas 0.2.11: trazabilidad, puertas, independencia, deuda, vigencia y evaluación de agentes/skills por fases. focused-testing conserva protocolo quality-baseline y Code o escritor designado registra; Veritas no escribe. Diez especializaciones documentadas, consolidación pendiente. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Veritas — consolidación Quality Intelligence
Veritas 0.3.0: diez especializaciones en dos habilidades propias (test-automation 0.7.1, code-review 0.5.0), diez secciones especializadas en dos referencias (0.7.0 y 0.5.0), selección contextual centralizada y carga nativa con evidencia. Contrato F08-QUALITY-SECURITY 0.2.0, QS01–QS16 NOT_RUN; QS06–QS09 de Bastión preservados. Candidato documental consolidado, revisión independiente pendiente y no instalable; focused-testing, visual-ui-review y permisos preservados.

## Bastión — Security Architecture Intelligence
Especialización 0.1.0 en threat-modeling 0.2.0 y Bastión 0.3.1: arquitectura de garantías, fronteras, autoridades, controles efectivos, privilegios, modos degradados y evidencia defensiva. Atlas conserva arquitectura, secure-development construcción, dependency-audit cadena de suministro y Veritas aceptación general; Code coordina y acepta. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Threat Modeling Engineering
Especialización 0.1.0 en threat-modeling 0.3.0 y Bastión 0.3.2: métodos proporcionales STRIDE, PASTA y LINDDUN, escenarios de abuso defensivos, registro de amenazas, priorización, tratamiento, criterios y revalidación por delta. Atlas conserva arquitectura, secure-development construcción, dependency-audit dependencias y Veritas aceptación general. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Application Security Intelligence
Especialización 0.1.0 en threat-modeling 0.4.0 y Bastión 0.3.3: revisión defensiva de aplicaciones, APIs, runtimes, IPC, archivos, controles y evidencia. OWASP/ASVS según versión y alcance; secure-development conserva construcción, dependency-audit dependencias y Veritas aceptación general. Revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Identity & Access Security
Especialización 0.1.0 en threat-modeling 0.5.0 y Bastión 0.3.4: ciclo de identidad, autenticación, OAuth/OIDC, sesiones, RBAC/ABAC, aislamiento, mínimo privilegio, revocación, servicios, agentes y autorización MCP. Nexo y secure-development conservan construcción, Atlas arquitectura y Veritas aceptación general. QS07 preservado; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Data Protection & Privacy Engineering
Especialización 0.1.0 en threat-modeling 0.6.0 y Bastión 0.3.5: clasificación, finalidad, minimización, cifrado, claves, secretos, persistencia, copias, retención, disposición, privacidad local-first y datos de modelos/agentes/MCP. Prisma conserva gobierno y persistencia, secure-development construcción y Veritas aceptación general. QS06/QS07/QS09 preservados; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Software Supply Chain Security
Especialización 0.1.0 en dependency-audit 0.2.0 y Bastión 0.3.6: identidad y resolución de componentes, lockfiles, avisos, CVSS/EPSS, SBOM/VEX, procedencia SLSA, firmas, CI/CD, distribución, actualizaciones y plugins/skills/MCP. Forja conserva build y entrega, Faro fuentes/licencias, constructores remediación y Veritas aceptación general. QS08/QS09 preservados; threat-modeling 0.6.0 intacta; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Infrastructure & Network Security
Especialización 0.1.0 en threat-modeling 0.7.0 y Bastión 0.3.7: exposición, hosts Windows/Linux, servicios, segmentación, DNS/TLS, VPN/proxy, acceso remoto, contenedores, cloud, MCP, IT/OT y continuidad. Forja conserva operación y diagnóstico, Atlas arquitectura, dependency-audit procedencia y Veritas aceptación general. QS06/QS07/QS09 preservados; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — AI & Agent Security Intelligence
Especialización 0.1.0 en threat-modeling 0.8.0 y Bastión 0.3.8: autoridad de agentes, contenido no confiable, inyección, herramientas/MCP, delegación, contexto/memoria/RAG, modelos, autonomía y contención. Code y skills comunes conservan coordinación y capacidades; dependency-audit procedencia y Veritas aceptación general. QS06/QS07/QS09 preservados; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Security Assessment & Incident Intelligence
Especialización 0.1.0 en threat-modeling 0.9.0 y Bastión 0.3.9: evaluación defensiva, triage, confianza, evidencia, cronología, investigación causal, contención, remediación, recuperación y aprendizaje. systematic-debugging conserva diagnóstico, Forja operación, focused-testing selección, dependency-audit avisos y Veritas aceptación general. QS06/QS07/QS09 preservados; revisión independiente pendiente; runtime NOT_RUN; no instalable.

## Bastión — Security Governance Engineering
Especialización 0.1.0 en threat-modeling 0.10.0 y Bastión 0.3.10: gobierno, selección contextual de marcos, riesgos, excepciones, controles, puertas, auditoría, independencia, indicadores y mejora. Code y operador conservan autoridad; secure-development construcción, focused-testing evidencia de calidad y Veritas aceptación general. QS06–QS09 y QS10 compartido preservados; 10/10 especializaciones documentadas, consolidación e independiente pendientes, runtime NOT_RUN, no instalable.

## Bastión — consolidación documental Security Intelligence
Bastión 0.4.0: diez especializaciones en dos habilidades originales (threat-modeling 0.11.0 y dependency-audit 0.2.1); selección contextual centralizada por garantía, referencias threat-intelligence 0.10.0 (A–I) y supply-chain-intelligence 0.2.0 (A, A1–A9) conservadas íntegramente. Carga nativa, consulta, aplicación y evidencia diferenciadas; no se exige lectura completa ni habilidades comunes masivas. Consolidación documental del autor; revisión independiente pendiente, QS01–QS16 NOT_RUN, no instalable. Permisos, contrato, Veritas y habilidades comunes preservados. Entradas anteriores registran versiones históricas de especialización.

## Faro — Research Methodology & Evidence Intelligence
Inicio del perfeccionamiento de Faro, una habilidad propia compartida con Ágora, technical-documentation 0.2.0 y referencia research-documentation-intelligence 0.2.0; Faro 0.2.1. Preguntas discriminantes, suficiencia, fuentes, procedencia, contraste, incertidumbre, vigencia y transferencia. Diez especializaciones previstas, una documentada; Ágora conserva escritura y editorial-writing, contrato RE01–RE08 intacto, revisión independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Primary Source & Standards Intelligence
Especialización documental 0.1.0 en technical-documentation 0.3.0, research-documentation-intelligence 0.3.0 y Faro 0.2.2: identidad normativa, ediciones, estados, erratas, aplicabilidad, soporte y contraste entre especificación, proveedor y realidad. Dos de diez especializaciones documentadas; procedimiento compartido de Ágora intacto, RE01–RE08 preservados, independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Source Code & Repository Intelligence
Especialización documental 0.1.0 en technical-documentation 0.4.0, research-documentation-intelligence 0.4.0 y Faro 0.2.3: identidad de repositorio y objetos Git, lectura focalizada, trazado de implementaciones, artefactos, historia, mantenimiento, harness/agentes y transferencia de patrones con procedencia. Tres de diez especializaciones documentadas; Atlas, Veritas, Bastión y Ágora conservan responsabilidades, RE01–RE08 intactos, independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Technology & Compatibility Intelligence
Especialización documental 0.1.0 en technical-documentation 0.5.0, research-documentation-intelligence 0.5.0 y Faro 0.2.4: compatibilidad por host/target, ISA/ABI, toolchains, dependencias transitivas, motores web, Tauri, Android, Windows/Linux, legado/offline/OT, alternativas y evidencia. Cuatro de diez especializaciones documentadas; technology-adaptation conserva adaptación, project-intelligence contexto y especialistas construcción/operación/aceptación. Ágora y RE01–RE08 preservados, independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — API & Integration Research Intelligence
Especialización documental 0.1.0 en technical-documentation 0.6.0, research-documentation-intelligence 0.6.0 y Faro 0.2.5: contratos, HTTP/OpenAPI, GraphQL/RPC, eventos/AsyncAPI, identidad, cuotas, idempotencia, conciliación, SDK, IPC, local-first e IT/OT. Cinco de diez especializaciones documentadas; integration-contracts, backend-api, local-first-sync y tool-mcp-discovery conservan responsabilidades. Ágora y RE01–RE08 preservados, independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Tool & MCP Research Intelligence
Especialización documental 0.1.0 en technical-documentation 0.7.0, research-documentation-intelligence 0.7.0 y Faro 0.2.6: capacidades nativas, plugins CLI/Desktop, MCP, versiones 2025-11-25 y 2026-07-28, contratos, transporte, autorización, exposición, alternativas y evidencia. Seis de diez especializaciones documentadas; tool-mcp-discovery conserva descubrimiento efectivo, F09/F10 sus puertas y estrategia; Ágora y RE01–RE08 preservados. Revisión independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Open Source & License Intelligence
Especialización documental 0.1.0 en technical-documentation 0.8.0, research-documentation-intelligence 0.8.0 y Faro 0.2.7: identidad y alcance de licencia, SPDX, familias y compatibilidad contextual, dependencias, atribución, assets, tipografías, datos, modelos de IA y alternativas. Siete de diez especializaciones documentadas; dependency-audit conserva auditoría de cadena de suministro, autoridad competente resuelve dudas jurídicas, Ágora y RE01–RE08 preservados. Revisión independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Comparative Technology & Decision Intelligence
Especialización documental 0.1.0 en technical-documentation 0.9.0, research-documentation-intelligence 0.9.0 y Faro 0.2.8: alternativas, requisitos excluyentes, multicriterio y sensibilidad, benchmarks, coste de ciclo de vida, sostenibilidad, dependencia, evaluación de herramientas/modelos y handoff. Ocho de diez especializaciones documentadas; architecture-decisions conserva elección estructural, Code aceptación, F12 pendiente; Ágora y RE01–RE08 preservados. Revisión independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Knowledge Synthesis & Technical Documentation Intelligence
Especialización documental 0.1.0 en technical-documentation 0.10.0, research-documentation-intelligence 0.10.0 y Faro 0.2.9: evidencia técnica compacta, deduplicación, procedencia, compresión sin pérdida de garantías, adecuación documental, fuentes canónicas, referencias recuperables y transferencia por destinatario. Nueve de diez especializaciones documentadas; knowledge-synthesis conserva síntesis transversal, team-context-recovery continuidad, Ágora escritura y Code aceptación/persistencia; RE01–RE08 intactos. Revisión independiente pendiente, runtime NOT_RUN, no instalable.

## Faro — Research Governance & Knowledge Lifecycle
Especialización documental 0.1.0 en technical-documentation 0.11.0, research-documentation-intelligence 0.11.0 y Faro 0.2.10: vigencia contextual, procedencia, revalidación selectiva, correcciones, retiro de conclusiones, evidencia histórica, privacidad, aprendizaje reutilizable y transferencia a responsables. Diez de diez especializaciones documentadas: DOCUMENTARY_COMPLETE_INDEPENDENT_REVIEW_PENDING. Familia investigación/editorial continúa en progreso; Ágora, habilidades comunes, RE01–RE08 y permisos intactos. Sin nueva memoria, almacenamiento, vigilancia, instalación ni release; runtime NOT_RUN, revisión independiente pendiente.

## Faro — revisión y conciliación documental integral
Faro 0.3.0, technical-documentation 0.12.0 y referencia research-documentation-intelligence 0.11.1: diez especializaciones A–J y 116 oráculos conceptuales preservados. Selector contextual único en la habilidad, perfil depurado, procedimientos de Ágora conservados (aclaración de atribución de ejecución), corrección de nomenclatura MCP y distinción entre FR01–FR10 de referencia y FR1–FR5 históricos F05. Entradas anteriores registran versiones de cada especialización, no revisiones actuales. RE01–RE08 intacto, habilidades comunes y perfil/editorial-writing de Ágora sin cambios. Revisión documental del autor; independiente pendiente, runtime NOT_RUN, no instalable. Las fuentes externas previamente registradas no se revalidaron en esta conciliación; no hay medición de tokens.

## Ágora — Editorial Methodology & Language Intelligence
Inicio del perfeccionamiento de Ágora: perfil 0.2.1, editorial-writing y editorial-intelligence 0.2.0, especialización documental 0.1.0. Intención, audiencia, fuente de verdad, preservación semántica, nivel de intervención, estructura, naturalidad, gramática, registro y revisión por capas; doce oráculos conceptuales EML01–EML12 dentro de RE04–RE08. Una de diez especializaciones documentadas, una habilidad editorial original más habilidades existentes pertinentes; Faro consolidado y technical-documentation compartida 0.12.0 intactos. Independiente pendiente, runtime NOT_RUN, no instalable.

## Ágora — Technical Writing Intelligence
Especialización documental 0.1.0 en Ágora 0.2.2, editorial-writing y editorial-intelligence 0.3.0: tipos documentales, manuales, procedimientos, instalación, configuración, comandos, API/SDK, operación, legado/IT-OT, evidencia, documentación viva y transferencia. Doce oráculos TWI01–TWI12 dentro de RE04/RE06/RE07/RE08. Dos de diez especializaciones documentadas; technical-documentation 0.12.0 conserva procedimiento compartido, Faro investigación y dueños técnicos verificación. Permisos, catálogo, contrato y habilidades comunes intactos. Independiente pendiente, runtime NOT_RUN, no instalable.

## Ágora — UX Writing & Content Design
Especialización documental 0.1.0 en Ágora 0.2.3, editorial-writing y editorial-intelligence 0.4.0: microcopy, navegación, formularios, ayuda, errores, estados, incertidumbre, confirmación, onboarding, notificaciones, conversación, Crystal World y recursos textuales. Doce oráculos UXC01–UXC12 dentro de RE05–RE08, tres de diez especializaciones documentadas. Lumen conserva diseño/interacción/implementación/accesibilidad y sus referencias, Faro investigación y dueños técnicos contratos. Permisos, catálogo y habilidades existentes intactos. Independiente pendiente, runtime NOT_RUN, no instalable.

## Ágora — Professional Communication Intelligence
Especialización documental 0.1.0 en Ágora 0.2.4, editorial-writing y editorial-intelligence 0.5.0: correo/chat/carta, solicitudes y compromisos, soporte, reuniones, informes, seguimiento, negociación, comunicación de incidentes, privacidad y transferencia. Doce oráculos PCI01–PCI12 dentro de RE07/RE08 y RE04/RE06 cuando corresponda; cuatro de diez especializaciones documentadas. Code conserva coordinación y aceptación; dueños técnicos hechos, Bastión riesgo y Veritas revisión independiente. No envío, contacto externo, agenda, CRM, nueva skill ni cambios de permisos. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Brand Voice & Narrative Intelligence
Especialización documental 0.1.0 en Ágora 0.2.5, editorial-writing y editorial-intelligence 0.6.0: identidad verbal, voz/tono/mensaje/estilo, direcciones originales, narrativa, propuesta de valor, eslóganes, adaptación multicanal, guía mínima y colaboración Crystal World/Depth sin imponer marca. Doce oráculos BNV01–BNV12 dentro de RE07/RE08 y RE05/RE06 cuando corresponda; cinco de diez especializaciones documentadas. Code y autoridad de marca aprueban, Lumen conserva sistema visual, Faro fuentes, dueños técnicos afirmaciones, Bastión riesgo y Veritas revisión independiente. Sin nueva skill, registro de marca, publicación ni cambios de permisos. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Marketing & Commercial Writing
Especialización documental 0.1.0 en Ágora 0.2.6, editorial-writing y editorial-intelligence 0.7.0: copywriting, oferta y condiciones, beneficios sustentados, persuasión responsable, landing/fichas/propuestas B2B/B2C, SEO editorial, email/anuncios, variantes y coordinación Crystal World. Doce oráculos MCW01–MCW12 dentro de RE07/RE08 y RE05/RE06 cuando corresponda; seis de diez especializaciones documentadas. Code y propietario comercial aprueban, Faro fuentes, Lumen representación, dueños técnicos capacidades, Bastión riesgo y Veritas revisión independiente. Sin nueva skill, CRM, envío, publicación, tracking, experimento ni cambios de permisos. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Localization & Multilingual Intelligence
Especialización documental 0.1.0 en Ágora 0.2.7, editorial-writing y editorial-intelligence 0.8.0: traducción/localización, locale y contexto, fidelidad, glosario, recursos y mensajes dinámicos, plurales, formatos regionales, bidi, expansión, Crystal World y revisión multilingüe. Doce oráculos LMI01–LMI12 dentro de RE07/RE08 y RE04–RE06 cuando corresponda; siete de diez especializaciones documentadas. Code y dueños autorizan, Faro fuentes, Lumen i18n funcional/visual, propietarios técnicos formatos y contratos, Bastión riesgo y Veritas independencia. Sin nueva skill, biblioteca i18n, traductor externo, memoria, publicación ni cambio de permisos. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Accessibility & Inclusive Language
Especialización documental 0.1.0 en Ágora 0.2.8, editorial-writing y editorial-intelligence 0.9.0: comprensión cognitiva, lenguaje claro y respetuoso, lectura fácil candidata, instrucciones y nombres, alternativas visuales/audiovisuales, datos críticos y Crystal World. Doce oráculos AIL01–AIL12 dentro de RE04–RE08; ocho de diez especializaciones documentadas. Lumen/accessibility conserva técnica funcional y criterios WCAG; Faro fuentes, dueños técnicos significado, Bastión riesgo, Veritas independencia y Code aceptación. Sin nueva skill, certificación, cambios de permisos ni pruebas. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Information Architecture & Content Strategy
Especialización documental 0.1.0 en Ágora 0.2.9, editorial-writing y editorial-intelligence 0.10.0: inventario proporcional, clasificación, jerarquía, orientación, fuente canónica por alcance, reutilización, referencias, estrategia, mantenimiento y Crystal World. Doce oráculos ICS01–ICS12 dentro de RE04–RE08; nueve de diez especializaciones documentadas. Lumen conserva navegación/representación, Atlas arquitectura, Prisma/Nexo/Forja contratos, Faro fuentes, Code coordinación y aceptación, Bastión riesgo y Veritas independencia; knowledge-synthesis y team-context-recovery preservadas. Sin nueva skill, memoria, CMS, indexador, migración, cambios de permisos ni mediciones. Runtime NOT_RUN, independiente pendiente, no instalable.

## Ágora — Editorial Governance & Quality Intelligence
Especialización documental 0.1.0 en Ágora 0.2.10, editorial-writing y editorial-intelligence 0.11.0: autoridad, integridad factual, revisión por capas, hallazgos, trazabilidad, mantenimiento, confidencialidad, selección contextual y separación de revisión/aceptación. Doce oráculos EGQ01–EGQ12 dentro de RE04–RE08; diez de diez especializaciones documentadas (120 oráculos conceptuales acumulados). Consolidación integral del autor pendiente, revisión independiente pendiente y runtime NOT_RUN; no instalable. Veritas conserva evaluación independiente, Faro investigación, Bastión riesgo, dueños técnicos/comerciales hechos, Lumen representación y Code aceptación. Sin nueva skill, política, registro, auditor, publicación ni cambio de permisos.

## Ágora — consolidación documental integral
Ágora 0.3.0, editorial-writing 0.12.0 y referencia editorial-intelligence 0.11.1: selector único A–J por tarea/garantía, pasos base y fronteras preservados. Las diez secciones completas, 120 oráculos y 44 entradas bibliográficas (42 URL distintas) se conservan; sin revalidación externa. Perfil + SKILL.md reducidos de 46637 a 25096 caracteres JS (46.19 %), no medición de tokens ni runtime. Entradas anteriores registran versiones de cada especialización, no revisiones actuales. Familia investigación/editorial DOCUMENTARY_COMPLETE_INDEPENDENT_REVIEW_PENDING; RE01–RE08, Faro, technical-documentation, permisos, catálogo y puertas intactos. Sin nueva skill, pruebas, instalación ni revisión independiente; conciliación transversal pendiente.

## F08 — conciliación transversal de especialistas
team-routing 0.6.0 conserva N1–N4, readiness y selección contextual; amplía criterios de reparto de los nueve roles y ocho fronteras mixtas sin duplicar team-task-contract 0.3.0, team-coordination 0.4.0 ni team-context-recovery 0.3.0. Precisiones de Lumen 0.4.2 y Forja 0.3.1; inventario de perfiles en team/agents/README.md 0.20.0. Candidata común 0.8.0; 13 comunes, 21 especializadas, seis complementarias y cinco contextuales sin ampliación. Casos existentes y evidencias históricas conservados, sin nueva suite, permisos, política, servicio, scheduler o instalación. Conciliación focalizada del autor, independiente pendiente, runtime NOT_RUN; no cerrar AUD07 ni levantar expansionHold.

## F08 — inteligencia contextual 01: comprensión del proyecto
project-intelligence 0.2.0: identidad raíz/worktree/módulo/destino, descubrimiento por pregunta residual, hechos con alcance y vigencia, base compartida mediante contrato y frontera con calidad y otras cuatro contextuales. PI01–PI08 preservados, revisión documental focalizada del autor, investigación previa reutilizada sin revalidación externa. Sin nueva skill, referencia, marcador, política, permisos ni dependencia runtime; independiente pendiente, runtime NOT_RUN. Candidata contextual 0.6.0; expansión suspendida.

## F08 — inteligencia contextual 02: navegación por código
codebase-navigation 0.2.0: búsqueda por pregunta residual, identidad de símbolos, cobertura efectiva e índices, fallback textual, fuente de generación, consumidores y fronteras de impacto, reutilización de anclas y revalidación selectiva. CN01–CN08 preservados; investigación previa reutilizada sin revalidación externa. Candidata contextual 0.7.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, índice, herramienta, permiso, política ni dependencia; expansión suspendida.

## F08 — inteligencia contextual 03: adaptación tecnológica
technology-adaptation 0.2.0: identidad y variantes efectivas, cadena de compatibilidad material, fuentes según afirmación, fronteras API/ABI, resolución, build y target, alternativas locales reversibles y condiciones offline. TA01–TA08 preservados; investigación previa reutilizada sin revalidación externa. Candidata contextual 0.8.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, proveedor, dependencia, permisos, política ni migración; expansión suspendida.

## F08 — inteligencia contextual 04: entorno efectivo
environment-intelligence 0.2.0: frontera de ejecución, permisos efectivos, recursos y alimentación, conectividad por proceso/destino, alternativas offline, continuidad y vigencia selectiva. EI01–EI08 preservados; investigación previa reutilizada sin revalidación externa. Candidata contextual 0.9.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, herramienta, configuración, permisos, política ni infraestructura; expansión suspendida.

## F08 — inteligencia contextual 05: dominio empresarial
business-domain-intelligence 0.2.0: autoridad y vocabulario situado, identidad de operaciones y hechos confirmados, incertidumbre y reconciliación, invariantes y vigencia, excepciones y transferencia semántica a especialistas. BD01–BD08 preservados; investigación previa reutilizada sin revalidación externa. Candidata contextual 0.10.0; cinco de cinco refinamientos focalizados del autor, conciliación transversal e independiente pendientes, runtime NOT_RUN. Sin nueva skill, modelo, registro, política, permisos ni dependencia; expansión suspendida.

## F08 — conciliación transversal contextual
Cinco habilidades 0.2.1, candidata contextual 0.11.0: selector por incógnita residual, precisión de navegación con ruta conocida/consumidores desconocidos, compatibilidad acotada y autoridad semántica frente a ejecución. Reducción de 34214 a 31317 caracteres JS, no tokens medidos. Procedimientos autónomos, 40 casos NOT_RUN e historial 0.2.0 preservados; contraste focalizado con política y skills de dirección, revisión independiente pendiente. Sin nueva skill, referencia, herramienta, permiso, instalación ni cambio de puertas.

## F08 — inteligencia complementaria 01: razonamiento crítico
critical-reasoning 0.2.0: activación residual, premisas y alcance, contraejemplos discriminantes, procedencia e independencia de evidencia, verificación de afirmaciones negativas, invalidación selectiva y tratamiento de efectos inciertos. CR01–CR08 preservados; investigación previa reutilizada sin revalidación externa. Candidata complementaria 0.9.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, verificador, permiso, política ni cadena de carga; expansión suspendida.

## F08 — inteligencia complementaria 02: creatividad aplicada
creative-problem-solving 0.2.0: contradicción y objetivo preservado, reutilización focalizada, operadores de representación y diferimiento condicionado, alternativas distintas, coste desplazado y comprobación discriminante sin efectos reales por defecto. CP01–CP08 preservados; investigación previa reutilizada sin revalidación externa. Candidata complementaria 0.10.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, prototipo, herramienta, dependencia, permiso, política ni cadena de carga; expansión suspendida.

## F08 — inteligencia complementaria 03: pensamiento sistémico
systems-thinking 0.2.0: frontera y resultado global, cadenas de impacto, realimentación condicionada, garantías compuestas, carga agregada y coste desplazado, intervención proporcional y comprobación integrada. ST01–ST08 preservados; investigación previa reutilizada sin revalidación externa. Candidata complementaria 0.11.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, grafo, modelo obligatorio, herramienta, permiso, política ni cadena de carga; expansión suspendida.

## F08 — inteligencia complementaria 04: inteligencia de decisión
decision-intelligence 0.2.0: elección residual, autoridad y autonomía, viabilidad condicionada, comparación homogénea, coste de oportunidad y transición, reversibilidad real, sensibilidad y valor de información. DI01–DI08 preservados; investigación previa reutilizada sin revalidación externa. Candidata complementaria 0.12.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, matriz obligatoria, herramienta, permiso, política ni cadena de carga; expansión suspendida.

## F08 — inteligencia complementaria 05: síntesis de conocimiento
knowledge-synthesis 0.2.0: integración residual, procedencia por afirmación, deduplicación por origen sin pérdida de identidades, composición condicionada, compresión sin pérdida de garantías, transferencia mínima e invalidación selectiva. KS01–KS08 preservados; investigación previa reutilizada sin revalidación externa. Candidata complementaria 0.13.0; revisión focalizada del autor, independiente pendiente, runtime NOT_RUN. Sin nueva skill, memoria, índice, herramienta, permiso, política ni cadena de carga; expansión suspendida.

## F08 — inteligencia complementaria 06: optimización de recursos
resource-optimization 0.2.0: medición atribuible, reutilización válida, lectura focalizada y mecanismos deterministas, agrupación trazable, concurrencia útil, modalidad local/remota/híbrida condicionada y garantías preservadas. RO01–RO08 preservados; investigación previa reutilizada sin revalidación externa y contraste documental de LIRO vigente, sin promover capacidades de laboratorio. Candidata complementaria 0.14.0; seis refinamientos focalizados del autor, conciliación transversal e independiente pendientes, runtime NOT_RUN. Sin nueva skill, proveedor, modelo, herramienta, permiso, política ni cadena de carga; expansión suspendida.

## F08 — conciliación transversal complementaria
Seis habilidades 0.2.1, candidata complementaria 0.15.0: selección por incógnita residual, creatividad condicionada por diagnóstico material, separación de inferencia, mecanismos, interacciones, elección, síntesis y eficiencia. Reducción de 46786 a 40569 caracteres JS, no tokens medidos. Procedimientos autónomos, 48 casos NOT_RUN e historial 0.2.0 preservados; contraste focalizado con política y skills de dirección, revisión independiente pendiente. Sin nueva skill, proveedor, herramienta, permiso, instalación ni cambio de puertas.

## F08 — conciliación global de habilidades
Inventario de 45 cabeceras, descripciones/activadores y responsabilidades iniciales contrastado; 30 enlaces Markdown relativos directos resueltos por ruta. Desajuste de architecture-decisions (registro común 0.3.0 frente a 0.9.0 real) corregido en los dos registros vigentes a 0.9.1, con frontera explícita ante business-domain-intelligence. Catálogo de especializadas sin versiones antiguas ambiguas y diez fronteras transversales; 44 skills intactas. Revisión focalizada del autor, no auditoría semántica exhaustiva de cuerpos/referencias; runtime NOT_RUN, independiente pendiente, AUD02/AUD07 abiertos. Sin cambio de política, permisos, casos, nuevas habilidades ni instalación.

## Distribución global piloto
Un único catálogo de 45 skills y sus referencias, sin copias por proyecto. Las cinco skills actualizadas distinguen capacidades compartidas de contexto autorizado y conservan sus fallbacks. Las referencias de evaluación del Harness no son dependencias obligatorias de otros proyectos.
