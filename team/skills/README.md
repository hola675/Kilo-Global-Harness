# Programa de skills propias
Versión del archivo: 0.48.0 | Última modificación: 2026-11-28

Estado: núcleo común candidato completo (13/13), revisión transversal estática F06-AUD-R; descubrimiento e invocaciones parciales reportadas, certificación funcional R2 limitada y laboratorio retirado a cuarentena. Revisión independiente estática reportada R5.1 sin contradicciones normativas materiales; Q7/Q13 PASS_REPORTED, integridad externa 78/78 y nueve invocaciones de skills reportadas. F06 DONE_POC_LIMITED; brechas de runtime en F07/F09/F12, archivo del fixture Q pendiente. Especialización F08 en diseño candidato; aprendizaje pendiente. No instalar ni declarar release. La versión normativa de cada componente está en su cabecera/metadata; [inventario de candidato actual](../../registry/manifest.json) permite comprobar correspondencia, no es instalador.

## F06 — núcleo común (13)

| Skill | Responsabilidad primaria |
|---|---|
| [team-routing](team-routing/SKILL.md) | Decidir quién interviene, cohesión y nivel de reparto; no ejecutar el DAG. Candidata 0.4.0, revisión documental. |
| [team-task-contract](team-task-contract/SKILL.md) | Entregar alcance, entradas, aceptación y handoff; no ordenar ejecución. Candidata 0.2.0, revisión documental. |
| [team-coordination](team-coordination/SKILL.md) | Ejecutar dependencias, concurrencia, recursos, retornos y Swarm; no reconstruir contexto perdido. Candidata 0.3.0, revisión documental. |
| [team-context-recovery](team-context-recovery/SKILL.md) | Recuperar contexto material e identidad tras interrupción; no reintentar defectos técnicos. Candidata 0.2.0, revisión documental. |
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
[ux-product-design](ux-product-design/SKILL.md) (candidata 0.2.0, PoC dirigida aceptada con límites; certificación pendiente), [visual-ui-review](visual-ui-review/SKILL.md) (candidata 0.2.0, PoC dirigida aceptada con límites; certificación pendiente), [accessibility](accessibility/SKILL.md) (candidata 0.2.0, PoC dirigida aceptada con límites; certificación pendiente), [frontend-engineering](frontend-engineering/SKILL.md) (candidata 0.2.0, PoC dirigida aceptada con límites; certificación pendiente), [design-system](design-system/SKILL.md) (candidata 0.2.0, PoC dirigida aceptada con límites; certificación pendiente), [backend-api](backend-api/SKILL.md) (candidata 0.1.1, revisión directa documental; ejecución pendiente), [integration-contracts](integration-contracts/SKILL.md) (candidata 0.1.1, revisión directa documental; ejecución pendiente), [database-modeling](database-modeling/SKILL.md) (candidata 0.1.0, revisión documental), [data-migrations](data-migrations/SKILL.md) (candidata 0.1.0, revisión documental), [local-first-sync](local-first-sync/SKILL.md) (candidata 0.1.0, revisión documental), [desktop-tauri](desktop-tauri/SKILL.md) (candidata 0.1.0, revisión documental), [windows-powershell](windows-powershell/SKILL.md) (candidata 0.1.0, revisión documental), [linux-infrastructure](linux-infrastructure/SKILL.md) (candidata 0.1.0, revisión documental), [devops-ci](devops-ci/SKILL.md) (candidata 0.1.0, revisión documental), [performance-profiling](performance-profiling/SKILL.md) (candidata 0.1.0, revisión documental), [test-automation](test-automation/SKILL.md) (candidata 0.1.0, revisión documental), [code-review](code-review/SKILL.md) (candidata 0.1.0, revisión documental), [threat-modeling](threat-modeling/SKILL.md) (candidata 0.1.0, revisión documental), [dependency-audit](dependency-audit/SKILL.md) (candidata 0.1.0, revisión documental), [technical-documentation](technical-documentation/SKILL.md) (candidata 0.1.0, revisión documental), [editorial-writing](editorial-writing/SKILL.md) (candidata 0.1.0, revisión documental).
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

Selección por necesidad residual: si el procedimiento común o especializado ya resuelve la cuestión, no cargar complementaria. Si hay varias necesidades distintas, reutilizar evidencia vigente y entregar por el contrato existente; no imponer secuencia, pack, informe ni delegación. El catálogo no otorga permisos: Code conserva dirección y aceptación, los especialistas sus fronteras y el usuario sus decisiones reservadas. Las seis versiones 0.1.0 siguen candidatas; 48 casos NOT_RUN y revisión independiente pendiente.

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

## F08.10-R3 — Ingeniería de software (2026-11-28)
Cuatro skills comunes requirements-acceptance, architecture-decisions, implementation-discipline y systematic-debugging 0.3.0: refinamiento focalizado de aceptación parcial, contratos estables, handoff e invalidación selectiva de evidencia, diagnóstico compartido. Base b496ffaffe7023a37cd7ca72265a8a54d4909470; lectura directa de cuatro objetos y reutilización de investigación F06/F07/R2, sin nueva prueba externa. Nueve de trece revisadas documentalmente; IE01–IE10 NOT_RUN, independiente pendiente. Manifiesto 0.120.0, F08 0.23.0, común 0.3.0. Política y roles sin cambios; no instalación ni release. Siguiente R4.

## F08.10-R4 — Operación, seguridad y evolución (2026-11-28)
Refinamiento documental focalizado: git-workflow 0.2.0, tool-mcp-discovery 0.3.0, secure-development 0.2.0 y skill-authoring 0.2.0. Base 38067182a3e61ab44992a116250dde3f6ada7b92; reutilización de investigación previa y evidencia de discrepancia Git R3, sin nuevas pruebas externas. Trece de trece revisadas por autor; OP01–OP10 NOT_RUN, revisión independiente pendiente. Manifiesto 0.121.0, F08 0.24.0, común 0.4.0. Política y roles intactos; sin activación ni release. Siguiente F08.11 revisión transversal y F08.12 consolidación.

## F08-C02 — Inteligencia complementaria: contraste crítico (2026-11-28)
Candidata critical-reasoning 0.1.0: contraste de inferencias materiales, evidencia discriminante y cierre sin autocrítica repetitiva. Fuentes primarias consultadas por extractos: https://arxiv.org/abs/2310.08118, https://arxiv.org/abs/2310.01798 y https://proceedings.iclr.cc/paper_files/paper/2025/file/f3c5e56274140e0420baa3916c529210-Paper-Conference.pdf. Adaptación conceptual original, no extrapolar resultados a Kilo ni copiar procedimientos. Diferenciada de diagnóstico causal, aceptación y pruebas; CR01–CR08 NOT_RUN, independiente pendiente. Manifiesto 0.122.0; F08 0.25.0. Sin activación, laboratorio ni cambio de política. Siguiente C03 innovación aplicada; F08.11/F08.12 conservadas.

## F08-C03 — Innovación aplicada (2026-11-28)
Candidata creative-problem-solving 0.1.0: reformulación, recursos existentes, separación, sustracción, recombinación, inversión, analogía estructural y reducción; filtro por garantías y handoff al decisor. Fuentes consultadas por extractos: https://aitriz.org/pages/triz, https://ojs.ijosi.org/index.php/IJOSI/article/download/175/374/2388, https://www.nasa.gov/reference/4-4-design-solution-definition/ y https://www.nasa.gov/reference/6-8-decision-analysis/. Adaptación original sin matriz industrial obligatoria; no sustituye diagnóstico ni arquitectura. CP01–CP08 NOT_RUN, independiente pendiente. Complementarias 2/6 candidatas; manifiesto 0.123.0, F08 0.26.0, familia complementaria 0.2.0. Sin activación ni laboratorio. Siguiente C04; F08.11/F08.12 conservadas.

## F08-C04 — Inteligencia sistémica (2026-11-28)
Candidata systems-thinking 0.1.0: frontera proporcional, relaciones materiales, comportamiento compuesto, retroalimentación, retardos y propagación; intervención y comprobación integrada sin asumir autoridad. Fuentes consultadas por extractos: https://donellameadows.org/archives/leverage-points-places-to-intervene-in-a-system/, https://sre.google/sre-book/addressing-cascading-failures/ y https://www.flighttestsafety.setp.org/images/STPA_Handbook.pdf. Contraste documental con architecture-decisions, systematic-debugging y team-coordination; no certificación STPA ni sustitución de revisión. ST01–ST08 NOT_RUN, independiente pendiente. Complementarias 3/6 candidatas; manifiesto 0.124.0, F08 0.27.0, familia complementaria 0.3.0. Sin activación ni laboratorio. Siguiente C05; F08.11/F08.12 conservadas.

## F08-C05 — Inteligencia de decisión (2026-11-28)
Candidata decision-intelligence 0.1.0: criterios excluyentes, dominancia contextual, reversibilidad real, sensibilidad y valor de información; decisión autorizada separada de ejecución y aceptación. Fuentes consultadas por extractos: https://www.nasa.gov/reference/6-8-decision-analysis/ y https://analysisfunction.civilservice.gov.uk/policy-store/an-introductory-guide-to-mcda/. Adaptación original sin matrices ni puntuaciones obligatorias; no sustituye arquitectura ni routing. DI01–DI08 NOT_RUN, independiente pendiente. Complementarias 4/6 candidatas; manifiesto 0.125.0, F08 0.28.0, familia complementaria 0.4.0. Sin activación ni laboratorio. Siguiente C06; F08.11/F08.12 conservadas.

## F08-C06 — Síntesis del conocimiento (2026-11-28)
Candidata knowledge-synthesis 0.1.0: procedencia recuperable, integración por propiedad, deduplicación por origen, heterogeneidad, compresión sin pérdida de garantías e invalidación selectiva. Fuentes consultadas por extractos: https://www.w3.org/TR/prov-dm/, https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-12 y https://aclanthology.org/2024.tacl-1.9/. Adaptación conceptual, no implementación PROV ni metodología clínica; no sustituye technical-documentation, critical-reasoning o team-context-recovery. KS01–KS08 NOT_RUN, independiente pendiente. Complementarias 5/6 candidatas; manifiesto 0.126.0, F08 0.29.0, familia complementaria 0.5.0. Sin activación ni laboratorio. Siguiente C07; F08.11/F08.12 conservadas.

## F08-C07 — Eficiencia cognitiva y operativa (2026-11-28)
Candidata resource-optimization 0.1.0: medición, reutilización válida, lectura focalizada, agrupación trazable, concurrencia útil y esfuerzo proporcional sin degradar garantías. Fuentes consultadas por extractos: https://www.anthropic.com/research/building-effective-agents, https://developers.openai.com/api/docs/guides/latency-optimization y https://sre.google/workbook/eliminating-toil/. Adaptación original sin cuotas, cambios de modelo ni infraestructura adicional. RO01–RO08 NOT_RUN; 48 casos acumulados NOT_RUN. Complementarias 6/6 redactadas; manifiesto 0.127.0, F08 0.30.0, familia complementaria 0.6.0. Revisión independiente pendiente, no instalable. Siguiente C08 revisión transversal complementaria; F08.11/F08.12 conservadas.

## F08-C09 — Consolidación complementaria (2026-11-28)
Contraste documental de autor: seis skills C08, política team/policies/AGENTS.md 0.24.0 y permisos/fronteras declarados de los nueve agentes C09. Sin conflicto material identificado en autoridad y permisos; selección residual consolidada en catálogo. Se conservan seis versiones 0.1.0, 48 casos NOT_RUN, revisión independiente pendiente y no instalable. Manifiesto 0.129.0, F08 0.32.0, complementarias 0.8.0. No se certifica runtime ni se modifica política o agentes. Siguiente F08-X01 diseño contextual, preservando F08.11/F08.12.

## F08-X02 — Project Intelligence (2026-11-28)
Candidata project-intelligence 0.1.0: identidad, reconocimiento progresivo, mapa mínimo, vigencia y límites. Contraste por extractos: https://github.github.com/spec-kit/how-to/existing-projects.html, https://docs.bmad-method.org/existing-codebases/set-and-maintain-project-context/ y https://docs.cline.bot/core-workflows/plan-and-act. Adaptación propia sin instalar herramientas ni generar instrucciones por defecto. PI01–PI08 NOT_RUN; independiente pendiente; no instalable. Manifiesto 0.130.0, F08 0.33.0. Ampliación propuesta a 20 perfiles y diez capacidades de blindaje sujeta a análisis de huecos. Siguiente X03 codebase-navigation.

## F08-X03 — Codebase Navigation (2026-11-28)
Candidata codebase-navigation 0.1.0: localización progresiva, referencias semánticas opcionales, fallback textual, consumidores dinámicos y cobertura explícita. Fuentes por extractos: https://aider.chat/docs/repomap.html, https://github.com/oraios/serena/, https://github.com/oraios/serena/issues/478, https://arxiv.org/html/2407.01489 y https://arxiv.org/html/2405.15793. Adaptación original sin instalar índices, MCP ni motores. CN01–CN08 NOT_RUN; 16 casos contextuales acumulados NOT_RUN. Manifiesto 0.131.0, F08 0.34.0, contextuales 0.2.0. Independiente pendiente, no instalable. Siguiente X04 technology-adaptation.

## F08-X04 — Technology Adaptation (2026-11-28)
Candidata technology-adaptation 0.1.0: identidad tecnológica, documentación versionada, discrepancia de versión servida, compatibilidad efectiva, alternativas sin migración y vigencia. Fuentes por extractos: https://github.com/upstash/context7, https://github.com/upstash/context7/blob/master/docs/api-guide.mdx, https://docs.npmjs.com/cli/v11/commands/npm-install/ y https://doc.rust-lang.org/cargo/reference/resolver.html. Adaptación propia sin instalar proveedores ni modificar stacks. TA01–TA08 NOT_RUN; 24 casos contextuales acumulados NOT_RUN. Manifiesto 0.132.0, F08 0.35.0, contextuales 0.3.0. Independiente pendiente, no instalable. Siguiente X05 environment-intelligence.

## F08-X05 — Environment Intelligence (2026-11-29)
Candidata environment-intelligence 0.1.0: frontera de ejecución, condiciones efectivas, conectividad por proceso, recursos y adaptación sin elevar permisos. Fuentes por extractos: https://docs.openhands.dev/openhands/usage/sandboxes/overview (documentación legacy, no contrato actual de Kilo), https://github.com/devcontainers/spec/blob/main/docs/specs/devcontainerjson-reference.md, https://containers.dev/implementors/spec/ y https://docs.docker.com/engine/containers/resource%5Fconstraints/. EI01–EI08 NOT_RUN; 32 casos contextuales acumulados NOT_RUN. Manifiesto 0.133.0, F08 0.36.0, contextuales 0.4.0. Independiente pendiente, no instalable. Siguiente X06 business-domain-intelligence.
