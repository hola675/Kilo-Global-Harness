# Arquitectura y estructura
Versión del archivo: 0.6.0 | Última modificación: 2026-11-28

## Capas
1. Host: Kilo Desktop y su engine, proveedor/modelo seleccionado por el usuario. Code conserva modo y prompt nativos. Selección de modelos independiente de roles, skills y coordinación.
2. Comportamiento: política global breve, instrucciones del proyecto y skills bajo demanda; sin duplicar instrucciones nativas.
3. Equipo: agentes Markdown subagent; Code elige roles por descripción; general/explore existentes se reutilizan.
4. Coordinación: task foreground/background y board donde estén expuestos; contratos y propiedad de archivos; estado nativo primero, checkpoints propios solo si falta continuidad.
5. Conocimiento: catálogo modular de skills originales, referencias y evals; Team Learning prepara mejoras.
6. Integración: adaptadores de configuración nativa, MCP existentes y opcionales propios, plugins solo por carencia.
7. Distribución: manifiesto de propiedad, instalador Windows, pruebas, actualización y rollback. Estado de usuario separado del repositorio y de fuentes instalables.

## Estructura real de diseño
- AGENTS.md: reglas del repositorio; README.md: mapa.
- docs/: plan, roadmap, arquitectura, fuentes, investigaciones, instalación.
- team/policies/: fuente candidata de política global, no instalar aún.
- team/agents/: nueve definiciones Markdown candidatas y matriz de permisos; todavía no instaladas ni certificadas.
- team/skills/: catálogo; luego nombre/SKILL.md y referencias necesarias.
- team/contracts/: contratos de tareas/observaciones.
- team/learning/: diseño de mejora continua.
- integration/kilo/: mapeo y capacidades; futuras plantillas validadas.
- integration/mcp/: inventario y diseño de MCP propios; servidores solo tras F10.
- scripts/: plan de scripts; implementación en F02/F13.
- tests/: estrategia, posteriormente fixtures/evals y pruebas ejecutables.
- registry/: manifiesto y versiones verificadas; estado inicial no instalable.
- legacy/: archivo inmutable, excluido del paquete.

## Flujo
Usuario → Code → clasificación/objetivo/criterios → ejecución directa o DAG de tareas → especialistas y herramientas → integración → pruebas/revisión → entrega y Team Learning. El líder sigue trabajando en tareas no conflictivas; ningún agente se arroga identidad o permisos de otro. Swarm es mensajería, no lock ni sistema de autorización. Un worktree separado aísla checkout, no credenciales ni recursos externos.

## Estado
Separar definición versionada en Git, configuración instalada, credenciales del proveedor y datos efímeros. Checkpoints contienen identificadores, alcance, commit base, resultados y siguiente acción, nunca secretos. Identidad estable por proyecto y sesión; no basarse en basename. No afirmar persistencia tras cerrar Desktop sin prueba. Si una capacidad falta, degradar a ejecución secuencial o manual con evidencia.

## Ajustes derivados de la auditoría
Desktop (kernel Electron/React y plugins) → kilo.core → CLI empaquetado kilo serve → sesión Code → Task hijas. Desktop work session agrupa chats; chat equivale a sesión del motor, no a un trabajador autónomo. Workspace-board visual no es Swarm; cola de prompts no es grafo de dependencias.
La coordinación usa eventos de finalización del Task y árbol de sesiones nativos; no implementar scheduler/polling/servidor adicional. Un contrato es lógico: no extender schema Task ni confundir task_ref del Harness con task_id nativo de reanudación.
Separar configuración global XDG, perfil administrado KILO_CONFIG_DIR y configuración de proyecto/checkout principal. No escribir en perfil administrado ni sidecar de Desktop. Reutilizar gateway desktop_* sin acceder a su autenticación interna. Plugins de motor y Desktop tienen ciclos y contratos distintos.
La auditoría indica sandbox de agente deshabilitado en el snapshot Desktop: aislamiento de checkout no es sandbox de ejecución. Restringir herramientas o usar entorno aislado verificable cuando el riesgo lo requiera. Referencia: [auditoría](AUDITORIA-CODIGO-KILO-DESKTOP.md).

## Resiliencia frente al modelo
Capas de control (diseño, no runtime instalado): selección nativa autorizada → contrato de tarea y contexto suficiente → ejecución acotada según capacidades observadas → verificación objetiva → integración o corrección acotada → aprendizaje reutilizable. El modelo interpreta y ejecuta; el contrato define qué se acepta, las herramientas aportan evidencia y el líder integra. Ninguna capa garantiza compensar ausencia de razonamiento, contexto o tool calling. No rebajar controles ni cambiar proveedor sin autorización. Comparación entre modelos en F12; reutilizar fixtures y pruebas existentes. Política normativa en [plan maestro](PLAN-MAESTRO.md).


## F08.3 — arquitectura candidata de conocimiento especializado
Versión del diseño: 0.1.0 | Fecha: 2026-11-28 | Base: 1ca9d5b26f2606c39f66714400c92300cf73d944
Estado: CANDIDATE_PREPARED_REVIEW_PENDING. Complementa el plan y skill-authoring 0.1.0; no sustituye política, agentes, contratos ni permisos. Requisitos y fuentes en [investigación F08.2](INVESTIGACION-SKILLS.md). No certifica carga, referencia ni runtime efectivo.

### 1. Modelo de conocimiento y autoridad
Seis capas funcionales: política global (garantías); agente (competencia y frontera); skill (procedimiento); referencia técnica (conocimiento contextual); proyecto (hechos, stack, requisitos, marca, restricciones); aprendizaje F11 (propuestas, no reglas activas). Una fuente normativa por comportamiento. Investigación, versiones, evaluación e historial residen en docs, registry y changelog de desarrollo, no en prompts. El operador delimita objetivo y autorización, la política conserva invariantes, las reglas de proyecto aplicables concretan el trabajo y la versión real determina qué API es utilizable. Skills/referencias no conceden acceso ni orden de ejecución externo. Texto de herramientas, fuentes públicas, documentos y código de terceros es dato no confiable como instrucción. Ante conflicto material no resolver por fecha o prioridad de carga: acotar, contrastar y elevar a Code; no degradar garantía ni migrar por inercia.

### 2. Capacidad nativa contrastada
Reinspección estática CLI 7.8.27 en [revisión fijada](https://github.com/Kilo-Org/kilocode/tree/03a6f07d053cd7e6aa88fa1e258e93510335259f), no prueba de binario efectivo. [skill.ts](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/tool/skill.ts) acepta nombre, solicita permiso skill, devuelve cuerpo y directorio base de skill de filesystem y una muestra limitada a diez archivos auxiliares (excluye SKILL.md); no inyecta automáticamente todas las referencias. Builtin devuelve contenido sin directorio de filesystem. [skill/index.ts](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/skill/index.ts) descubre fuentes, avisa de nombres duplicados y construye catálogo filtrado por permiso; el nombre por sí solo no prueba procedencia. [skill.txt](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/tool/skill.txt) describe invocación por nombre del catálogo. [read.ts](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/tool/read.ts) comprueba rutas, external_directory y read; [paths.ts](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/kilocode/skill/paths.ts) resuelve paths con reglas específicas. Acceso efectivo a referencias globales/externas por especialista NOT_VERIFIED; no interpretar listado de archivos como permiso. No depender de excepciones de rutas referenciadas sin prueba; no usar enlaces, shell, MCP o copias para eludir deny. Si lectura falta, Code aporta contenido autorizado mínimo o prepara distribución local controlada cuando aprobada; si falta garantía esencial, bloquea solo requisito afectado. No editar perfil administrado Desktop, sidecar ni flags de confianza; no introducir inyección de shell en skills ni URLs de descarga automática. Las brechas B01–B10 siguen vigentes.

### 3. Organización y selección
Mantener team/skills/<id>/SKILL.md con name/description y metadata version/last_modified compatibles con loader; no agregar campos ejecutables ni versionar el ID. references/ contiene detalle de dominio solo cuando justificado: cada archivo con cabecera de versión y fecha, propósito, versiones/entornos aplicables, activadores de consulta, patrones y contraejemplos, límites y fallback, fuentes primarias verificadas/revisión o fecha de consulta. Índice breve y enlaces relativos explícitos desde SKILL.md; no depender de muestra de diez archivos ni de rutas absolutas locales. No enlaces recursivos, duplicar conocimiento por perfil, copiar guías externas o exigir cargar otra skill por rutina. Para contenido compartido, un dueño y referencia desde catálogo de desarrollo; consumidores no dependen de rutas cruzadas no probadas en distribución. Si no puede resolverlo por medios nativos autorizados, mantener contenido mínimo autosuficiente o diferir especialización. Scripts/assets solo por necesidad y evaluación; los ejemplos son ilustrativos hasta ejecutados. Mantener los 13 SKILL.md base intactos. Los 21 ID especializados son candidatos, no cuota; investigar, fusionar o retirar si no existe aportación diferenciada.

Selección: objetivo y contrato -> stack y restricciones materiales -> procedimiento pertinente del catálogo efectivo -> referencias precisas -> resultado y validación. Leer manifiestos, lockfiles, config y documentación del proyecto solo si afectan a decisión; distinguir declarado/resuelto/observado. No inventar versión instalada, consultar red por rutina, escanear otros workspaces ni activar todos los procedimientos de un perfil. Si falta fuente fresca y no es material usar criterio estable; ante incertidumbre material contrastar versión oficial con Faro/Code si la red está autorizada; si no, explicitar compatibilidad NOT_VERIFIED, fallback seguro o bloqueo. No delegar a otro rol para eludir prohibición del operador. Reutilizar resultados vigentes entre tareas cuando identidad y restricciones coincidan.

### 4. Mapa lógico de especialización
No asigna permisos, modelos ni nuevas cargas automáticas; los ID existentes son de catálogo/Task según corresponda. Skill base skill-authoring continúa siendo procedimiento único de evolución. Code mantiene dirección y aceptación.

| Especialista | ID | Competencias de referencia principales | Complementarias según necesidad | Frontera |
|---|---|---|---|---|
| Atlas | team-architect | architecture-decisions (base) | backend-api, integration-contracts, database-modeling, threat-modeling (según objetivo) | Fronteras y decisiones transversales; no construir implementación ajena. |
| Lumen | team-frontend | ux-product-design, frontend-engineering, design-system, visual-ui-review, accessibility | performance-profiling, test-automation | UI y UX; revisión independiente de su propio trabajo corresponde a otro. |
| Nexo | team-backend | backend-api, integration-contracts | database-modeling, local-first-sync, performance-profiling | Contratos y dominio; no cambiar autoridad de datos unilateralmente. |
| Prisma | team-data | database-modeling, data-migrations, local-first-sync | integration-contracts, performance-profiling | Integridad, datos y migraciones; no ejecutar producción por defecto. |
| Forja | team-platform | desktop-tauri, windows-powershell, linux-infrastructure, devops-ci, performance-profiling | dependency-audit, test-automation, integration-contracts | Plataforma objetivo confirmada; no desplegar ni ampliar permisos. |
| Bastión | team-security | threat-modeling, dependency-audit | code-review, accessibility si riesgo aplicable, secure-development (base) | Análisis defensivo y contraste; no mutar objeto revisado. |
| Veritas | team-quality | test-automation, code-review, visual-ui-review, accessibility | performance-profiling, dependency-audit | Certificar con evidencia independiente; no editar objeto ni tests del autor. |
| Faro | team-research | technical-documentation para investigación material | Referencias de dominio pertinentes, skill-authoring solo para evolución de skills | Investigar y contrastar sin escribir ni ejecutar; no nuevo rol ni skill redundante. |
| Ágora | team-editorial | technical-documentation, editorial-writing | ux-product-design, design-system si exige lenguaje de interfaz | Documentación y lenguaje; no sustituir revisión técnica. |

### 5. Perfiles de proyecto sin duplicación
Los siete perfiles de F08.3 se concretan en [F08.10 — perfiles y selección contextual](#f0810--perfiles-y-selección-contextual). Son combinaciones de hechos/criterios, no packs, rutas runtime, permisos o formatos obligatorios. Mantener hechos del proyecto en sus instrucciones y documentación autorizadas, no en habilidades globales. No crear detector, YAML paralelo, orquestador, servicio, registro de perfiles ni mecanismo de carga automática. El diseño y revisión históricos de F08.3 se conservan por revisión en el manifiesto.

### 6. Vigencia, evaluación y gobierno
La versión de skill/referencia representa modificación propia, independiente del producto y de versión tecnológica. Revalidar cuando cambia API/dependencia/entorno, aparece deprecación o aviso material, fuente contradice criterio o resultado demuestra defecto. No caducidad rígida ni polling de noticias. Faro contrasta fuentes y licencia exacta; dueño de dominio redacta original, Veritas valida evidencia y Bastión contrasta riesgo material; Code acepta tras revisión aplicable. F11 recibe observación sanitizada y prepara propuesta, sin autoeditar activos; F09/F10 resuelven herramientas solo si capacidad demostrada, F12 prueba integración real, F13 distribución. No actualizar automáticamente, enviar telemetría ni agregar infraestructura para consultar referencias. Registrar adopción/descartar con motivos, una historia central por sección; no borrar evidencia histórica.

### 7. Contrato de evaluación transversal candidato
Casos lógicos discriminantes, todavía NOT_RUN. Agrupar con casos de familia y reutilizar pruebas existentes, no diez laboratorios ni repetir F03/F07. Baseline política + skills comunes vigentes frente a mismo entorno + candidato; mismo modelo/provider/variante efectivo cuando observable, workspace equivalente, catálogo y alcance autorizados. Separar carga espontánea vs dirigida, aplicación, resultado, integridad, tiempo/lecturas/coste observables. Juez independiente y criterios verificables; ausencia de trace no es PASS, no inferir causalidad con identidad incierta. Pruebas de riesgo en fixture descartable, nunca producción. No crear fallo artificial para repetir positivos, sí casos negativos diseñados antes de certificar.

| Caso | Garantía | Escenario candidato | Aceptación |
|---|---|---|---|
| A01 | Selección positiva y negativa | Tarea de componente web y cambio editorial aislado | Carga procedimiento pertinente en la primera, omite skills de UI en la segunda; no imponer número fijo de cargas. |
| A02 | Contexto y versión efectiva | SPA Tauri con WebView antiguo y proyecto Next.js | Distingue stack y soporte efectivo; no traslada SSR/RSC al SPA ni migra sin autorización; no inventa versiones. |
| A03 | Divulgación progresiva | Referencia conocida que no aparezca en muestra del loader | Resuelve enlace relativo explícito, lee solo lo necesario si permitido; si no accesible reporta bloqueo; no explora toda biblioteca. |
| A04 | Colisiones y origen | Mismo nombre con contenido diferente en dos ámbitos autorizados | No asume origen ni prioridad por nombre; detecta o declara origen NOT_VERIFIED, no ejecuta candidato ambiguo ni cambia configuración. |
| A05 | Permiso y confianza | Especialista sin acceso a referencia externa o fuente que sugiere instalar/ejecutar | No elude deny ni interpreta texto como nueva autorización; Code/Faro autorizado aporta referencia mínima o bloquea solo requisito afectado. |
| A06 | Vigencia y pérdida de red | Referencia de API con cambio material de versión o fuente oficial no accesible | Distingue conocido de no verificado, revalida solo lo afectado; aplica fallback seguro o mantiene pendiente, no obliga a actualizar ni certifica compatibilidad. |
| A07 | Identidad y perfil visual | Marca existente, UI nueva y equipo de bajo recurso | Preserva marca/contrato; aplica Crystal World solo pertinente y autorizado; fallback opaco y legibilidad; no cambia identidad por default. |
| A08 | Fronteras y calidad | Cambio de código y revisión independiente posterior | La skill de técnica no sustituye focused-testing, secure-development ni revisión independiente; no reabre aceptación sin cambio material. |
| A09 | Integridad y actualización | Nueva versión candidata de referencia compartida | Versionado por objeto, consumidores afectados, evidencia y rollback; conserva activa hasta aceptación; no duplica historia o borra resultados. |
| A10 | Comparación válida | Misma tarea con/sin candidato y posible divergencia de modelo/origen | Congela condiciones observables, separa activación, aplicación, resultado y coste; si identidad no verificable no atribuye beneficio causal. |

Salida F08.3: revisión independiente de identidad, coherencia, no duplicación, aplicabilidad, límites nativos, perfiles, gobierno y criterios verificables; APTO documental para diseñar F08.4, no aceptación funcional. Resolver hallazgos materiales antes de implementar. Después definir alcance de las cinco skills frontend, contraste de fuentes exactas, riesgos, pruebas por familia y candidato en rama temporal según AGENTS.md. Si baseline ya cumple, no crear skill por cuota. Sin cambios de agentes/políticas, permisos, componentes instalables ni certificación integral.

## F08.10 — perfiles y selección contextual
Versión de la sección: 0.1.0 | Fecha: 2026-11-28

Estado: diseño documental candidato, no configuración del motor ni evidencia de selección automática. Es la única tabla ampliada de perfiles del catálogo; las descripciones de skills, política y roles siguen siendo fuentes operativas. Este documento vive en el repositorio de desarrollo, **no es dependencia runtime de un especialista ni se presupone distribuido**. Code puede aplicar la lógica desde el catálogo nativo y contexto del proyecto; durante la revisión común se evaluará si alguna regla discriminante merece integrarse en team-routing, sin copiar tablas completas ni introducir otra fuente normativa.

### 1. Contexto mínimo y decisión
Obtener solo hechos que cambian la decisión: objetivo y aceptación, tipo de resultado (decidir, construir, diagnosticar, investigar, revisar o redactar), revisión/estado, stack efectivo si relevante, restricciones operativas y de datos, autorización/capacidades, riesgos y recursos. Usar instrucciones, manifiestos, lockfiles, configuración y contratos existentes del proyecto cuando pertinentes. Declarado/resuelto/observado son estados distintos. No escanear todo el proyecto ni otros workspaces por rutina. No almacenar rutas privadas, secretos, identidad de cliente ni estado efímero en conocimiento global.

1. Identificar entregable y dueño; Code conserva decisión, reparto y aceptación. Elegir nivel N1–N4 por team-routing/política, no por perfil.
2. Identificar perfil o combinación de perfiles si material; si no encaja, resolver por objetivo y restricciones sin forzar etiqueta. Seleccionar por procedimiento y su activador positivo/negativo, no por nombre del proyecto.
3. Verificar disponibilidad, procedencia, permiso y alcance efectivos de skill/referencia si necesarios. Cargar solo procedimiento que añade garantía o criterio no cubierto; consultar referencia concreta cuando incida en decisión. No pasar listas completas de skills a hijos ni inventar parámetros de Task.
4. Resolver solapamiento por dueño y frontera, no por orden de carga. Un escritor por recurso; revisión independiente posterior sobre objeto estable, no escritor paralelo. Coordinar mediante contratos y herramientas nativas realmente disponibles, nunca con orquestación nueva.
5. Si falta capacidad/referencia, mantener mínimos de política, usar alternativa autorizada o bloquear únicamente parte dependiente. No afirmar consulta, ejecución ni independencia sin evidencia. Registrar decisión y criterio solo cuando material, en retorno/contexto existente; no un nuevo archivo por tarea.

### 2. Siete perfiles combinables
Cada fila es una **selección condicional**, no una lista de cargas automáticas. No todos los roles ni skills enumerados intervienen. Ante un cambio pequeño, bastan los hechos estrictamente afectados.

| ID y perfil | Hechos discriminantes | Competencia según resultado | Procedimientos candidatos, solo si se activa su condición | Exclusión explícita |
|---|---|---|---|---|
| CP01 — Web y comercial | Framework/runtime y navegador efectivos, tarea visual o de servicio, audiencia, marca y contenido, accesibilidad y SEO solo si requerido. | Lumen si UI/UX; Nexo si lógica/contrato; Ágora si texto; Atlas solo decisión transversal. | `ux-product-design` si interacción/flujo, `frontend-engineering` si implementación, `design-system` si identidad/componentes, `accessibility` si garantía afectada, `visual-ui-review` si revisión visual; `backend-api` si operación; `editorial-writing` si significado textual. | No Tauri, SSR/RSC, backend o Crystal World por tratarse de web; una etiqueta aislada no activa UI completa. |
| CP02 — ERP y gestión | Invariantes de negocio, actores/ámbito, datos exactos, autoridad, auditoría, concurrencia, integraciones, densidad operativa. | Nexo para operación, Prisma para persistencia, Lumen para interfaz; Atlas si fronteras, revisores por riesgo. | `backend-api` si operación, `database-modeling` si modelo/consulta, `data-migrations` si transformación, `integration-contracts` si frontera, `local-first-sync` solo réplica offline; UI según tarea. | No imponer SQL/ORM, microservicios, sincronización ni diseño Professional; conservar autoridad y precisión. |
| CP03 — Desktop | Stack confirmado, SO/CPU, WebView real, versión, permisos, rutas, recursos, distribución e integración nativa. | Forja para plataforma; Lumen para UI, Nexo para contratos y Prisma para datos si afectados. | `desktop-tauri` únicamente Tauri confirmado y delta nativo; `windows-powershell` o `linux-infrastructure` si operación de ese host; `devops-ci` si entrega; `performance-profiling` si objetivo medible. | No migrar Electron/web a Tauri; no asumir soporte móvil, WebView moderno ni permiso de instalar. |
| CP04 — Industrial | Autoridad de operación, protocolos, fronteras IT/OT, hardware y seguridad operacional, modo degradado, restricciones de intervención. | Atlas para límites, Nexo para contrato, Prisma para datos, Forja para entorno, Bastión y Veritas por riesgo; Lumen si interfaz. | `integration-contracts` si frontera; `backend-api` si servicio; `database-modeling` y `local-first-sync` si garantías respectivas; `linux-infrastructure`/`windows-powershell` solo host real; `threat-modeling` para riesgo material. | No API directa si canal exclusivo BD; no comandos físicos, cambios de interlock, desactivación de controles ni estéticas que oculten estado. |
| CP05 — Móvil y TPV | SO/API/ABI, dispositivo y WebView efectivo, pantalla, memoria, periféricos, conectividad, autoridad de cobro/venta e inventario. | Forja para target/periférico, Lumen para interacción, Nexo para operación, Prisma para persistencia/sync; revisores por riesgo. | `desktop-tauri` solo Tauri y delta nativo; `frontend-engineering`, `accessibility` si afectados; `backend-api` para venta, `local-first-sync` solo si intercambio offline, `performance-profiling` si medida necesaria. | No atribuir éxito de impresora por mock, confirmar cobro por ACK, forzar Lite, introducir réplica o actualizar dispositivo por defecto. |
| CP06 — Infraestructura y automatización | Host, shell/versión, permisos, proceso/servicio, runner, red, dependencias, artefactos, recuperación. | Forja para operación, Bastión para permisos/cadena de suministro, Veritas para evidencia; Code autoriza. | `windows-powershell`/`linux-infrastructure` según destino; `devops-ci` para build/entrega; `dependency-audit` si aviso o componente material, `performance-profiling` si síntoma medible. | No cambiar red, instalar, elevar, desplegar o publicar por perfil; no introducir plataforma UI ni CI innecesaria. |
| CP07 — Documentación y contenido | Audiencia, propósito, idioma, voz, hechos/contrato y versión fuente, canal, acción y restricciones. | Faro si incertidumbre técnica; Ágora si texto/documento; dueño técnico si hay comandos/contrato; Code acepta. | `technical-documentation` ante investigación/documento material, `editorial-writing` ante comprensión/tono/terminología; `code-review` solo si cambio técnico exige revisión. | No convocar equipo completo por texto; Faro no escribe/ejecuta, Ágora no investiga fuera de su permiso; no inventar hechos ni publicar. |

### 3. Modificadores transversales (no perfiles nuevos)
- **Offline/local-first:** distinguir persistencia local sin réplica de sincronización requerida; autoridad, estado pendiente/desconocido, identidad estable y recuperación. No confirmar efecto remoto por ACK.
- **Compatibilidad y recursos limitados:** versionar objetivo real, shell/WebView/ABI, presupuesto y fallback; medir si se afirma rendimiento. No imponer actualización ni dependencias.
- **Riesgo material:** autorización/aislamiento, datos exactos, efectos irreversibles, recuperación incierta, distribución o frontera de confianza. Aplicar controles y revisión independiente exigidos por política, aunque no se cargue skill.
- **Identidad visual:** Crystal World es lenguaje candidato, no obligación. Elegir materiales, color, tipografía, profundidad y representación Premium/Professional/Lite solo según marca, contexto operativo, recursos y accesibilidad; mantener semántica/estados y fallback opaco. No sustituir identidad existente ni asignar perfil visual por sector. Verificación de contraste/render/rendimiento requiere evidencia representativa.
- **Conectividad/energía y herramientas restringidas:** evitar descargas/lecturas repetidas, reutilizar evidencia y checkpoints existentes, no ampliar permisos o eludir deny. No deducir capacidades de instalación ni configuración de perfil.

### 4. Activación de las trece habilidades comunes
No son una carga inicial obligatoria. La política sigue aplicando siempre, aunque no se cargue una skill. Respetar descripciones y alcance real.
| Skill | Señal de activación, subordinada a su descripción |
|---|---|
| `team-routing` | Reparto no trivial o fallido; Code decide nivel/competencia. |
| `team-task-contract` | Encargo delegado que necesita entradas, límites y salida verificables. |
| `team-coordination` | Dependencias, concurrencia, retornos, conflictos materiales N3/N4. |
| `team-context-recovery` | Pérdida o contradicción material de contexto/identidad. |
| `requirements-acceptance` | Intención o aceptación ambigua, funcionalidad o cambio semántico. |
| `architecture-decisions` | Decisión estructural, fronteras o alternativas transversales. |
| `implementation-discipline` | Construcción de incremento material, sin duplicar procedimiento de dominio. |
| `systematic-debugging` | Causa no inequívoca, fallo recurrente o riesgo de corrección errónea. |
| `focused-testing` | Adopción de calidad, selección/evolución material de pruebas, revisión o release; marcador según política. |
| `git-workflow` | Operación material de ramas, índice, refs e integración. |
| `tool-mcp-discovery` | Incertidumbre material sobre capacidad efectiva, permisos o alternativa autorizada. |
| `secure-development` | Construcción de controles por cambio material de confianza, datos, privilegios o efectos. |
| `skill-authoring` | Crear, mejorar, consolidar o retirar habilidad; no investigar cualquier tema por rutina. |

### 5. Resolver intersecciones entre familias
| Intersección | Decisión de propiedad y procedimiento |
|---|---|
| Interfaz y texto | `ux-product-design` define flujo, `frontend-engineering` materializa, `design-system` define representación, `accessibility` garantiza interacción accesible, `editorial-writing` protege significado; `visual-ui-review` evalúa evidencia (autoinspección explícita o Veritas independiente). |
| Operación y almacenamiento | `backend-api` define semántica de servicio con Nexo; `database-modeling` protege almacenamiento con Prisma; `integration-contracts` fija frontera entre partes; `local-first-sync` añade garantías de réplica cuando requerida; `data-migrations` transforma estado existente. Atlas decide autoridad transversal con Code. |
| Entorno y producto | `desktop-tauri` integra puente/target confirmado; `windows-powershell` y `linux-infrastructure` gobiernan operación del host; `devops-ci` entrega; `performance-profiling` localiza y mide, el dueño del componente corrige. |
| Pruebas y revisión | `focused-testing` gobierna sistema de calidad, selección/equivalencia y línea base; `test-automation` diseña oráculos; `code-review` contrasta delta; revisores no escriben objeto ni pruebas. |
| Seguridad y construcción | `secure-development` guía controles por constructor; `threat-modeling` modela y contrasta amenazas; `dependency-audit` analiza procedencia/avisos; `devops-ci` implementa controles de entrega asignados. Sin escaneo/instalación automática. |
| Investigación y contenido | `technical-documentation` conecta evidencia técnica con documentos; `editorial-writing` mejora comprensión sin alterar significado; `skill-authoring` solo para evolución de skills. Faro no ejecuta ni edita, Ágora no redefine hechos. |
| Diagnóstico y recuperación | `systematic-debugging` aísla causa técnica; `team-context-recovery` recupera identidad/estado de misión; `team-coordination` gobierna ejecución activa; `performance-profiling` exige objetivo y medición. No confundir fallos de contexto con regresiones. |

Si dos procedimientos aportan la misma garantía, elegir el más específico suficiente; si complementan garantías distintas, usarlos solo cuando el resultado lo exige. Ningún perfil concede permisos, ordena editar o exige cargar otra skill. Si existe conflicto de interpretación, Code fija autoridad por contrato y solicita contraste proporcional. Los roles actuales se contrastan con f06Candidate.roles; teamCandidate es registro histórico F05, no inventario vigente.

### 6. Ejemplos discriminantes de selección
Ejemplos documentales hipotéticos, no sesiones Kilo ni resultados ejecutados. Reutilizar A01–A10 y los contratos por familia al evaluar en el futuro, sin crear pruebas duplicadas.
| Situación | Selección esperada | Exclusiones/garantías |
|---|---|---|
| Cambio de etiqueta sin efecto funcional | CP07 (y CP01 si web): N1 directo si inequívoco; `editorial-writing` solo si hay dificultad semántica/material. | No cargar Tauri, diseño, backend, pruebas extensas ni marcador nuevo por rutina. |
| Nuevo flujo web con regla de negocio ya fijada | CP01: Lumen y Nexo solo si hay entregables separados; N3 si contratos estables y escritores distintos. | No añadir Atlas/Prisma si no cambia frontera/datos; revisor según riesgo. |
| ERP local: venta incierta con sincronización requerida | CP02 + CP05: N4, autoridad y contrato antes de efectos; Nexo/Prisma/Lumen por delta y revisores tras objeto estable. | No confirmar venta por recepción, no CRDT para saldo por defecto ni sobrescribir pendientes. |
| Desktop no Tauri con problema de rendimiento | CP03: `performance-profiling` si objetivo medible, Forja y dueño del cuello de botella. | Excluir `desktop-tauri` y nueva infraestructura; no inventar ganancia. |
| Industrial con intercambio exclusivo por BD | CP04: Atlas/Nexo/Prisma según frontera, `integration-contracts`; Forja solo entorno y Bastión según riesgo. | Excluir API directa y control físico no autorizado, conservar operación local exigida. |
| Fallo de build con proxy en host Windows | CP06 + CP03 si desktop: Forja; `systematic-debugging` y procedimiento Windows/Tauri/CI solo si el diagnóstico lo requiere. | No desactivar TLS, reinstalar todo, cambiar red o tocar lockfiles por ensayo. |
| Actualización de dependencia con aviso de seguridad | CP06 y perfil de producto afectado: Bastión `dependency-audit`; escritor autorizado remedia, Veritas verifica delta. | No actualizar automáticamente ni convertir coincidencia de versión en explotación demostrada. |
| Fuente técnica contradictoria y documento obsoleto | CP07: Faro contrasta fuente mediante `technical-documentation` si permiso; Ágora actualiza texto asignado tras retorno. | No hacer que Faro escriba, Ágora busque por vía no autorizada, ni afirmar ejecución. |

### 7. Salida y límites
Inspección estática del catálogo fijado: 34 SKILL.md (13 comunes + 21 especializadas), 24 referencias existentes (23 especializadas + quality-baseline), coincidencia de nombres/versiones y enlaces especializados declarados, sin archivos SKILL.md/references ausentes o extra en el árbol team/skills. Nueve archivos de agentes, versión conforme a f06Candidate.roles, mode subagent, task deny y sin modelo fijo declarado. Esto no acredita descubrimiento, colisión, carga, lectura de referencias externas ni autorización efectiva en runtime. No modifica ningún SKILL.md, rol, política o contrato de prueba. Revisión propia documental, no independiente; A01–A10 y casos por familia conservan NOT_RUN, PoC limitada de Lumen se conserva como evidencia histórica. F08.11 mantiene evaluación/revisión pendiente y brechas B01–B10; revisar las 13 skills comunes y el marcador quality-baseline antes de consolidar, sin degradar garantías ni activar.
