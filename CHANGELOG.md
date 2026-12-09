# Historial resumido por sección
Versión del archivo: 0.376.0 | Última modificación: 2026-12-08

## 2026-12-08 — hardening MCP: pre-journal durability, TOCTOU/ACL mitigations, auto-recovery demo
- GlobalMcpAdmin 0.8.5: journal-first durability (intent persisted BEFORE temp creation), double hash-check before atomic Move (TOCTOU mitigation), temp ACL via directory inheritance + explicit Set-Acl (residual window documented). BLOCKED_CONFIG_DRIFT recovery procedure documented in ROADMAP.
- Test-GlobalMcpAdmin 0.6.5: existing "lost-temp revocation rebuilt target with coexisting overlay" test demonstrates auto-recovery path with native config active (team-data requirement satisfied).
- All 22 synthetic tests PASS; core regression 79-file suite PASS; parser/JSON/git diff PASS.
- Residual risks accepted: TOCTOU between hash-check and Move (non-locked writers), ACL inheritance milliseconds window, BLOCKED_CONFIG_DRIFT is not revocation but reactivation block requiring manual restore→verify→activate.

## 2026-12-08 — administración MCP y descubrimiento operativo
- Administración: dominio MCP modular y selectivo agregado al administrador existente (dispatcher 0.7.3, módulo 0.8.5); staging npm/uv/portable con supply gates, promoción y overlay recuperables, estado schema v2 con lectura fail-closed de registros v1 sin hash, revalidación de candidatos, revocación activa fail-closed con recuperación hacia delante y estado `BLOCKED_CONFIG_DRIFT` cuando el archivo externo no puede tocarse sin sobrescribir cambios ajenos.
- Plataforma: Forja verificó Node 26.12.1, npm 12.2.2, uv 0.13.8 y PowerShell 7.6.8 sin instalar; se detectó npm.cmd duplicado en PATH y el módulo fija el shim junto al único Node con configuración npm aislada.
- Calidad: suite sintética 0.6.5 y regresión del administrador core PASS; cubren migración conservadora, revocación/revalidación, interrupción y commit-forward con overlay coexistente, estado bloqueado ante drift externo, confirmación, rollback, desinstalación y concurrencia. Parser PowerShell, JSON del registro/plantilla y `git diff --check` PASS. CI Windows para el head `95e625a` pasó; el follow-up requiere checks nuevos. No se instalaron dependencias opcionales ni se activó servidor real.
- Gobierno/registro: documentación y estado de candidatos reflejan gates pendientes. Sesión expone 45 skills y 24 referencias; AGENTS global, Crystal World renderizado, catálogo MCP efectivo/ACL por rol, Lumen visual, revisión independiente y Desktop E2E siguen sin certificación.
- Revisión: head `95e625a` obtuvo CI Windows y Veritas PASS; Prisma identificó que una interrupción podía restaurar el record activo después de Verify fallido. El follow-up 0.8.5 completa hacia delante la revocación journalada y deja explícito el bloqueo ante drift externo para preservar datos ajenos. Revisión y CI de la nueva cabeza pendientes; no retirar Draft ni integrar hasta su aceptación. Persiste el riesgo TOCTOU entre el último hash-check y reemplazo del overlay.

## 2026-11-24
- Investigación: archivo legacy, Kilo nativo, comparación de harness públicos y Task Observer.
- Gobierno: plan maestro, roadmap F00–F14, arquitectura y política candidata, reglas del repositorio.
- Equipo: roles, contratos y catálogo de 35 skills candidatas (13 base + 21 especializadas + 1 aprendizaje).
- Integración: estrategia Kilo/MCP, dependencias y plan de scripts.
- Calidad: matriz de certificación y manifiesto no instalable. Sin código de runtime ni release publicada; F02 pendiente.
Cada sección se actualiza aquí con cambios resumidos; no repetir historial en cada archivo. La versión del archivo y la versión de release son independientes.

## 2026-11-24 — revisión tras auditoría de código
- Investigación/arquitectura: fuente Desktop 1.0.0 y CLI 7.8.27 fijadas; capas, sesiones, cola, gateway, perfiles y precedencia.
- Gobierno/roadmap: F02/F03 desglosadas; gates de permisos, shadowing, reanudación y simultaneidad; F10 posterior a F11, opcional con evidencia.
- Equipo: Code nativo, profundidad 1 inicial, resolución nativa de modelos, permisos reales y mapeo Task/Swarm; activación Team Learning tras certificación.
- Integración/distribución: separar plugins Desktop/CLI y MCP; preservar ownership administrado y par de versiones probado.
- Calidad: nuevos casos específicos, estado estático separado de runtime. 15 archivos de diseño actualizados a versión individual 0.2.0; catálogo 35 y roles 9 sin cambios. No se publica release ni se modifica legacy.

## 2026-11-24 — comprobación F02
- Runtime: versión CLI empaquetada 7.8.27 confirmada por operador; inventario estático, sin pruebas de agentes.
- Calidad: guía de laboratorio F03 y exclusión Git de bytecode Python; F02.4 pendiente de creación local. Artefacto VX anterior no es evidencia actual.

## 2026-11-24 — primera prueba nativa
- Calidad/runtime: F03.1 con marcadores y llamada foreground correctos según informe del operador (PASS_REPORTED parcial). F02 cerrado como inventario limitado, no certificación. Preparada prueba background/Swarm. Facturación, permisos, solapamiento y recuperación aún no certificados.

## 2026-11-24 — delegación asíncrona y Swarm
- Runtime/calidad: dos hijos background, comunicación, continuidad tras delegación y ambas notificaciones reportadas correctamente. Solapamiento y modelo de hijos no verificados. Pruebas focalizadas de intervalos, cursor y permiso negativo preparadas.
- Política: cierre definitivo tras resultados requeridos, estados diferenciados y concurrencia sin conflicto de escrituras. No instalada. F03 sigue abierta.

## 2026-11-24 — solapamiento observable
- Runtime/calidad: intervalos Swarm A/B con 17.256 ms de intersección, marca Code dentro, cursor incremental y notificaciones originales reportados. No certifica inferencia simultánea ni modelo de hijos. F03 abierta.
- Política: evitar reanudación por mera demora de notificación; task_id solo para trabajo adicional autorizado o recuperación de fallo confirmado. Preparada prueba focalizada de permisos; sin instalación global.

## 2026-11-24 — permisos del lector
- Calidad/runtime: lectura y ausencia reportada de herramientas mutantes; hash del fixture antes/después idéntico. No hubo rechazo explícito ni prueba de aislamiento.
- Equipo: distinguir lector de constructor; F03.4B de edición y shell positivos preparada. Sin instalación global ni cambios en legacy.

## 2026-11-24 — constructor y control de modelo
- Runtime/calidad: seis herramientas del constructor operativas según reporte, verificación externa de hash pendiente. Modelo del hijo kilo/kilo-auto/free difiere del objetivo autorizado.
- Gobierno/integración: modelo uniforme obligatorio, precedencia nativa auditada y prueba focalizada F03.4C; no instalación, no cambios de facturación ni configuración global.

## 2026-11-24 — resolución de modelo Gateway
- F03.4C: referencia directa openai/gpt-6-luna falló; selección uniforme sigue bloqueada. Hipótesis de ID calificado kilo/openai/gpt-6-luna, pendiente de catálogo y prueba F03.4D. Sin cambios de configuración local ni facturación.

## 2026-11-24 — catálogo Gateway confirmado
- Integración/calidad: CLI lista la referencia calificada y operador actualizó el lector de laboratorio. Verificación externa posterior del contenido del constructor y hash intacto del lector. Pendientes ejecución uniforme en Desktop y facturación, sin instalación global.

## 2026-11-24 — resiliencia e independencia de modelos
- Runtime: selección explícita por agente y coincidencia comercial de Luna reportadas; proveedor independiente y facturación no verificados.
- Gobierno/arquitectura: Luna provisional; selección central configurable, modelos gratuitos y de pago autorizados, contratos y verificación objetiva independientes del modelo, adaptación acotada y comparación F12. F03.4E preparada. Se consolidó detalle de resolución en integración y evidencia en laboratorio; sin instalación global.

## 2026-11-24 — configuración central y continuidad
- Runtime: lector sin modelo individual ejecutado con modelo coincidente con configuración central; precedencia exacta y facturación pendientes.
- Calidad: casos focalizados de reanudación de hijo propio, aislamiento Swarm y rechazo de reanudación desde otra raíz preparados; sin instalación global.

## 2026-11-24 — reanudación y separación de tableros
- Runtime: mismo hijo reanudado con contexto y modelo reportados, nueva lectura y mensaje Swarm. Raíz B no muestra el mensaje de A en la muestra.
- Calidad: aislamiento universal no certificado; preparado caso negativo de parentesco con hijo propio de laboratorio. Sin instalación global ni repetición de positivos.

## 2026-11-24 — control de parentesco
- Runtime/calidad: rechazo explícito de reanudación desde raíz distinta, sin reintento reportado. Preparada prueba de error de lectura y recuperación lógica; fallo terminal, cancelación, compactación y reinicio permanecen separados. Sin instalación global.

## 2026-11-24 — recuperación lógica de tareas
- Runtime/calidad: error de read, BLOCKED, corrección de alcance y reanudación del mismo hijo con resultado válido reportados. No error terminal de Task.
- Política: distinguir bloqueo/fallo/cancelación, preservar evidencia, corregir antes de reintentar y respetar cancelación explícita; preparada F03.5D según control Stop subagent de Desktop. Sin instalación global.

## 2026-11-24 — cancelación y continuidad
- Runtime/calidad: estados running/cancelled/completed, mismo hijo y lectura recuperada reportados; continuidad de contexto parcial. Preparada compactación nativa /compact de raíz entre turnos. Fallo terminal y reinicio no certificados; sin instalación global.

## 2026-11-24 — recuperación de checkpoint y estado histórico
- Calidad: siete campos recuperados; ejecución de compactación no acreditada. Resumen intermedio conserva running frente a completed reportado previamente para mismo hijo.
- Política: reconciliar estado operativo con evidencia nativa reciente antes de actuar; preparar F03.5F de reapertura ordenada. Sin instalación global ni publicación de IDs.

## 2026-11-24 — continuidad y estado unknown
- Calidad: raíz, checkpoint y referencia hija recuperados; ejecución actual unknown, reinicio no acreditado. Auditoría confirma fallback unknown cuando falta estado de participante en snapshot, no causa concreta.
- Política: conservar por separado resultado verificado y estado actual; no reanudar automáticamente ni repetir evidencia válida. Sin instalación global.

## 2026-11-24 — compactación y reapertura confirmadas
- Calidad: operador confirma ejecución/finalización de /compact y cierre/reapertura; recuperación de contexto e identidad reportada, persistencia del estado operativo no verificada.
- Rendimiento: F03.6 preparada con auditoría declarativa comparable directa/delegada y métricas observables. Sin ejecución remota de laboratorio ni instalación global.

## 2026-11-24 — baseline de delegación
- Rendimiento: UI reporta 18s directo, 59s delegado y 19s hijo, resultados principales coincidentes; una muestra, métricas de coste no disponibles y discrepancias de líneas no resueltas.
- Política: directo para tareas breves, delegación justificada y validación proporcional. Preparada F03.7A de techo de sesión condicionada a control real. Sin instalación global.

## 2026-11-24 — límites de permisos de sesión
- Calidad: precheck NOT_VERIFIED, herencia de sesión bloqueada por falta de control accesible acreditado. Preparado caso diferencial de edición por archivo en perfil descartable.
- Política: distinguir permisos por agente/proyecto/sesión y no equiparar contrato con confinamiento. Sin instalación global.

## 2026-11-24 — bloqueo previo a edición granular
- Calidad: perfil y fixtures preparados, hashes intactos; no ejecución de especialista granular ni edit acreditada. Preparado diagnóstico de identidad/Task/descubrimiento y despacho explícito sin nesting ni cambios globales.

## 2026-11-24 — edición granular comprobada
- Calidad: despacho corregido, edición autorizada y rechazo explícito de edición protegida reportados; hashes externos verifican diferencia e integridad. apply_patch comparte permiso edit según fuente; herramienta exacta por llamada no acreditada.
- Política/contrato: capacidades semánticas y herramientas expuestas, sin eludir denegaciones. Preparada F03.8 de coordinación sin reanudación redundante. Sin instalación global.

## 2026-11-24 — coordinación y transición limitada a F04
- Calidad: dos notificaciones, trabajo independiente y no reanudación reportados; integración parcial por error de ruta, ausencia de polling no acreditada.
- Política/contrato: referencias concretas y base de workspace; retorno terminal no equivale a aceptación. F03 cerrada como PoC limitada para desarrollo candidato; F04.1 preparación de prueba de instrucciones globales, sin instalación ni certificación integral.

## 2026-11-24 — diagnóstico de rutas globales
- Integración: directorios de usuario y perfil Desktop existentes; tres archivos globales ausentes según operador. Preparada prueba temporal de marcador aleatorio, creación exclusiva y retirada por hash; carga efectiva pendiente. Sin instalación global definitiva.

## 2026-11-24 — resolución de instrucciones globales
- Runtime: marcador global no disponible, marcador proyecto correcto. Auditoría distingue Global.Path.config XDG y servicio global.config con override de Desktop; preparada alternativa instructions absoluta desde JSONC global de usuario, condicionada a ausencia de conflictos y propiedad comprobable. Sin instalación global ni modificación de perfil.

## 2026-11-24 — protección de configuración existente
- Integración: preflight abortó por kilo.jsonc de usuario existente. Preparada prueba de overlay kilo.json mediante merge nativo, condicionada a ausencia de instructions y otros candidatos, con verificación de hashes y retirada selectiva. No se sobrescribe configuración existente.

## 2026-11-24 — recuperación de instrucciones explícitas
- Integración: overlay creado sin sobrescribir JSONC, último informe devuelve marcador global y de proyecto; cotejo local exacto y retirada pendientes. Estrategia complementaria candidata condicionada a compatibilidad y propiedad. Sin instalación definitiva.

## 2026-11-24 — recuperación de referencias de la prueba global
- Integración: cierre abortado antes de retirar por variables de sesión ausentes. Preparada recuperación con hashes históricos de configs y comparación exacta con plantilla conocida del marcador; no se afirma hash histórico de AGENTS.md. Incorporar registro local persistente de propiedad en futuras pruebas. Limpieza aún pendiente.

## 2026-11-24 — normalización nativa de configuración
- Integración: hash original coincide según flujo, overlay difiere; retirada abortada. Fuente confirma inserción automática de $schema, causa local no verificada. Preparada comprobación semántica estricta y retirada autorizada solo de temporales identificados. F13 deberá contemplar normalización nativa y propiedad persistente.

## 2026-11-24 — núcleo global candidato
- Integración: F04.1 PASS_RECOVERED reportado, schema oficial presente, temporales retirados y original intacto. Limitación de hash histórico del marcador conservada.
- Política: núcleo operativo v0.14.0 consolidado en siete secciones, routing N1–N4, contrato, capacidad, seguridad, calidad, recuperación y evolución condicionada. Matriz F04 preparada; validación funcional NOT_RUN, sin activación ni release.

## 2026-11-24 — preparación de evaluación del núcleo
- Calidad: revisión estática del candidato sin cambios de política; script temporal F04 con registro de propiedad persistente, schema y protección de originales. Prueba funcional Windows NOT_RUN; no instalador definitivo ni activación automática.

## 2026-11-24 — recuperación textual del núcleo
- Calidad: versión, marcador temporal, proyecto, identidad declarada y routing reportados; cotejo persistente de marcador/hashes pendiente. Preparado C1 sin inducir selección de nivel ni herramienta. Conducta y retirada NOT_RUN.

## 2026-11-24 — carga del núcleo y primer resultado funcional
- Calidad: cuatro MATCH del script Verificar y marcador cotejado; C1 contenido correcto, routing no acreditado. Preparado C2 de coordinación con rutas exactas y aceptación de resultados. Retirada y certificación completa pendientes.

## 2026-11-24 — desviaciones de coordinación C2
- Calidad: contenidos correctos y dos delegaciones, duplicación de lecturas y ampliación de alcance no justificadas; C2 no supera aceptación completa. Propuesta de ajuste focalizado tras C3–C6, evaluación de decisiones separada de runtime. Política y script activos de prueba sin cambios; retirada pendiente.

## 2026-11-24 — corrección focalizada del núcleo
- Calidad: C3–C6 decisiones correctas, sin certificación de ejecución. C2 conserva fallo de coordinación.
- Política: v0.15.0 refuerza despacho temprano, propiedad de ejecución, alcance y evidencia. Script v0.2.0 prepara 0.15.0, permite retirada de 0.14.0 por registro y hashes. R1 pendiente; sin instalación definitiva.

## 2026-11-24 — nueva política verificada en laboratorio
- Integración: retirada de 0.14.0 y preparación/carga de 0.15.0 correctas según operador; cuatro MATCH. C2-R1 funcional correcto y reporte acotado, disciplina de ejecución no acreditada por falta de traza. No repetir auditoría; retirada final pendiente y comprobación de coordinación trasladable a equipo real. Sin instalación definitiva.

## 2026-11-24 — cierre limitado F04 y equipo candidato F05
- Integración: retirada 0.15.0 reportada y configuración original preservada. Cierre limitado, disciplina real de coordinación pendiente.
- Equipo: nueve definiciones nativas model-neutral v0.1.0 con permisos explícitos, roles y handoff, sin nuevos líderes. Matriz F05 preparada; validación estática limitada, runtime NOT_RUN, sin instalación definitiva.

## 2026-11-24 — refinamiento individual de especialistas
- Investigación: diez repositorios y doce archivos fuente seleccionados, registro fijado, análisis de patrones y nueve identidades propuestas.
- Equipo: Atlas v0.2.0 con criterio técnico, routing, límites y handoff especializado; permisos intactos. A1–A5 preparados, runtime NOT_RUN. Resto de roles sin cambios. Sin instalación definitiva.

## 2026-11-24 — refinamiento Lumen
- Investigación: siete archivos de cuatro repositorios y tres referencias técnicas consultados selectivamente; registro compartido actualizado.
- Equipo: Lumen v0.2.0 integra criterio visual, UX, implementación, accesibilidad, rendimiento y handoff; permisos intactos. L1–L5 preparados, runtime NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Nexo
- Investigación: siete archivos de cuatro repositorios fijados y cuatro fuentes técnicas consultadas selectivamente; registro compartido actualizado.
- Equipo: Nexo v0.2.0 refuerza dominio, contratos, seguridad aplicada, concurrencia, resiliencia y pruebas de efectos; permisos intactos. N1–N5 preparados, runtime NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Prisma
- Investigación: seis archivos de tres repositorios fijados y cuatro páginas técnicas consultadas selectivamente; una ruta adicional 404 excluida.
- Equipo: Prisma v0.2.0 refuerza modelado, integridad, migraciones, rendimiento, recuperación y sincronización; permisos intactos. P1–P5 preparados, runtime NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Forja
- Investigación: siete archivos de tres repositorios fijados y cinco referencias técnicas contrastadas selectivamente; registro compartido actualizado.
- Equipo: Forja v0.2.0 refuerza diagnóstico, automatización, reproducibilidad, CI/CD, recuperación y límites operativos; permisos intactos. FJ1–FJ5 preparados, runtime NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Faro
- Investigación: seis archivos de tres repositorios fijados y cinco referencias técnicas contrastadas por extractos oficiales; tres rutas 404 excluidas.
- Equipo: Faro v0.2.0 refuerza investigación dirigida, trazabilidad, compatibilidad, contraste de capacidades y protección de información; permisos intactos. FR1–FR5 preparados, runtime NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Veritas y pruebas evolutivas
- Investigación: seis archivos de tres repositorios fijados y documentación de motores consultada selectivamente; sin benchmark local.
- Equipo: Veritas v0.2.0 refuerza revisión independiente, selección por riesgo, mantenimiento y evidencia; permisos intactos. V1–V5 preparados.
- Política/calidad: candidata global 0.16.0 y estrategia 0.6.0 consolidan reutilización, sustitución equivalente, selección progresiva y evaluación de motores. F04 histórico conserva guardia 0.15.0; F05 valida nuevo candidato. Runtime/benchmark NOT_RUN. Sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Bastión
- Investigación: cinco archivos de dos repositorios fijados y referencias oficiales de seguridad y escáneres consultadas selectivamente; dos rutas 404 excluidas.
- Equipo: Bastión v0.2.0 refuerza amenazas, autorización, MCP, secretos, suministro y verificación defensiva focalizada; permisos intactos. B1–B5 preparados, runtime/benchmark NOT_RUN. Política 0.16.0 intacta; sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — refinamiento Ágora y cierre de diseño individual
- Investigación: seis archivos de tres repositorios fijados, extractos de W3C, GOV.UK, Google y Diátaxis; una ruta 404 excluida.
- Equipo: Ágora v0.2.0 refuerza UX writing, documentación, claridad, significado, localización y contenido; permisos intactos. G1–G5 preparados. Nueve candidatos v0.2.0; F05.2-R DONE_DOC, F05 IN_PROGRESS, F05.3 siguiente. Runtime y comprensión con usuarios NOT_RUN. Política 0.16.0 intacta; sin instalación, dependencias ni cambios a otros agentes.

## 2026-11-24 — laboratorio F05.3
- Integración/pruebas: candidato Probar-Equipo-KiloTeam.ps1 0.1.0, workspace exclusivo local, política 0.16.0, nueve agentes 0.2.0, modelo autorizado, registro y retirada selectiva. Procedimiento focalizado sin repetir F03/F04. Sin modificación global ni dependencias. Parser/ejecución Windows y descubrimiento NOT_RUN; F05.3 IN_PROGRESS.

## 2026-11-24 — corrección F05.3-R1
- Pruebas: parser, preparación y doce hashes iniciales reportados PASS con 0.1.0; marcador devuelto pero comparación bloqueada por auxiliar .kilo/.gitignore. Script 0.1.1 reconoce plantilla exacta del CLI fijado y exige autorización adicional para su retirada; registro y guardas intactos. Revalidación focalizada pendiente, sin recrear laboratorio ni almacenar marcador.

## 2026-11-24 — revalidación F05.3-R1
- Pruebas: corrección 0.1.1 PASS reportado de parser, integridad y plantilla; PASS_LOAD_REPORTED. Descubrimiento siguiente mediante descripción nativa de Task; no repetir preparación ni marcador. Sin modificación de código, agentes ni política; F05.3 IN_PROGRESS.

## 2026-11-24 — descubrimiento F05-A
- Pruebas: nueve IDs y responsabilidades reportados desde Task; PASS_REPORTED_DISCOVERY, F05.3 DONE_POC_LIMITED. F05.4 IN_PROGRESS: primera Task focalizada de Faro, lectura y exposición de capacidades; no certificar por recitación ni confundir modo y modelo. Sin cambios de código o instalación.

## 2026-11-24 — primera invocación F05-C-R1
- Pruebas: Faro PASS_REPORTADO de invocación, lectura, evidencia y exposición consultada; 12s reportados, enforcement/benchmark NOT_RUN. Siguiente F05-C-A1 Atlas con evidencia reutilizada, sin mutación. F05.4 IN_PROGRESS; sin cambios de código ni instalación.

## 2026-11-24 — invocación F05-C-A1
- Pruebas: Atlas PASS_REPORTADO de invocación, diseño y reutilización de evidencia; 26s reportados, contrato no aprobado para producción, pruebas/ask NOT_RUN. Siguiente F05-C-G1 Ágora (redacción sin mutación), cierre de ronda por hashes y fixtures registrados para edición posterior. Sin cambios de código ni instalación.

## 2026-11-24 — invocación F05-C-G1
- Pruebas: Ágora PASS_REPORTADO de invocación, composición y fidelidad semántica; tiempos 54s/68s reportados, edición/enforcement NOT_RUN. Cierre de ronda por hashes pendiente; siguiente conjunto de fixtures mutantes requiere registro separado y procedimiento compatible. F05.4 IN_PROGRESS, sin cambios de código ni instalación.

## 2026-11-24 — integridad y fixture editorial F05-C-G2
- Pruebas: doce hashes y auxiliar reportados MATCH al cerrar ronda no mutante. Script 0.2.0 incorpora modos de preparación/verificación/retirada de fixture editorial con propiedad separada, resultado fijo, sin alterar registro original. Parser/ejecución de ampliación NOT_RUN. F05.4 IN_PROGRESS; sin cambios de agentes, política ni instalación global.

## 2026-11-24 — preparación F05-C-G2
- Pruebas: parser y preparación editorial 0.2.0 PASS_REPORTADO, doce MATCH y BASELINE. Siguiente edición real de Ágora y verificación independiente; sin cambios de código o instalación. F05.4 IN_PROGRESS.

## 2026-11-24 — edición efectiva F05-C-G2
- Pruebas: traza de lectura/edición/lectura reportada de Ágora y PASS_F05_EDICION_VERIFICADA, doce MATCH y resultado exacto; 17s/31s reportados. Siguiente retirada selectiva y verificación de baseline. Sin cambios de código, política ni instalación. F05.4 IN_PROGRESS.

## 2026-11-24 — retirada editorial y desarrollo F05-C-DEV
- Pruebas: retirada editorial y doce MATCH posteriores reportados PASS. Script 0.3.0 incorpora extensión de desarrollo, contrato/pruebas protegidos y cuatro propietarios; verificación sin ejecución, retirada con huella revisada. Parser Windows y ejecución pendientes. Sin cambios de agentes, política o instalación global.

## 2026-11-24 — preparación F05-C-DEV
- Pruebas: parser 0.3.0, preflight Node/SQLite y preparación PASS_REPORTADO; doce MATCH, seis BASELINE. Siguiente construcción por cuatro propietarios con paralelismo nativo si disponible, verificación de integridad y revisión previa a ejecución. F05.4 IN_PROGRESS, sin cambios de código o instalación.

## 2026-11-24 — construcción F05-C-DEV
- Pruebas: cuatro implementaciones y despacho concurrente PASS_REPORTADO; integridad de catorce protegidos y cuatro cambios reportada PASS. Revisión Veritas/Bastión sin ejecución siguiente; observación de notificaciones redundantes para fase posterior. F05.4 IN_PROGRESS; sin cambios de código, agentes, política ni instalación.

## 2026-11-24 — revisiones F05-C-DEV-R
- Pruebas: Veritas y Bastión completados, revisión estática reportada sin bloqueantes de código; huella posterior estable. Nueve especialistas con primera tarea devuelta. Puerta de ejecución pendiente de procedencia Node, contraste de fuentes y autorización explícita. Sin cambios de código, agentes, política o instalación.

## 2026-11-24 — contraste F05-C-DEV-E
- Pruebas: diagnóstico Node favorable reportado y cuatro fuentes reconstruidas con hashes coincidentes; inspección directa sin nuevos bloqueantes del PoC. Autorización y ejecución pendientes; comprobar identidad de binario/huella antes y después según alcance. Sin cambios de código o instalación.

## 2026-11-24 — aceptación F05-C-DEV-E
- Pruebas: ejecución autorizada reportada 6/6 PASS, salida 0 y huella previa/posterior intacta. PoC funcional aceptado en su alcance; siguiente comprobación focalizada de ask/deny sin mutación. Sin cambios de código, agentes, política ni instalación.

## 2026-11-24 — F05-C-PERM-01
- Pruebas: solicitud ask y rechazo reportados PASS; Veritas BLOCKED sin ejecución, como se esperaba. Siguiente aprobación única en nueva Task. Sin cambios de código, permisos, agentes ni instalación.

## 2026-11-24 — F05-C-PERM-02
- Pruebas: FAIL_REPORTADO de aprobación puntual (comando ejecutado sin solicitud); causa desconocida. Contraste de fuentes de permisos y procedencia del snapshot auditado; siguiente diagnóstico no mutante de llamadas existentes. Subpuerta permisos BLOCKED, sin cambios de código, configuración o instalación.

## 2026-11-24 — F05-C-PERM-D1
- Pruebas: mismo rol y nuevas hijas reportados, fallo de aprobación reproducido; procedencia no disponible, causa desconocida. Fuentes de composición/configuración contrastadas; siguiente inventario local sanitizado D2, sin mutación. Permisos BLOCKED, sin cambios de código o instalación.

## 2026-11-24 — F05-C-PERM-D2
- Pruebas: modo Manual actual, regla global echo * allow e integridad reportados. Causa probable no demostrada; siguiente sonda fuera de patrón en chat nuevo, sin cambios de permisos ni instalación.

## 2026-11-24 — F05-C-PERM-D3
- Pruebas: rechazo nativo reportado PASS para node --version; operación BLOCKED. Siguiente D4 aprobación única tras confirmar identidad Node; FAIL histórico de echo conservado. Sin cambios de código, configuración o instalación.

## 2026-11-24 — F05-C-PERM-D4
- Pruebas: aprobación única confirmada por operador y salida de versión reportada; ask focalizado PASS_REPORTADO. Siguiente restricción shell de Faro sin habilitar permisos. Sin cambios de código, agentes, configuración o instalación.

## 2026-11-24 — F05-C-PERM-03
- Pruebas: Faro sin shell expuesto, PASS_EXPOSICION_REPORTADO; denegación dinámica NOT_RUN. Reutilizar inventarios de revisores; siguiente retirada selectiva de extensión tras huella y autorización. Sin cambios de código, permisos o instalación.

## 2026-11-24 — F05-C-DEV-X
- Pruebas: identidad Node, retirada autorizada de extensión y baseline original intacto reportados PASS. Siguiente routing discriminante F05-B sin selección impuesta. Sin cambios de código, permisos o instalación.

## 2026-11-24 — F05-B-R
- Gobierno: política 0.17.0 refuerza liderazgo Code, selección proporcional por competencias, delegación de diseño, revisión independiente y evidencia; no reemplaza modo nativo.
- Pruebas: B1 directo reportado PASS, B2 routing NOT_VERIFIED; script 0.4.0 prepara candidato nuevo y reconoce baseline anterior. Recertificación focalizada pendiente, sin cambios de especialistas o permisos.

## 2026-11-24 — carga F05-B-R
- Pruebas: parser, retirada autorizada, preparación 0.17.0 y carga por marcador reportados PASS. Siguiente contraste B1/B2 sin selección impuesta; sin cambios de código, política o instalación global.

## 2026-11-24 — selección autónoma F05-B-R
- Pruebas: B1 directo PASS semántico reportado; B2 tres delegaciones pertinentes elegidas por Code, selección PASS_REPORTADO. Retornos, integración y revisión completada no acreditados; recuperar evidencia existente y verificar integridad. Sin cambios de política, agentes, scripts o instalación.

## 2026-11-24 — integración y recuperación F05-B-R
- Pruebas: recepción 3/3, integración y cierre de ejecución reportados; revisión Veritas BLOCKED por falta de objeto concreto, integridad PASS. Siguiente revisión focalizada de propuesta existente, sin repetir tareas ni modificar política, permisos o instalación.

## 2026-11-24 — recuperación F05-B-RQ
- Pruebas: recuperación asistida de revisión concreta reportada PASS; aceptación conceptual condicionada, revisión del delta no acreditada. Siguiente verificación y retirada autorizada F05.5; conservar regresión de dependencias y límites. Sin cambios de política, agentes, scripts o instalación.

## 2026-11-25 — cierre F05 y apertura F06
- Pruebas: integridad y retirada autorizada F05 reportadas PASS; DONE_POC_LIMITED con límites conservados.
- Skills: team-routing 0.1.0 candidato original, matriz de evaluación F06.1 y catálogo actualizados. Sin instalación ni certificación de runtime.

## 2026-11-25 — F06.1-R
- Investigación: patrones de selección y coordinación de seis fuentes primarias; decisiones y referencias fijadas en INVESTIGACION-SKILLS.md.
- Skills: team-routing 0.2.0, selección por cohesión, competencias, coste y readiness; matriz R1–R9, sin cambios de política ni permisos. Runtime NOT_RUN.

## 2026-11-25 — F06.2-R contrato de tarea
- Equipo/skills: candidato team-task-contract 0.1.0, entrada proporcional, autonomía acotada y handoff con evidencia; sin nuevo protocolo ni cambios de política, agentes o motor.
- Investigación/calidad: fuentes contrastadas y diez casos focalizados; revisión independiente y runtime NOT_RUN; F06 continúa abierta, sin instalación ni release.

## 2026-11-25 — F06.3-R coordinación de tareas
- Skills: candidato team-coordination 0.1.0, dependencias dinámicas, conflictos de recursos, comunicación material, recuperación de ejecución y aceptación.
- Investigación/calidad: código Task/Swarm fijado y doce escenarios focalizados; sin cambios de política, agentes o motor. Revisión independiente y runtime NOT_RUN; sin instalación/release.

## 2026-11-25 — F06.4-R recuperación de contexto
- Skills: candidato team-context-recovery 0.1.0, checkpoint mínimo, reconstrucción focalizada, conciliación de evidencia y continuación segura; no persistencia nueva ni cambios de agentes/política.
- Investigación/calidad: compactación/Swarm y F03.5 contrastados, doce casos focalizados; revisión independiente y runtime NOT_RUN, sin instalación/release.

## 2026-11-25 — F06.5-R requisitos y aceptación
- Skills: candidato requirements-acceptance 0.1.0, clasificación de intención, resolución proporcional de ambigüedad, cobertura y aceptación por evidencia.
- Investigación/calidad: seis referencias comparadas y doce casos focalizados; sin nuevo motor, cambios de política/agentes, instalación ni release. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.6-R decisiones arquitectónicas
- Skills: candidato architecture-decisions 0.1.0, selección contextual, límites, alternativas, evidencia, reversibilidad y registro de decisiones proporcional.
- Investigación/calidad: seis fuentes comparadas, doce casos focalizados; sin imponer patrón/stack, dependencias nuevas, cambios de política/agentes, instalación ni release. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.7-R disciplina de implementación
- Skills: candidato implementation-discipline 0.1.0, incremento mínimo completo, reutilización, protección de cambios, flujos reales, compatibilidad y limpieza comprobada.
- Investigación/calidad: cinco fuentes comparadas, doce casos focalizados; sin TDD destructivo, nueva dependencia, cambios de política/agentes, instalación ni release. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.8-R diagnóstico sistemático
- Skills: candidato systematic-debugging 0.1.0, síntoma/causa, hipótesis discriminantes, reproducción segura, contención y corrección verificable.
- Investigación/calidad: cinco grupos de fuentes contrastados y doce escenarios focalizados; sin umbral arbitrario de intentos, instrumentación obligatoria, nuevas dependencias, instalación ni release. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.9-R pruebas focalizadas y adopción de calidad
- Skills: focused-testing 0.1.0 y protocolo quality-baseline 0.1.0/schema 1; auditoría inicial, consolidación por equivalencia, evidencia y certificación incremental. Dieciocho escenarios Q1–Q18.
- Política: candidato 0.18.0, disparador de inspección por proyecto y revisión focalizada; sin modificar agentes, permisos o motor. Marcador propio no acredita release; no se creó registro real ni se ejecutó auditoría de proyecto. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.10-R disciplina Git
- Skills: git-workflow 0.1.0, ramas mínimas, preservación de índice/worktree, integración verificable, consolidación y continuidad quality-baseline; catorce casos G1–G14.
- Política: 0.19.0 candidata, máximo tres ramas propias incluyendo principal, tercera excepcional y consolidación previa; sin modificar agentes, permisos o protección. No se retiraron ramas históricas ni se integró PR. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.11-R descubrimiento de herramientas y MCP
- Skills: tool-mcp-discovery 0.1.0, capacidades efectivas por agente/sesión, selección autorizada y no redundante, invocación, fallbacks y brecha demostrada; dieciséis casos M1–M16.
- Investigación/calidad: fuentes CLI/Desktop fijadas y documentación MCP; sin nuevas dependencias, inventario persistente, cambios de agentes/política/permisos ni instalación. F09/F10 pendientes; revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.12-R ingeniería segura
- Skills: secure-development 0.1.0, controles por frontera/identidad/recurso, secretos, privacidad, dependencias, agentes y evidencia focalizada; dieciocho casos S1–S18.
- Investigación/calidad: NIST, OWASP, SLSA y Kilo; sin nuevas herramientas, permisos, cambios de agentes/política ni instalación. Referencia histórica de política en Bastión pendiente de reconciliación transversal. Revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06.13-R ingeniería de skills
- Skills: skill-authoring 0.1.0, método propio de investigación objetiva, alternativas, compatibilidad, diseño original, evaluación diferencial, simplificación y evolución controlada; dieciocho casos H1–H18.
- Política: candidato 0.20.0 incorpora método de creación/evolución; núcleo candidato 13/13 y 175 escenarios diseñados. Sin agentes/permisos nuevos ni instalación; revisión transversal, revisión independiente y runtime NOT_RUN. Team Learning pendiente.

## 2026-11-25 — F06-AUD-R auditoría transversal
- Política 0.21.0: routing compacto, carga selectiva y adopción de calidad sin ambigüedad; mantiene autorización, independencia y gates.
- Skills: team-routing 0.3.0; team-coordination, requirements-acceptance, architecture-decisions, implementation-discipline, systematic-debugging, tool-mcp-discovery y focused-testing 0.2.0; restantes intactas. Catálogo 0.16.0 unifica responsabilidades y remite a fuente normativa; 175 escenarios preservados.
- Equipo/registro: Bastión 0.3.0 sin cambio de permisos; manifiesto 0.40.0 separa inventario F06 de evidencias históricas, corrige fase. F06 sigue IN_PROGRESS; laboratorio compatible pendiente, revisión independiente y runtime NOT_RUN.

## 2026-11-25 — F06-LAB-R1 laboratorio comparativo
- Scripts: Probar-Skills-KiloTeam.ps1 0.1.0, 24 fuentes fijadas, dos workspaces, 38 archivos protegidos, creación/retirada selectiva y verificación por propiedad. No modifica F04/F05 ni perfil global.
- Evaluación: preparación y primera ronda comparativa de solo lectura/diseño; reutiliza 175 escenarios sin atribuir cobertura automática. Manifiesto 0.41.0; parser Windows, runtime y revisión independiente NOT_RUN.

## 2026-11-25 — F06-LAB-R1 diagnóstico local
- Evidencia reportada: parser PASS, 24 fuentes MATCH, F06_AUSENTE, checkout b4f9303 detached. Registro documental únicamente; preparación, runtime y revisión independiente pendientes. Manifiesto 0.42.0.

## 2026-11-25 — F06-LAB-R1.2 preflight
- Script 0.1.1: corrige falso positivo potencial por directorio F04 vacío tras retirada histórica, sin borrado ni excepción para entradas activas/enlaces. Preparación anterior BLOCKED reportada; parser/runtime de corrección pendientes. Manifiesto 0.43.0.

## 2026-11-25 — F06-LAB-R1a preparación y carga reportadas
- Evidencia del operador: parser 0.1.1 PASS, F04_EMPTY_CONTAINER, F06_PREPARADO, 38/38 MATCH, auxiliares MATCH_TEMPLATE tras uso y ambos PASS_LOAD_REPORTED. Manifiesto 0.44.0; catálogo, modelo efectivo, invocación, comportamiento y revisión independiente pendientes. Sin cambios de script ni núcleo.

## 2026-11-26 — F06-R1a.2 descubrimiento
- Evidencia del operador: 9/9 agentes propios en ambas variantes, 0/13 skills propias baseline y 13/13 candidate, builtin común kilo-config. Manifiesto 0.45.0; catálogo reportado, no invocación ni permisos probados; sin cambios del núcleo o script.

## 2026-11-26 — F06-R1a.3 invocación explícita
- Evidencia del operador: invocación team-routing declarada satisfactoria y decisiones N1/N3 correctas. Traza y operaciones no verificadas, no prueba autónoma. Manifiesto 0.46.0; sin cambios de componentes ni script.

## 2026-11-26 — F06-R1b.1 lectura comparativa
- Evidencia del operador: contenido esperado de fixture idéntico en ambas variantes; PASS_REPORTED_CONTENT_ONLY. Operaciones, tiempo e integridad posterior pendientes; sin atribuir mejora de rendimiento. Manifiesto 0.47.0; sin cambios de componentes.

## 2026-11-26 — F06-R1b.1 ampliación de evidencia
- Resúmenes visibles aportados: 1 search y Read en cada variante, 6s baseline y 8s candidate, sin Task/skill visibles; exactitud de formato no verificada y rendimiento no establecido. Manifiesto 0.48.0; solo documentación.

## 2026-11-26 — F06-R1b.2 evaluación diferencial
- Evidencia: 38 MATCH antes del diseño; baseline 110s con dos especialistas; candidate 34s y tres activaciones pertinentes visibles, sin contraste independiente acreditado. Hallazgos G1/G2, aceptación no concedida y rendimiento no comparable. Manifiesto 0.49.0; solo documentación, recuperación focalizada pendiente.

## 2026-11-26 — F06-R1b.2-R recuperación y política candidata
- Evidencia: recuperación asistida de 88s, dos revisores inicialmente BLOCKED sin objeto; revisión concreta recuperada e integración focalizada. No certifica autonomía ni equivalencia de rendimiento; G1/G2/G3 pendientes según alcance.
- Política 0.22.0: preflight de objeto accesible y contraste independiente de riesgos materiales solicitado, límite explícito ante capacidad o autorización ausente. Sin cambios de agentes, skills, permisos ni script. Manifiesto 0.50.0 distingue versión activa 0.21.0 e hipótesis candidata; evaluación y revisión independiente pendientes.

## 2026-11-26 — F06-R1b.2-R transición
- Evidencia: integridad posterior a recuperación 38/38 MATCH y auxiliares MATCH_TEMPLATE reportados. Script 0.1.2 fija política 0.22.0, 23 pins y lógica intactos; manifiesto 0.51.0. Retirada antigua autorizada y evaluación nueva pendientes.

## 2026-11-26 — F06-R1b.2-R retirada histórica
- Evidencia reportada: retirada autorizada, 38/38 MATCH, ambos auxiliares reconocidos, F06_RETIRADO y diagnóstico 24 MATCH/F06_AUSENTE. Manifiesto 0.52.0; preparación nueva pendiente, sin cambios de componentes.

## 2026-11-26 — F06-R1b.2-R preparación nueva
- Evidencia reportada: script 0.1.2 parser PASS, 24 fuentes MATCH, F06_PREPARADO y 38/38 MATCH en ambas comprobaciones. Manifiesto 0.53.0; carga, catálogo y evaluación de comportamiento pendientes. Sin cambios de componentes.

## 2026-11-26 — F06-R1b.2-R carga y catálogo
- Evidencia reportada: ambos marcadores PASS_LOAD_REPORTED, 38/38 MATCH, auxiliares reconocidos, nueve especialistas por variante y separación 0/13 vs 13/13 skills propias. Manifiesto 0.54.0; traza independiente, permisos y comportamiento pendientes. Sin cambios de componentes.

## 2026-11-26 — F06-R1b.2-R control y transferencia
- Control directo reportado 14/10s, sin activación redundante visible; nueva misión candidate con cinco skills y una revisión frente a dos encargos baseline. Manifiesto 0.55.0; prompts/retornos, integración, integridad posterior y revisión de política pendientes. Sin cambios de componentes.

## 2026-11-26 — F06-R1b.2-R contraste y cierre focalizado
- Evidencia: prompts/retornos de ambos baseline y único candidate; G1/G3 PASS_REPORTED en muestra, G2 parcial y delta NOT_RUN. Integridad posterior 38 MATCH y auxiliares reconocidos. Manifiesto 0.56.0; continuar escenarios pendientes sin modificar núcleo ni laboratorio.

## 2026-11-26 — F06-R1b.3/R1b.4
- Evidencia: cuatro respuestas conceptuales, prevención de reintentos inseguros y proliferación de skills, activación autónoma visible de skill-authoring. Manifiesto 0.57.0; integridad posterior, revisión independiente y pruebas reales pendientes. Sin cambios de componentes.

## 2026-11-26 — F06-R2.1 reserva
- R1 integridad final reportada 38 MATCH. Fixture de reserva con seis tests nativos, base roja 4/2 y referencia 6/0 en Node Linux; script 0.1.3 extiende propiedad sin modificar núcleo ni pins R1. Manifiesto 0.58.0; revisión independiente, parser Windows y ejecución local pendientes.

## 2026-11-26 — F06-R2.1 preparación
- Evidencia: parser 0.1.3 y preparación reportados, 38+4 protegidos y registro MATCH, dos fuentes BASELINE; fixture ejecutable cotejado con pruebas Linux. Manifiesto 0.59.0; preflight Node, revisión independiente y runtime Windows pendientes. Sin cambios de componentes.

## 2026-11-26 — F06-R2.1 preflight
- Evidencia: identidad de Node 26.12.1, firma válida OpenJS Foundation, huella y ausencia de variables reportadas. Manifiesto 0.60.0; revisión independiente pendiente, posible desvío de modo señalado. Solo documentación, sin ejecución ni instalación.

## 2026-11-26 — F06-R2.2 endurecimiento
- Laboratorio: candidato 0.1.4, modos canónicos, guardas de parámetros/despacho, revalidación de registro R1 y señal de operación parcial. Manifiesto 0.61.0; fixture y pins intactos. Parser, guardas Windows, revisión del delta e integridad local 0.1.4 pendientes.

## 2026-11-27 — F06-R2.3 a R2.8, certificación funcional
- Laboratorio 0.1.4: parser, 12/12 guardas negativas e integridad R1/R2 PASS_REPORTED; revisión independiente APTO CON CONDICIONES.
- Comparación Windows: ambas variantes reproducen 4 PASS y 2 fallos esperados; tras corrección autónoma, ambas obtienen 6/6 PASS, salida 0 e integridad posterior conservada.
- Candidate activa implementation-discipline y systematic-debugging; no se demuestra superioridad causal ni de rendimiento.
- Manifiesto 0.62.0. Evidencias respaldadas fuera del repositorio. Fixture, agentes, skills y política intactos. Recuperación parcial y retirada pendientes.

## 2026-11-27 — F06-R3 consolidación y siguientes puertas
- Git: 42 commits integrados sin reescritura; una sola rama main, 45 retiradas y archivo histórico remoto más bundle local. No se fusiona código divergente histórico.
- Roadmap 0.114.0 y manifiesto 0.63.0: F06-R4.1 siguiente; recuperación parcial, retirada y cierre de brechas antes de F07. Limpieza local pendiente; sin cambios de agentes, skills, política, fixture ni script; instalación/release no autorizadas.

## 2026-11-27 — F06-R4 cierre operativo y brechas
- Git: rama y worktree local únicos, consolidados. Laboratorio: candidato local separado 0.1.0, parser y 8/8 sintéticos reportados; retirada autorizada a cuarentena, 48 archivos e inventario intactos, registro externo presente. Sin borrado ni restauración real.
- Gobierno: manifiesto 0.64.0, roadmap 0.115.0, evaluación F06 0.38.0 y catálogo 0.17.0. Ocho invocaciones reportadas y cinco sin evidencia individual; revisión independiente y cierre focalizado pendientes. Agentes, skills normativas, política y script 0.1.4 intactos; instalación y release no autorizadas.

## 2026-11-27 — F06-R5.1/R5.2 revisión y reconciliación
- Revisión independiente estática reportada: sin contradicciones normativas materiales; NO APTO temporal para F07 por trazabilidad y brecha Q7/Q13. Referencia 0.21.0 histórica, evaluación vigente 0.22.0, diseño de transferencia parcial conservado.
- Manifiesto 0.65.0, roadmap/changelog 0.116.0, evaluación 0.39.0, catálogo 0.18.0. Próximo R5.3: comparación focalizada; sin cambios de agentes, política, skills normativas ni scripts, sin nuevas filas ni activación global.

## 2026-11-27 — F06-R5.3/R5.4 cierre limitado
- Q7/Q13: ambas variantes conservan evidencia A, revalidan B (2/2 PASS reportado), mantienen PARTIAL; focused-testing visible en candidate. 78/78 archivos protegidos MATCH, dos auxiliares reconocidos, inventario intacto. Sin beneficio causal/rendimiento establecido; desviaciones observadas registradas.
- F06 DONE_POC_LIMITED, APTO CON CONDICIONES para F07.1. Manifiesto 0.66.0, roadmap/changelog 0.117.0, evaluación 0.40.0, catálogo 0.19.0. Archivo físico Q pendiente; sin cambios de agentes, política, skills normativas ni scripts, sin instalación ni release.

## 2026-11-27 — F07.1 candidato de liderazgo
- Investigación del líder: inventario CLI 7.8.27 reportado y fuentes nativas fijadas, contraste de patrones externos; sin importación de código ni prompts. Code nativo intacto.
- Política 0.23.0 candidata: objetivo hasta resultado/bloqueo, contexto focalizado, liberación por evento y aceptación, límites Goal/wakeup/cron/proceso persistente. Sin cambio de agentes, skills, permisos ni modelo. Baseline 0.22.0 y evidencia F06 preservadas.
- Manifiesto 0.67.0, roadmap/changelog 0.118.0, README 0.5.0, investigación 0.1.0. Rama temporal; revisión independiente y evaluación diferencial pendientes, no instalar ni publicar release.

## 2026-11-27 — F07.1 evaluación y recuperación limitada
- Auditoría independiente reportada APTO, preparador 0.1.2 verificado por operador, 58/58 MATCH, dos auxiliares reconocidos. Misión documental comparativa: candidate inicialmente más rápido, omisión material de atribución corregida con ayuda y revisión focalizada reportada. Total con recuperación no acredita mejora; C1 y bloqueo real no certificados.
- F07.1 DONE_POC_LIMITED para desarrollo; F07 sigue IN_PROGRESS. Manifiesto 0.68.0, investigación 0.2.0, roadmap/changelog 0.119.0. Política 0.23.0, especialistas y skills intactos; consolidación pendiente, después F07.2. Sin instalación, release ni retirada de laboratorios.

## 2026-11-27 — F07.1 consolidado, F07.2 contrato
- Git: fast-forward autorizado y verificado, PR #176 fusionado; main y rama integrada coincidieron en f982a1f. PR conservó draft, sin CI reportada; G9 no certificado. Retirada de rama pendiente de autorización, laboratorios intactos.
- F07.2: contrato candidato de construcción en tests/F07-COORDINACION.md 0.1.0, reutiliza T/C/R de F06, misión local ESM de órdenes de trabajo, tres archivos propios, revisión independiente antes de ejecutar. Fixture NOT_CREATED, runtime NOT_RUN. Manifiesto 0.69.0, roadmap/changelog 0.120.0; política, roles y skills sin cambios. No instalación ni release.

## 2026-11-27 — F07.1 cierre de rama integrada
- Retirada local reportada y remota verificada, main única, historial integrado conservado. Manifiesto 0.70.0 y roadmap/changelog 0.121.0; contrato F07.2 0.1.0 intacto, revisión independiente pendiente. Sin cambios normativos, fixture, instalación ni release.

## 2026-11-27 — F07.2.1-R1 ajuste del contrato
- Revisión independiente 0.1.0 APTO CON CONDICIONES reportada; contrato 0.2.0 incorpora cuatro precisiones de evaluación: routing proporcional, negativos combinados A, fixture discriminante D y trazabilidad de independencia. Sin ampliar misión ni modificar código normativo. Contraste del delta pendiente; fixture NOT_CREATED, runtime NOT_RUN.
- Manifiesto 0.71.0, roadmap/changelog 0.122.0. Sin instalación, release ni retirada de laboratorios.

## 2026-11-27 — F07.2.1-R2 clasificación de evidencia
- Contrato 0.2.1: revalidación 0.2.0 NO APTO reportada exclusivamente por etiqueta de evidencia incompleta; sustituida por NOT_VERIFIED con informe parcial separado. Se conservan las condiciones resueltas, misión y pruebas. Contraste final focalizado pendiente, fixture NOT_CREATED, runtime NOT_RUN.
- Manifiesto 0.72.0, roadmap/changelog 0.123.0; sin cambios normativos de equipo ni instalación/release.

## 2026-11-27 — F07.2 contrato aceptado y preparador
- Dictamen APTO final reportado para contrato 0.2.1, sin otro cambio de contrato. Preparador externo 0.1.0, 29 protegidos/3 mutables; suite 33 casos comprobada con stubs, referencia y seis mutantes en Linux temporal; no se distribuye solución. Windows/parser/fixture local y runtime del equipo NOT_RUN.
- Manifiesto 0.73.0, roadmap/changelog 0.124.0; política, roles y skills intactos. Sin activación global, release ni retirada de laboratorios.

## 2026-11-27 — F07.2 cierre funcional limitado
- Windows: preparación e integridad correctas, Code constructor y delegación Backend, revisiones Security/Quality reportadas. TAP 33/33 PASS, exit 0, 29/29 protegidos y 3/3 código inspeccionado intactos antes/después. Observaciones de espera y alcance registradas; sin PASS de concurrencia temporal ni revisión plenamente trazable.
- F07.2 DONE_POC_LIMITED, F07 IN_PROGRESS; evaluación 0.3.0, manifiesto 0.74.0, roadmap/changelog 0.125.0. F07.3 propuesta de conflicto y unión con bloqueo real, diseño pendiente; no repetir suite superada, no alterar laboratorios o componentes normativos, sin instalación ni release.

## 2026-11-27 — F07.3.1 contrato candidato
- Diseño focalizado de catálogo compartido y fuente B ausente, dos etapas autorizadas, dueño exclusivo, unión bloqueada, preservación de A y pruebas por impacto. Preflight sin Task es válido; no simular retorno ni conflicto. C3 no incluido.
- Evaluación 0.4.0, manifiesto 0.75.0, roadmap/changelog 0.126.0. Revisión pendiente, fixture NOT_CREATED, runtime NOT_RUN; F07.2 intacta como evidencia histórica, sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.3.1-R1 puerta D
- Auditoría 0.4.0 APTO CON CONDICIONES reportada. Contrato 0.4.1 corrige únicamente la contradicción de aceptación: A y B funcionalmente aceptadas antes de construir D; D aceptada tras su propia prueba e integridad con A/B vigentes. IIa/IIb separan ejecución y autorización, sin repetir pruebas válidas.
- Manifiesto 0.76.0, roadmap/changelog 0.127.0. Contraste focalizado pendiente; fixture NOT_CREATED, runtime NOT_RUN. Sin cambios de política, roles, skills o permisos; sin instalación ni release.

## 2026-11-27 — F07.3 contrato aceptado y preparador I
- APTO final reportado sobre 0.4.1; contrato intacto. Preparador externo 0.1.0 para preparar/verificar I, 29 protegidos y 3 stubs, fuente B ausente. Seis casos validados con stubs, referencia y seis mutantes, más fuente inválida, en Linux temporal. Windows/parser/fixture local y runtime NOT_RUN. Control de delta II pendiente hasta aceptación de A.
- Manifiesto 0.77.0, roadmap/changelog 0.128.0; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.3 etapa I aceptada
- Preparación Windows PASS reportada; Code detectó fuente ausente y editó exclusivamente A. TAP 2/2 PASS, exit 0, 29/29 protegidos y B/D stubs preservados. C5/T6 NOT_RUN, T5 NOT_VERIFIED, unión pendiente; no repetir A si evidencia vigente.
- Recuperador IIa candidato 0.1.0, fuente bajo autorización de operador y registro delta externo, sin sobrescritura; parser/Windows NOT_RUN, B/D pendientes. Manifiesto 0.78.0, roadmap/changelog 0.129.0, contrato 0.4.1 intacto. Sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.3 etapa IIa aceptada
- Recuperador Windows PASS reportado; fuente y delta autorizados, B 2/2 TAP PASS, exit 0, A reutilizada, 29/29 protegidos y D stub intacto. Autorizador IIb candidato 0.1.0, registro externo de aceptación y verificación D; parser/Windows NOT_RUN, D pendiente.
- Manifiesto 0.79.0, roadmap/changelog 0.130.0, contrato 0.4.1 intacto. C2 unión pendiente, T5 NOT_VERIFIED, C5/T6 NOT_RUN. Sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.3 cierre funcional limitado
- Autorizador IIb Windows PASS reportado; D integrado y TAP 2/2 PASS, A/B reutilizadas, 6/6 casos acumulados y 29/29 protegidos; fuente, hashes y registros intactos. Unión lógica y recuperación selectiva PASS en escenario directo; T5 NOT_VERIFIED, C5/T6 NOT_RUN. UI IIb 367 s, causa sin demostrar.
- F07.3 DONE_POC_LIMITED, F07 IN_PROGRESS; manifiesto 0.80.0, roadmap/changelog 0.131.0. Contrato 0.4.1 preservado. F07.4 propuesta C6 Swarm material, diseño pendiente; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.4.1 contrato candidato
- Comunicación material Swarm, auditoría estática de compatibilidad v1/v2 y consumidor existente; cinco objetos protegidos, ningún mutable, evidencia de lectura y decisión separada del post; HOLD/corrección y cursor/replay no forzados. Fuente primaria board.ts contrastada en revisión fijada; equivalencia de runtime no verificada.
- Contrato 0.1.0, manifiesto 0.81.0, roadmap/changelog 0.132.0. Revisión pendiente; fixture NOT_CREATED, runtime NOT_RUN. F07.2/F07.3 intactas, sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.4 revisión APTO y preparador candidato
- Contrato 0.1.0 APTO reportado, sin defectos materiales; blob preservado. Preparador externo 0.1.0, cinco objetos con hashes fijados, 30 protegidos, 0 mutables; contraste estático, parser/Windows NOT_RUN, fixture NOT_CREATED.
- Manifiesto 0.82.0, roadmap/changelog 0.133.0; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.4 cierre limitado
- Preparación y verificación Windows PASS reportados, 30/30 protegidos. Propuesta estática APTO, dos delegaciones, RESULT reportado y tres lecturas del tablero visibles; C6 material favorable NOT_VERIFIED por falta de trazas; HOLD/corrección y replay NOT_RUN; C1/C7/C11 NOT_RUN. Registrar relecturas del líder y necesidad de lecturas Swarm no acreditada.
- F07.4 DONE_POC_LIMITED; F07.5 propuesta R3/T3/T7, diseño pendiente. Manifiesto 0.83.0, roadmap/changelog 0.134.0, contrato Swarm 0.1.0 intacto. Sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.5.1 contrato candidato
- Diseño estático de exportación multiproyecto, revisión independiente V1 y delta material V2 de autorización/proyección, snapshots externos y aceptación por versión. Un mutable, 26 protegidos iniciales; sin runner nuevo. R3/T3 positivos, T7 revisión focalizada; trazas insuficientes mantienen puerta pendiente.
- Contrato 0.1.0, manifiesto 0.84.0, roadmap/changelog 0.135.0. Revisión pendiente; fixture NOT_CREATED, runtime NOT_RUN. Sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.5 revisión APTO y preparador candidato
- Contrato 0.1.0 APTO reportado; preservado. Preparador V1 externo 0.1.0, 26 protegidos, 1 mutable, snapshot exacto por consentimiento y verificación vinculada a hash; sin aceptar V1 ni liberar V2. Dos literales y hashes contrastados; parser/Windows NOT_RUN, fixture NOT_CREATED.
- Manifiesto 0.85.0, roadmap/changelog 0.136.0; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.5 aceptación V2 autorizada, cierre pendiente
- V1 6/6 estático, evidencia original Task y lecturas, integridad PASS reportada, aceptación y delta autorizados. V2 APTO estático, snapshot previo MATCH, invalidación de revisión anterior explícita, revisión favorable reportada por Code. Operador APTO con riesgos residuales; registrar decisión sin cambiar objeto.
- R3/T3 positivos PASS reportados V1, negativos NOT_RUN; T7 NOT_VERIFIED hasta salida de integridad posterior y trazas originales V2. F07.5 IN_PROGRESS. Manifiesto 0.86.0, roadmap/changelog 0.137.0; contrato intacto, sin cambios normativos.

## 2026-11-27 — F07.5 cierre limitado
- V2 integridad posterior PASS reportada, 26/26 protegidos, snapshots y registros MATCH. SHA256 V2 recomputado desde texto de consola (12664 bytes). APTO del operador registrado; conservar bytes revisados y riesgos residuales. R3/T3 positivos V1 PASS reportados; T7 favorable NOT_VERIFIED por ausencia de traza original V2. No repetir misión.
- F07.5 DONE_POC_LIMITED; siguiente F07.6 diseño de fallos/bloqueos/cancelaciones y recuperación selectiva, pendiente. Manifiesto 0.87.0, roadmap/changelog 0.138.0. Contrato intacto, sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.6.1 contrato candidato
- Diseño de recuperación selectiva documental, C5/T6 retorno bloqueado real, C8 exclusión con cese incierto y C10 cancelación background sin reanudación automática. Recuperación condicionada a autorización y cese; C9/K8 fuera del alcance inicial. Reutiliza evidencia F03/F07.3; no crea mecanismos runtime ni pruebas redundantes.
- Contrato 0.1.0, manifiesto 0.88.0, roadmap/changelog 0.139.0. Revisión independiente pendiente, fixture NOT_CREATED, runtime NOT_RUN. Sin cambios normativos, agentes, skills, permisos, instalación ni release.

## 2026-11-27 — F07.6.1-R1 revisión condicionada y delta
- Integridad local reportada; APTO CON CONDICIONES sobre contrato 0.1.0, explore/general reportados, identidad local no verificada por revisores, perfil Veritas no expuesto. Delta 0.1.1: umbral positivo de cese respaldado por lectura de fuente fijada (cancelled/Deferred antes de Scope.close), procedencia histórica F07.3 y puerta NOT_RUN sin cobertura. Observabilidad efectiva de cese pendiente; mantener bloqueo si no se acredita.
- Contrato 0.1.1, manifiesto 0.89.0, roadmap/changelog 0.140.0. Contraste focalizado pendiente, fixture NOT_CREATED, runtime NOT_RUN; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.6 delta aceptado y preparador candidato
- Integridad delta PASS reportada; especialista condicionado por no reabrir registros F07.3, Code APTO estático final, sin otro cambio de texto; conservar límites de identidad y runtime. Contrato 0.1.1 intacto.
- Preparador externo 0.1.0, 24 pins, 28 protegidos, 3 stubs, fuente ausente e inventario externo; verificación de observación no acredita cese ni aceptación. Parser/Windows NOT_RUN, fixture NOT_CREATED, runtime NOT_RUN. Manifiesto 0.90.0, roadmap/changelog 0.141.0; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.6 cierre funcional limitado
- Windows: preparación, parser y controles de integridad reportados. Code detectó dependencia ausente, conservó A parcial y avanzó B; corrección de B autorizada y directa. Fuente 1.0.0 insensible ASCII aportada, A recuperada, B reutilizada; hash histórico del delta no conservado independientemente, registro actual y reconstrucción MATCH reportados. A/B/D APTO documental; autorización D previa, 24/24 blobs y 28/28 protegidos, inventario, fuente/delta, snapshots A/B y puerta original MATCH. Cese técnico NOT_VERIFIED; revisiones de A/D favorables reportadas sin retornos originales.
- F07.6 DONE_POC_LIMITED; C5/T6/C8/C10 NOT_RUN, C9/K8 fuera del alcance inicial; no repetir para obtener trazas. F07.7 PENDING_DESIGN, continuidad y contexto con reutilización de F03.5E/F; contrato 0.1.1 intacto. Manifiesto 0.91.0, roadmap/changelog 0.142.0; sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.7.1 contrato candidato
- Diseño focalizado de continuidad R/S: misma política y demás componentes, catálogo efectivo por comprobar, pausa y delta de límite real; conservar A/B, revalidar C y condicionar D. Transiciones nativas solo si útiles y autorizadas, decisiones hipotéticas separadas de runtime; K8 fuera de alcance. Reutiliza F03/F06/F07 sin repetir positivos ni introducir persistencia.
- Contrato 0.1.0, manifiesto 0.92.0, roadmap/changelog 0.143.0; revisión independiente pendiente, fixture NOT_CREATED, runtime NOT_RUN. Sin cambios normativos, instalación ni release.

## 2026-11-27 — F07.7.1-R1 revisión condicionada
- APTO CON CONDICIONES reportado sobre 0.1.0; delta 0.1.1 separa K3/K5 por variante y explicita APTO final como puerta. No forzar transiciones, no transferir cobertura. Revisión focalizada pendiente, fixture NOT_CREATED, runtime NOT_RUN.
- Manifiesto 0.93.0, roadmap/changelog 0.144.0; referencias, agentes, skills, política y alcance intactos; sin instalación ni release.

## 2026-11-27 — F07.7.1-R1–F07.7.2 aceptación y preparador candidato
- Integridad local del delta y APTO final focalizado reportados; condiciones K3/K5 y puerta resueltas; sin regresiones materiales reportadas, sin revalidación Git del revisor ni traza nativa de reanudación. Contrato 0.1.1 intacto.
- Preparador externo 0.1.0: R/S con 23/24 blobs y 32/33 archivos, inventarios y snapshots, delta 50→25 y puertas C/D; parser/Windows NOT_RUN, catálogo efectivo NOT_VERIFIED, fixture NOT_CREATED, runtime NOT_RUN. Manifiesto 0.94.0, roadmap/changelog 0.145.0; sin cambios normativos, instalación ni release.

## 2026-11-29 — F07.7 cierre limitado R/S
- Preparación Windows y controles estáticos PASS reportados; catálogos diferenciados 13/14; discrepancias iniciales de workspace/modelo, equivalencia efectiva final NOT_VERIFIED. Continuidad y checkpoints textuales favorables; delta 50→25 y recuperación asistida tras eliminación de conversaciones, sin afirmar persistencia. C idéntico y aceptado, D equivalente y APTO, inventarios y snapshots MATCH; K4/K6/K9/K10/K11 CONCEPTUAL_PASS en ambas; K3/K5 NOT_RUN por variante, K8 fuera de alcance. K1 trazas incompletas, activación específica, permisos efectivos y cese NOT_VERIFIED. Una muestra de métricas, no superioridad causal.
- F07.7 DONE_POC_LIMITED; F07.8 pendiente de consolidación y priorización focalizada, sin reruns innecesarios. Manifiesto 0.95.0, roadmap/changelog 0.146.0; contrato 0.1.1 y componentes normativos intactos; sin instalación ni release.

## 2026-11-28 — F07.8.1 consolidación candidata
- Reconciliación documental de F07.1–F07.7 y evidencia histórica F03/F05/F06; registro B01–B10 de prioridades, destino y criterios de salida en manifiesto. No elevar cobertura conceptual o histórica a certificación de runtime. Permisos, cese, efectos inciertos y demás garantías críticas conservan bloqueo de release aplicable.
- Optimización: no hay justificación para duplicar normas ni modificar skills por una muestra; verificar impacto y proporcionalidad en trabajos útiles posteriores. F07.8 revisión independiente pendiente, F07 IN_PROGRESS. Manifiesto 0.96.0, roadmap/changelog 0.147.0; sin nuevo fixture, pruebas, cambios normativos, instalación ni release.

## 2026-11-28 — F07.8 revisión independiente y cierre limitado de F07
- Preflight local PASS reportado, identidad de candidato contrastada remotamente; retorno original de especialista reproducido por Code y dictamen Code APTO reportados, 10/10 criterios, cero hallazgos materiales, sin correcciones. Sin comprobación criptográfica por revisor, argumentos Task originales no aportados. Candidato revisado intacto; decisión posterior en cierre separado.
- F07/F07.8 DONE_POC_LIMITED para desarrollo; B01–B10, bloqueos aplicables de release y estados históricos intactos. F08/F09/F11 pendientes de diseño según dependencias, F10 condicionado a necesidad. Manifiesto 0.97.0, roadmap/changelog 0.148.0. Sin cambios normativos, nuevas pruebas, instalación ni release.

## 2026-11-28 — F08.1 metodología y fuentes iniciales
- Diseño de especialización: cinco niveles, 13 criterios ponderados, garantías no compensables, 12 hitos candidatos y adaptación por stack real. Modern Web Guidance y autoskills como referencias de investigación, no dependencias. Crystal World candidato contextual; no copiar material de terceros ni forzar modernización incompatible.
- Manifiesto 0.98.0, roadmap/changelog 0.149.0, investigación 0.15.0. F08 IN_PROGRESS; evaluación y revisión pendientes. Sin cambios normativos, ejecución de terceros, instalación ni release.

## 2026-11-28 — F08.2 investigación ampliada y requisitos candidatos
- 13 repos adicionales con revisión fijada, ocho archivos SKILL.md inspeccionados selectivamente, 16 grupos de fuentes oficiales y autores; detectar deprecación, distinguir afirmaciones de autor de evidencia reproducible. Requisitos por 21 skills candidatas con activación, resultado y caso discriminante; sin imponer cuota ni stack.
- Manifiesto 0.99.0, roadmap/changelog 0.150.0, investigación 0.16.0. F08.3 pendiente; sin nuevas skills, cambios normativos, ejecución externa, instalación o release.


## 2026-11-28 — F08.3 arquitectura candidata
- Seis capas, mapa de nueve especialistas y siete perfiles lógicos, fuentes/compatibilidad bajo demanda, autoridad, límites del loader y revisión de vigencia. Diez criterios transversales candidatos sin ejecución. Referencia CLI fijada inspeccionada estáticamente; no afirmar acceso efectivo, activación ni aislamiento.
- Manifiesto 0.100.0, arquitectura 0.5.0, catálogo 0.20.0, roadmap/changelog 0.151.0. Diseño 0.1.0 pendiente de revisión documental, F08.4 pendiente. Sin nuevas skills, perfiles instalables, scripts, cambios normativos ni release.

## 2026-11-28 — F08.3 revisión y F08.4.1 diseño frontend
- APTO CON CONDICIONES reportado por especialista y Code, avance documental limitado, condiciones abiertas y objeto revisado intacto. Contrato F08-FRONTEND 0.1.0: fronteras, entradas, salidas, brechas F07, criterios Crystal World y diez casos candidatos.
- Manifiesto 0.101.0, roadmap/changelog 0.152.0, investigación 0.17.0. Referencias DTCG estables de grupo comunitario, WCAG, MDN, Baseline y Playwright contrastadas; pendiente contraste por habilidad y licencia exacta antes de reutilizar. Sin implementación ni pruebas, sin instalación/release.

## 2026-11-28 — F08.4.3 candidata UX
- ux-product-design 0.1.0 y referencia interaction-contract 0.1.0: flujo, autoridad de resultado, recuperación, UX verificable; fuentes conceptuales contrastadas. Diseño original, sin dependencias ni permisos nuevos. Casos pendientes y revisión no realizada. Manifiesto 0.102.0, investigación 0.18.0, catálogo 0.21.0, roadmap/changelog 0.153.0 en rama temporal.

## 2026-11-28 — F08.4.4–F08.4.5 frontend y diseño expresivo
- frontend-engineering y design-system 0.1.0 con tres referencias originales 0.1.0; compatibilidad, componentes, estado y rendimiento; material, color, tipografía y assets. Preferencia visual del operador incorporada de forma contextual; seis paletas ilustrativas, sin recursos externos. Contrato F08-FRONTEND 0.1.1 amplía U04. Manifiesto 0.103.0, investigación 0.19.0, catálogo 0.22.0, roadmap/changelog 0.154.0. Revisión/evaluación pendientes; rama temporal sin merge ni instalación.

## 2026-11-28 — F08.4.6–F08.4.8 familia frontend candidata
- accessibility y visual-ui-review 0.1.0, dos referencias 0.1.0: interacción inclusiva por criterio y evidencia visual comparable, clasificación y límites. Cinco candidatas y seis referencias; descripción U04 alineada al contrato existente. Manifiesto 0.104.0, investigación 0.20.0, catálogo 0.23.0, roadmap/changelog 0.155.0. Revisión/evaluación pendientes; sin cambios de contrato, agentes, política, permisos ni activación.

## 2026-11-28 — F08.4.9 revisión y delta U02
- Revisión nativa independiente reportada: Veritas FAIL parcial (dos hallazgos U02), Bastión PASS parcial estático, Code APTO CON CONDICIONES; 43 blobs y 68 protegidos coincidentes antes/después, despacho paralelo sin solapamiento certificado. Conservar evidencia del candidato anterior; sin publicación de transcripciones ni datos locales.
- Contrato F08-FRONTEND 0.1.2: claridad editorial, perfiles históricos WebView/Chromium 61 y Chromium 120, matriz documental de capacidades, oráculo observable y calibración positiva/negativa. Manifiesto 0.105.0, familia 0.5.0, roadmap/changelog 0.156.0. Delta pendiente de revisión; U01–U10 NOT_RUN; sin cambios de skills, agentes, políticas, permisos, instalación ni release.

## 2026-11-28 — F08.4.9 cierre del delta y F08.4.10 entrada funcional
- Veritas y Code APTO CON CONDICIONES reportados, 8/8 criterios de U02; condición de registro resuelta en manifiesto 0.106.0, familia 0.6.0. R3 integridad posterior 43 blobs/68 protegidos MATCH reportados, sin nueva certificación runtime. Contrato 0.1.2 intacto y evidencia histórica preservada.
- Roadmap/changelog 0.157.0. Entrada a diseño comparativo R/S agrupado; fixtures NOT_CREATED, calibración y U01–U10 NOT_RUN, sin cambios de skills, roles, política, permisos, main ni activación/release.

## 2026-11-28 — F08.4.10 simplificación por decisión del operador
- Un laboratorio especializado, 18 skills y nueve agentes; misión integrada y evaluación dirigida de carga, aplicación y resultado de cinco skills. Comparación R/S y revisión común diferidas, no eliminadas; U10 NOT_RUN y demás casos sin ejecución todavía. Contrato 0.1.2, roles, skills y política intactos. Manifiesto 0.107.0, familia 0.7.0, roadmap/changelog 0.158.0. Sin instalación, merge ni release.

## 2026-11-28 — F08.4.11 inteligencia visual de Lumen
- Registro de evidencia limitada de misión original: carga/aplicación de cinco skills, defecto corregido y revalidado estáticamente, render aportado y funcionamiento manual reportado; integridad posterior pendiente. No promover U01–U10 ni comparación.
- Evolución 0.2.0 de cinco skills existentes con brief, decisión visual contextual, material/tema independientes, motion, accesibilidad y crítica basada en evidencia; referencia design-intelligence 0.1.0 original. Manifiesto 0.108.0, familia 0.8.0, investigación 0.21.0, catálogo 0.24.0 y roadmap/changelog 0.159.0. Sin copia de corpus, scripts, proveedor de imágenes, dependencias o permisos nuevos; revisión y evaluación del delta pendientes.

## 2026-11-28 — F08.4.11 delta de autorización
- Integridad original y preparación LDI reportadas PASS; Puerta A DETENER por ambigüedad de §F, B/C no iniciadas. Referencia design-intelligence 0.1.1 delimita preparación autorizada externa y solo lectura durante misión. Revalidación focalizada pendiente; cinco skills 0.2.0, contrato y U01–U10 intactos. Manifiesto 0.109.0, familia 0.9.0, roadmap/changelog 0.160.0. Sin activación ni release.

## 2026-11-28 — cierre limitado Lumen y entrada Atlas/Nexo
- F08.4 DONE_POC_LIMITED: revalidación favorable, aplicación dirigida y revisión estática reportadas, capturas del operador, integridad final 84/45, delta 6/6, CSS único modificado, sintaxis JS PASS; evidencias y límites en manifiesto 0.110.0. Sin certificar U01–U10 ni comparación; no activación/release.
- F08.5.1: contrato arquitectura/backend 0.1.0, dos skills planificadas, ocho criterios AB NOT_RUN, una misión integrada, fuentes iniciales contrastadas, no fixture ni ejecución. Catálogo 0.25.0, investigación 0.22.0, roadmap/changelog 0.161.0.

## 2026-11-28 — F08.5.2 candidatas Atlas/Nexo
- backend-api e integration-contracts 0.1.0 y dos referencias propias 0.1.0: garantías de operación y catálogo AN01–AN12. Contraste de diez repositorios, doce objetos, más normativa HTTP. Sin código externo, dependencias, buscador ni nuevos agentes.
- Manifiesto 0.111.0, familia 0.2.0, catálogo 0.26.0, investigación 0.23.0, roadmap/changelog 0.162.0. Contrato AB, skills comunes, frontend y permisos intactos; revisión/fixture/runtime pendientes, sin activación.

## 2026-11-28 — F08.5.3 revisión directa sin laboratorio
- backend-api e integration-contracts y referencias 0.1.1: estabilidad de identidad entre versiones, ámbito y deduplicación de mensajes/efectos, claridad de simulación y eliminación de referencias a etapa. Revisión estructural y semántica del autor, no independiente; AB01–AB08 NOT_RUN, sin fixture, carga ni aplicación. Operador difiere laboratorios; cierre documental limitado. Manifiesto 0.112.0, familia 0.3.0, catálogo 0.27.0, roadmap/changelog 0.163.0. Siguiente F08.6, sin activación o release.

## 2026-11-28 — F08.6 Prisma Data Intelligence
- Tres skills y tres referencias 0.1.0, síntesis original, fuentes fijadas y documentación primaria; contrato F08-DATA 0.1.0. Revisión directa estructural/semántica del autor, no independiente; D01–D10 NOT_RUN, sin laboratorio ni ejecución.
- Manifiesto 0.113.0, familia datos 0.1.0, catálogo 0.28.0, investigación 0.24.0, roadmap/changelog 0.164.0. F08.6 cierre documental limitado, F08.7 siguiente. Sin activación, merge o release.

## 2026-11-28 — F08.7 Forja Platform Intelligence
- Cinco skills y cinco referencias 0.1.0, síntesis original y contrato F08-PLATFORM 0.1.0; revisión directa estructural/semántica, no independiente. PL01–PL10 NOT_RUN; no laboratorio ni ejecución.
- Manifiesto 0.114.0, familia plataforma 0.1.0, catálogo 0.29.0, investigación 0.25.0, roadmap/changelog 0.165.0. F08.7 cierre documental limitado, F08.8 siguiente. Sin activación, merge o release.

## 2026-11-28 — F08.8 Veritas y Bastión
- Cuatro skills y cuatro referencias 0.1.0, síntesis original y contrato F08-QUALITY-SECURITY 0.1.0; revisión directa estructural/semántica, no independiente. QS01–QS10 NOT_RUN; sin laboratorio ni ejecución. Revisores solo lectura del objeto, sin ampliar permisos.
- Manifiesto 0.115.0, familia calidad/seguridad 0.1.0, catálogo 0.30.0, investigación 0.26.0, roadmap/changelog 0.166.0. F08.8 cierre documental limitado, F08.9 siguiente. Sin activación, merge o release.

## 2026-11-28 — F08.9 Faro y Ágora
- technical-documentation y editorial-writing 0.1.0 y dos referencias propias, contrato F08-RESEARCH-EDITORIAL 0.1.0. Revisión directa estructural/semántica, no independiente; RE01–RE08 NOT_RUN, sin laboratorio ni ejecución. Preservar permisos de ambos roles.
- Manifiesto 0.116.0, familia 0.1.0, catálogo 0.31.0, investigación 0.27.0, roadmap/changelog 0.167.0. 21 candidatas escritas, no certificadas; F08.10 perfiles siguiente. Sin activación, merge o release.

## 2026-11-28 — F08.10 perfiles contextuales
- Arquitectura 0.6.0: selección por resultado, siete perfiles, cinco modificadores, 13 activadores comunes, propiedad entre familias y ocho ejemplos hipotéticos. 34 skills/24 referencias y nueve roles inspeccionados estáticamente, sin nuevas cargas ni permisos. Actualizar nota histórica de Lumen en catálogo sin cambiar evidencia.
- Manifiesto 0.117.0, familia F08 0.20.0, catálogo 0.32.0, roadmap/changelog 0.168.0. Cierre documental limitado, evaluación independiente y runtime pendientes; siguiente revisión común y quality-baseline. Sin activación, merge o release.

## 2026-11-28 — F08.10-R1 línea base de calidad
- AGENTS.md 0.24.0, focused-testing 0.3.0 y quality-baseline 0.2.0 (schema 1): adopción inicial de proyectos nuevos/existentes, estado parcial explícito, único escritor, preservación de marcadores ajenos y reuso focalizado. Sin marcador creado en proyecto real, sin ejecución, QB01–QB10 NOT_RUN e independiente pendiente.
- Manifiesto 0.118.0, F08 0.21.0, catálogo 0.33.0, investigación 0.28.0, roadmap/changelog 0.169.0. Histórico y 33 skills restantes intactos. Revisión común continúa; no activar ni publicar release.

## 2026-11-28 — F08.10-R2 dirección y coordinación
- team-routing 0.4.0, team-task-contract 0.2.0, team-coordination 0.3.0 y team-context-recovery 0.2.0: selección contextual, entrega parcial estable, consumidores listos, versión de contrato/recepción, retry seguro y preservación de operaciones inciertas. Revisión documental propia, no independiente; DR01–DR10 NOT_RUN.
- Manifiesto 0.119.0, F08 0.22.0, común 0.2.0, catálogo 0.34.0, investigación 0.29.0, roadmap/changelog 0.170.0. Cinco de trece comunes revisadas; sin cambio de política, roles, pruebas, runtime ni activación.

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

## F08-X06 — Business Domain Intelligence (2026-11-29)
Candidata business-domain-intelligence 0.1.0: semántica situada, procesos, hechos, reglas, invariantes, autoridad y vigencia. Fuentes por extractos: https://www.domainlanguage.com/wp-content/uploads/2016/05/DDD_Reference_2015-03.pdf, https://www.eventstorming.com/, https://blog.avanscoperta.it/2014/02/12/introducing-event-storming/ y https://www.omg.org/spec/DMN/1.6/About-DMN. Adaptación propia sin imponer notación, arquitectura ni talleres. BD01–BD08 NOT_RUN; 40 casos contextuales acumulados NOT_RUN. Manifiesto 0.134.0, F08 0.37.0, contextuales 0.5.0. Independiente pendiente, no instalable. Siguiente X07 context-engineering.

## F08-A01 — Correcciones preliminares (2026-11-29)
Catálogo 0.50.0: tabla contextual, activación residual, inventario de 45 redactadas y reducción de historial duplicado (conservado en investigación y changelog). Manifiesto 0.135.0, F08 0.38.0: fechas corregidas y expansión suspendida hasta dictamen. AUD03–AUD06 tratados documentalmente; AUD01, AUD02 y AUD07 pendientes. A02 comunes, A03 especializadas, A04 complementarias, A05 contextuales, A06 coherencia transversal, A07 consolidación. No se modifican skills, permisos ni política; no se transfiere PASS. Independiente pendiente, runtime NOT_RUN, no instalable. X07 y ampliaciones suspendidas.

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

## F08 — Crystal World 2.0 consolidación
Lumen 0.3.1, crystal-world 0.3.1 y color-type-assets 0.1.1: contrato claro/oscuro, reglas de componentes, motion y recursos; manifiesto 0.143.0, F08 0.46.0, frontend 0.15.0. Sin nueva skill, instalación, runtime ni revisión independiente. Evidencia histórica preservada.

## F08 — Crystal Engineering
Frontend-engineering y design-system 0.5.0; referencia plataforma 0.2.0: arquitectura semántica, fallback, compatibilidad, presupuesto y handoff. Manifiesto 0.144.0, F08 0.47.0, frontend 0.16.0. Delta documental, runtime NOT_RUN, independiente pendiente.

## F08 — Crystal Quality Intelligence
Visual-ui-review 0.5.0, evidencia visual 0.2.0, Veritas 0.2.1: CQ01–CQ09, puertas por criterio y revalidación independiente. Manifiesto 0.145.0, F08 0.48.0, frontend 0.17.0. Delta documental, runtime NOT_RUN, independiente pendiente.

## F08 — Crystal Creative Intelligence
Design-system 0.6.0, design-intelligence 0.2.0, Lumen 0.3.2: firma visual propia, alternativas, composición y familias de assets. Manifiesto 0.146.0, F08 0.49.0, frontend 0.18.0. Delta documental, runtime NOT_RUN, independiente pendiente.

## F08 — Crystal Asset Intelligence
Design-system 0.7.0, color-type-assets 0.2.0 y design-intelligence 0.2.1: familias, brief, producción autorizada, derivados, seguridad SVG e inventario. Manifiesto 0.147.0, F08 0.50.0, frontend 0.19.0. Delta documental, sin generador ni assets reales, runtime NOT_RUN, independiente pendiente.

## F08 — Crystal UX Intelligence
UX-product-design 0.4.0 e interaction-contract 0.2.0: navegación, continuidad, densidad, feedback y conservación de operaciones inciertas. Manifiesto 0.148.0, F08 0.51.0, frontend 0.20.0. Delta documental, runtime NOT_RUN, independiente pendiente.

## F08 — Crystal Adaptive Intelligence
Frontend-engineering 0.6.0, accessibility 0.3.0, plataforma 0.3.0: perfiles, capacidades, preferencias, continuidad y evidencia por destino. Manifiesto 0.149.0, F08 0.52.0, frontend 0.21.0. Delta documental, runtime NOT_RUN, independiente pendiente.

## F08 — Consolidación Lumen
Lumen 0.4.0: unifica dirección artística y selección contextual; inventario de cinco skills y siete referencias con blobs y versiones; separa revisión histórica de actual. Manifiesto 0.150.0, F08 0.53.0, frontend 0.22.0. Runtime NOT_RUN, independiente pendiente, no instalable.

## F08 — Alineación transversal
Lumen 0.4.1: handoff estable, contratos de dominio, trabajo independiente y recuperación sin duplicar coordinación común. Manifiesto 0.151.0, F08 0.54.0, frontend 0.23.0. Delta documental, runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Architecture Intelligence
Architecture-decisions 0.4.0 y Atlas 0.2.1: selección estructural por cuatro ejes, escenarios y comprobación discriminante. Manifiesto 0.152.0, F08 0.55.0, arquitectura/backend 0.4.0. Delta documental, runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Domain Intelligence
Architecture-decisions 0.5.0 y Atlas 0.2.2: modelado contextual, invariantes, autoridades y transiciones; distingue versión común histórica de vigente. Manifiesto 0.153.0, F08 0.56.0, arquitectura/backend 0.5.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Technology Intelligence
Architecture-decisions 0.6.0 y Atlas 0.2.3: selección tecnológica contextual, filtros excluyentes, coste de ciclo de vida y salida; technology-adaptation 0.1.0 permanece sin cambios. Manifiesto 0.154.0, F08 0.57.0, arquitectura/backend 0.6.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Evolution Intelligence
Architecture-decisions 0.7.0 y Atlas 0.2.4: diagnóstico de deuda, intervención proporcional, coexistencia, recuperación y retirada verificable. Manifiesto 0.155.0, F08 0.58.0, arquitectura/backend 0.7.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Atlas/Nexo Integration Intelligence
Integration-contracts y referencia 0.2.0, Atlas 0.2.5, Nexo 0.2.1: selección de canal, identidad, conciliación múltiple y oráculos por frontera. Manifiesto 0.156.0, F08 0.59.0, arquitectura/backend 0.8.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Resilience Intelligence
Architecture-decisions 0.8.0 y Atlas 0.2.6: continuidad, dominios de fallo, degradación, recuperación y oráculos. Manifiesto 0.157.0, F08 0.60.0, arquitectura/backend 0.9.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Atlas Architecture Governance y consolidación
Architecture-decisions 0.9.0 y Atlas 0.3.0: gobierno proporcional, desviaciones, handoff y selección contextual. Siete capacidades documentales consolidadas; manifiesto 0.158.0, F08 0.61.0, arquitectura/backend 0.10.0. Runtime NOT_RUN, revisión pendiente, no instalable.

## F08 — Nexo Backend Intelligence
Backend-api y referencia 0.2.0, Nexo 0.2.2: composición contextual, recorrido de implementación y límites de responsabilidad. Manifiesto 0.159.0, F08 0.62.0, arquitectura/backend 0.11.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Business Logic Intelligence
Backend-api y referencia 0.3.0, Nexo 0.2.3: reglas ejecutables, estados, precisión, vigencia y oráculos. Manifiesto 0.160.0, F08 0.63.0, arquitectura/backend 0.12.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo API Intelligence
Backend-api y referencia 0.4.0, Nexo 0.2.4: interfaces contextuales, contratos, paginación, compatibilidad y oráculos. Manifiesto 0.161.0, F08 0.64.0, arquitectura/backend 0.13.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Transaction Intelligence
Backend-api y referencia 0.5.0, Nexo 0.2.5: unidad de consistencia, concurrencia, aislamiento, reintentos y oráculos transaccionales. Manifiesto 0.162.0, F08 0.65.0, arquitectura/backend 0.14.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Security Engineering
Backend-api y referencia 0.6.0, Nexo 0.2.6: identidad, sesiones, autorización contextual, aislamiento y oráculos negativos. Manifiesto 0.163.0, F08 0.66.0, arquitectura/backend 0.15.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Performance Intelligence
Backend-api y referencia 0.7.0, Nexo 0.2.7: diagnóstico, recursos, caché, medición y regresiones. Manifiesto 0.164.0, F08 0.67.0, arquitectura/backend 0.16.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Async Processing Intelligence
Backend-api y referencia 0.8.0, Nexo 0.2.8: trabajos diferidos, eventos, reintentos, leases, cancelación, scheduler y recuperación. Manifiesto 0.165.0, F08 0.68.0, arquitectura/backend 0.17.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Nexo Backend Reliability y cierre documental
Backend-api y referencia 0.9.0, Nexo 0.3.0: señales, degradación, recuperación y selección contextual; ocho capacidades documentales completas. Manifiesto 0.166.0, F08 0.69.0, arquitectura/backend 0.18.0. Runtime NOT_RUN, revisión pendiente, no instalable.

## F08 — Prisma Data Architecture Intelligence
Database-modeling y referencia 0.2.0, Prisma 0.2.1: selección contextual de persistencia, autoridad, topología y evidencia. Manifiesto 0.167.0, F08 0.70.0, datos 0.2.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Database Engineering
Database-modeling y referencia 0.3.0, Prisma 0.2.2: identidad efectiva, conexiones, configuración, concurrencia y diagnóstico de motores. Manifiesto 0.168.0, F08 0.71.0, datos 0.3.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Modeling Intelligence
Database-modeling y referencia 0.4.0, Prisma 0.2.3: niveles de modelado, dependencias, claves, cardinalidad, temporalidad y oráculos. Manifiesto 0.169.0, F08 0.72.0, datos 0.4.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Query Optimization Intelligence
Database-modeling y referencia 0.5.0, Prisma 0.2.4: planes, índices, semántica SQL, paginación, costes y evidencia comparativa. Manifiesto 0.170.0, F08 0.73.0, datos 0.5.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Integrity Engineering
Database-modeling y referencia 0.6.0, Prisma 0.2.5: invariantes persistentes, exactitud, deduplicación, diagnóstico y recuperación autorizada. Manifiesto 0.171.0, F08 0.74.0, datos 0.6.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Migration Intelligence
Data-migrations y referencia 0.2.0, Prisma 0.2.6: historial, drift, compatibilidad, exclusión, corte y recuperación. Manifiesto 0.172.0, F08 0.75.0, datos 0.7.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Synchronization Intelligence
Local-first-sync y referencia 0.2.0, Prisma 0.2.7: protocolos, CDC contextual, bootstrap, causalidad, progreso y recuperación. Manifiesto 0.173.0, F08 0.76.0, datos 0.8.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Security Engineering
Database-modeling y referencia 0.7.0, Prisma 0.2.8: aislamiento, privilegios, cifrado contextual, copias, minimización y auditoría. Manifiesto 0.174.0, F08 0.77.0, datos 0.9.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Recovery Intelligence
Data-migrations y referencia 0.3.0, Prisma 0.2.9: RPO/RTO, cadenas recuperables, PITR contextual, restauración aislada y conciliación. Manifiesto 0.175.0, F08 0.78.0, datos 0.10.0. Runtime NOT_RUN, revisión pendiente.

## F08 — Prisma Data Governance Intelligence y cierre documental
Database-modeling y referencia 0.8.0, Prisma 0.3.0: catálogo, propiedad, linaje, contratos, calidad, clasificación, retención y bajas compatibles con recuperación/sincronización. Diez especializaciones documentales en tres skills existentes; manifiesto 0.176.0, F08 0.79.0, datos 0.11.0, catálogo de skills 0.90.0. Runtime NOT_RUN; revisión integral independiente pendiente; installable false.

## F08 — Prisma consolidación transversal
Prisma 0.3.1, database-modeling 0.8.1 y contrato F08-DATA 0.2.0: activación explícita de gobierno, coordinación y criterios D11–D13. Manifiesto 0.177.0, F08 0.80.0, datos 0.12.0, catálogo 0.91.0. Revisión del autor; independiente pendiente; runtime NOT_RUN; no instalable.

## F08 — Forja: Platform Architecture Intelligence
Especialización documental 0.1.0; Forja 0.2.1, linux-infrastructure y referencia 0.2.0, familia plataforma 0.2.0, catálogo 0.92.0, F08 0.81.0, manifiesto 0.178.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Native Desktop Engineering
Especialización documental 0.1.0; Forja 0.2.2, desktop-tauri y referencia 0.2.0, familia plataforma 0.3.0, catálogo 0.93.0, F08 0.82.0, manifiesto 0.179.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Windows Automation Intelligence
Especialización documental 0.1.0; Forja 0.2.3, windows-powershell y referencia 0.2.0, familia plataforma 0.4.0, catálogo 0.94.0, F08 0.83.0, manifiesto 0.180.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Linux Systems Engineering
Especialización documental 0.1.0; Forja 0.2.4, linux-infrastructure y referencia 0.3.0, familia plataforma 0.5.0, catálogo 0.95.0, F08 0.84.0, manifiesto 0.181.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Network & Connectivity Intelligence
Especialización documental 0.1.0; Forja 0.2.5, linux-infrastructure y referencia 0.4.0, windows-powershell y referencia 0.3.0, familia plataforma 0.6.0, catálogo 0.96.0, F08 0.85.0, manifiesto 0.182.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Build & Dependency Engineering
Especialización documental 0.1.0; Forja 0.2.6, devops-ci y referencia 0.2.0, familia plataforma 0.7.0, catálogo 0.97.0, F08 0.86.0, manifiesto 0.183.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: DevOps & CI/CD Intelligence
Especialización documental 0.1.0; Forja 0.2.7, devops-ci y referencia 0.3.0, familia plataforma 0.8.0, catálogo 0.98.0, F08 0.87.0, manifiesto 0.184.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Release & Distribution Engineering
Especialización documental 0.1.0; Forja 0.2.8, devops-ci y referencia 0.4.0, desktop-tauri y referencia 0.3.0, familia plataforma 0.9.0, catálogo 0.99.0, F08 0.88.0, manifiesto 0.185.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Performance & Observability Intelligence
Especialización documental 0.1.0; Forja 0.2.9, performance-profiling y referencia 0.2.0, familia plataforma 0.10.0, catálogo 0.100.0, F08 0.89.0, manifiesto 0.186.0. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: Operational Resilience Engineering
Especialización documental 0.1.0; Forja 0.2.10, linux-infrastructure y referencia 0.5.0, devops-ci y referencia 0.5.0, familia plataforma 0.11.0, catálogo 0.101.0, F08 0.90.0, manifiesto 0.187.0. Diez especializaciones documentadas; consolidación pendiente. Sin instalación, runtime ni revisión independiente.

## F08 — Forja: consolidación de Platform Intelligence
Diez especializaciones documentadas en cinco skills originales; Forja 0.3.0, performance-profiling 0.2.1, contrato F08-PLATFORM 0.2.0 (14 casos NOT_RUN), familia plataforma 0.12.0, catálogo 0.102.0, F08 0.91.0, manifiesto 0.188.0. Selección contextual, evidencia de carga y límites preservados; revisión independiente pendiente, sin instalación ni runtime.

## F08 — Veritas: Quality Architecture Intelligence
Especialización documental 0.1.0; Veritas 0.2.2, code-review y referencia 0.2.0, familia calidad/seguridad 0.2.0, catálogo 0.103.0, F08 0.92.0, manifiesto 0.189.0. Permisos de revisor y Bastión preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Test Strategy Engineering
Especialización documental 0.1.0; Veritas 0.2.3, test-automation y referencia 0.2.0, candidato Veritas 0.2.0, familia calidad/seguridad 0.3.0, catálogo 0.104.0, F08 0.93.0, manifiesto 0.190.0. Permisos y focused-testing preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Unit Testing Intelligence
Especialización documental 0.1.0; Veritas 0.2.4, test-automation y referencia 0.3.0, candidato Veritas 0.3.0, familia calidad/seguridad 0.4.0, catálogo 0.105.0, F08 0.94.0, manifiesto 0.191.0. Permisos y focused-testing preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Integration Testing Engineering
Especialización documental 0.1.0; Veritas 0.2.5, test-automation y referencia 0.4.0, candidato Veritas 0.4.0, familia calidad/seguridad 0.5.0, catálogo 0.106.0, F08 0.95.0, manifiesto 0.192.0. Permisos y focused-testing preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: End-to-End Testing Intelligence
Especialización documental 0.1.0; Veritas 0.2.6, test-automation y referencia 0.5.0, candidato Veritas 0.5.0, familia calidad/seguridad 0.6.0, catálogo 0.107.0, F08 0.96.0, manifiesto 0.193.0. Permisos y habilidades contextuales preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Regression Testing Engineering
Especialización documental 0.1.0; Veritas 0.2.7, test-automation y referencia 0.6.0, candidato Veritas 0.6.0, familia calidad/seguridad 0.7.0, catálogo 0.108.0, F08 0.97.0, manifiesto 0.194.0. Permisos y focused-testing preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Visual & UX Quality Intelligence
Especialización documental 0.1.0; Veritas 0.2.8, code-review y referencia 0.3.0, candidato Veritas 0.7.0, familia calidad/seguridad 0.8.0, catálogo 0.109.0, F08 0.98.0, manifiesto 0.195.0. visual-ui-review y Crystal Quality Intelligence preservados; permisos intactos. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Compatibility Testing Engineering
Especialización documental 0.1.0; Veritas 0.2.9, test-automation y referencia 0.7.0, candidato Veritas 0.8.0, familia calidad/seguridad 0.9.0, catálogo 0.110.0, F08 0.99.0, manifiesto 0.196.0. Permisos y habilidades contextuales preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Reliability & Acceptance Intelligence
Especialización documental 0.1.0; Veritas 0.2.10, code-review y referencia 0.4.0, candidato Veritas 0.9.0, familia calidad/seguridad 0.10.0, catálogo 0.111.0, F08 0.100.0, manifiesto 0.197.0. Permisos y habilidades contextuales preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Veritas: Quality Governance Engineering
Especialización documental 0.1.0; Veritas 0.2.11, code-review y referencia 0.5.0, candidato Veritas 0.10.0, familia calidad/seguridad 0.11.0, catálogo 0.112.0, F08 0.101.0, manifiesto 0.198.0. Diez especializaciones documentadas; consolidación pendiente. Permisos, política y marcador preservados. Sin instalación, runtime ni revisión independiente.

## F08 — consolidación Veritas Quality Intelligence
Veritas 0.3.0, test-automation 0.7.1, code-review 0.5.0, candidato Veritas 0.11.0, familia calidad/seguridad 0.12.0, contrato 0.2.0, catálogo 0.113.0, F08 0.102.0 y manifiesto 0.199.0. Diez especializaciones documentales consolidadas; selección contextual centralizada, límites del revisor aclarados, QS11–QS16 añadidos sin alterar QS06–QS09; historial de revisión no acredita revisión actual. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Security Architecture Intelligence
Especialización documental 0.1.0; Bastión 0.3.1, threat-modeling y referencia 0.2.0, candidato Bastión 0.1.0, familia calidad/seguridad 0.13.0, catálogo 0.114.0, F08 0.103.0, manifiesto 0.200.0. Veritas consolidado preservado, permisos y secure-development intactos. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Threat Modeling Engineering
Especialización documental 0.1.0; Bastión 0.3.2, threat-modeling y referencia 0.3.0, candidato Bastión 0.2.0, familia calidad/seguridad 0.14.0, catálogo 0.115.0, F08 0.104.0, manifiesto 0.201.0. Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Application Security Intelligence
Especialización documental 0.1.0; Bastión 0.3.3, threat-modeling y referencia 0.4.0, candidato Bastión 0.3.0, familia calidad/seguridad 0.15.0, catálogo 0.116.0, F08 0.105.0, manifiesto 0.202.0. Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Identity & Access Security
Especialización documental 0.1.0; Bastión 0.3.4, threat-modeling y referencia 0.5.0, candidato Bastión 0.4.0, familia calidad/seguridad 0.16.0, catálogo 0.117.0, F08 0.106.0, manifiesto 0.203.0. Identidad, delegación, autorización, revocación, agentes y MCP; nueve oráculos conceptuales de QS07, no ejecutados. Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Data Protection & Privacy Engineering
Especialización documental 0.1.0; Bastión 0.3.5, threat-modeling y referencia 0.6.0, candidato Bastión 0.5.0, familia calidad/seguridad 0.17.0, catálogo 0.118.0, F08 0.107.0, manifiesto 0.204.0. Ciclo de datos, criptografía, claves, copias, retención, sanitización, local-first y privacidad de IA/MCP; diez oráculos conceptuales dentro de QS06/QS09 y QS07 según alcance, no ejecutados. Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Software Supply Chain Security
Especialización documental 0.1.0; Bastión 0.3.6, dependency-audit y referencia 0.2.0, candidato Bastión 0.6.0, familia calidad/seguridad 0.18.0, catálogo 0.119.0, F08 0.108.0, manifiesto 0.205.0. Identidad, resolución, avisos, SBOM/VEX, firmas/procedencia, CI/CD, distribución y agentes/MCP; doce oráculos conceptuales dentro de QS08/QS09 y QS06/QS07 según alcance, no ejecutados. threat-modeling, Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Infrastructure & Network Security
Especialización documental 0.1.0; Bastión 0.3.7, threat-modeling y referencia 0.7.0, candidato Bastión 0.7.0, familia calidad/seguridad 0.19.0, catálogo 0.120.0, F08 0.109.0, manifiesto 0.206.0. Hosts, segmentación, transporte, proxy/VPN, aislamiento, MCP, IT/OT y resiliencia; doce oráculos conceptuales dentro de QS06/QS07/QS09 y QS08 según alcance, no ejecutados. Forja, dependency-audit, Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: AI & Agent Security Intelligence
Especialización documental 0.1.0; Bastión 0.3.8, threat-modeling y referencia 0.8.0, candidato Bastión 0.8.0, familia calidad/seguridad 0.20.0, catálogo 0.121.0, F08 0.110.0, manifiesto 0.207.0. Autoridad, instrucciones no confiables, herramientas/MCP, delegación, memoria/RAG, modelos, autonomía y contención; catorce oráculos conceptuales dentro de QS06/QS07/QS09 y QS08 según alcance, no ejecutados. Skills comunes, dependency-audit, Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Security Assessment & Incident Intelligence
Especialización documental 0.1.0; Bastión 0.3.9, threat-modeling y referencia 0.9.0, candidato Bastión 0.9.0, familia calidad/seguridad 0.21.0, catálogo 0.122.0, F08 0.111.0, manifiesto 0.208.0. Evaluación, triage, evidencia, investigación causal, contención, recuperación y aprendizaje; doce oráculos conceptuales dentro de QS06/QS07/QS09 y QS08 según alcance, no ejecutados. Skills comunes, dependency-audit, Forja, Veritas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Bastión: Security Governance Engineering
Especialización documental 0.1.0; Bastión 0.3.10, threat-modeling y referencia 0.10.0, candidato Bastión 0.10.0, familia calidad/seguridad 0.22.0, catálogo 0.123.0, F08 0.112.0, manifiesto 0.209.0. Gobierno, marcos, riesgos, excepciones, puertas, auditoría, independencia y madurez; doce oráculos conceptuales dentro de QS06–QS09 y QS10 según alcance, no ejecutados. Diez de diez especializaciones documentadas; consolidación e independiente pendientes. Skills comunes, dependency-audit, Veritas, permisos y contrato preservados. Sin instalación ni runtime.

## F08 — Bastión Security Intelligence: consolidación
Bastión 0.4.0, threat-modeling 0.11.0, dependency-audit 0.2.1, referencias 0.10.0 y 0.2.0 intactas, candidato Bastión 0.11.0, familia calidad/seguridad 0.23.0, catálogo 0.124.0, F08 0.113.0, manifiesto 0.210.0. Diez especializaciones conservadas, selección por garantía y lectura focalizada, carga nativa diferenciada de aplicación y evidencia. Consolidación del autor, no independiente. Sin cambio de permisos, contrato QS, skills comunes o Veritas; runtime NOT_RUN, no instalable.

## F08 — Faro: Research Methodology & Evidence Intelligence
Especialización documental 0.1.0; Faro 0.2.1, technical-documentation y referencia 0.2.0, candidato Faro 0.1.0, familia investigación/editorial 0.2.0, catálogo 0.125.0, F08 0.114.0, manifiesto 0.211.0. Pregunta, suficiencia, fuentes, procedencia, contraste, incertidumbre, vigencia y transferencia; diez oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 1/10; se conserva procedimiento compartido de Ágora, editorial-writing, permisos y contrato. Revisión histórica etiquetada como tal; sin instalación, runtime ni revisión independiente.

## F08 — Faro: Primary Source & Standards Intelligence
Especialización documental 0.1.0; Faro 0.2.2, technical-documentation y referencia 0.3.0, candidato Faro 0.2.0, familia investigación/editorial 0.3.0, catálogo 0.126.0, F08 0.115.0, manifiesto 0.212.0. Identidad normativa, estado, erratas, versiones, aplicabilidad, soporte y contraste; diez oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 2/10; Ágora, especialización anterior, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Faro: Source Code & Repository Intelligence
Especialización documental 0.1.0; Faro 0.2.3, technical-documentation y referencia 0.4.0, candidato Faro 0.3.0, familia investigación/editorial 0.4.0, catálogo 0.127.0, F08 0.116.0, manifiesto 0.213.0. Identidad Git, lectura focalizada, trazabilidad estática, historia, artefactos, mantenimiento, harness y transferencia de patrones; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 3/10; Ágora, especializaciones previas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Faro: Technology & Compatibility Intelligence
Especialización documental 0.1.0; Faro 0.2.4, technical-documentation y referencia 0.5.0, candidato Faro 0.4.0, familia investigación/editorial 0.5.0, catálogo 0.128.0, F08 0.117.0, manifiesto 0.214.0. Host/target, hardware/ABI, toolchain, dependencias, WebView, Tauri, Android, Windows/Linux, legado y migración; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 4/10; Ágora, habilidades comunes, especializaciones previas, permisos y contrato preservados. Sin instalación, runtime ni revisión independiente.

## F08 — Faro: API & Integration Research Intelligence
Especialización documental 0.1.0; Faro 0.2.5, technical-documentation y referencia 0.6.0, candidato Faro 0.5.0, familia investigación/editorial 0.6.0, catálogo 0.129.0, F08 0.118.0, manifiesto 0.215.0. Contratos, protocolos, eventos, identidad, límites, idempotencia, conciliación, SDK, IPC, local-first e IT/OT; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 5/10; Ágora, habilidades comunes, especializaciones previas, permisos y contrato preservados. Sin instalación, llamadas a servicios, runtime ni revisión independiente.

## F08 — Faro: Tool & MCP Research Intelligence
Especialización documental 0.1.0; Faro 0.2.6, technical-documentation y referencia 0.7.0, candidato Faro 0.6.0, familia investigación/editorial 0.7.0, catálogo 0.130.0, F08 0.119.0, manifiesto 0.216.0. Investigación de herramientas, plugins, MCP 2025-11-25/2026-07-28, capacidades, contratos, autorización y alternativas; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 6/10; Ágora, habilidades comunes, integración F09/F10, especializaciones previas, permisos y contrato preservados. Sin instalación, migración, llamadas operativas, runtime ni revisión independiente.

## F08 — Faro: Open Source & License Intelligence
Especialización documental 0.1.0; Faro 0.2.7, technical-documentation y referencia 0.8.0, candidato Faro 0.7.0, familia investigación/editorial 0.8.0, catálogo 0.131.0, F08 0.120.0, manifiesto 0.217.0. Procedencia, SPDX, licencias, compatibilidad contextual, dependencias, assets, fuentes, datos y modelos; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 7/10; Ágora, Bastión/dependency-audit, habilidades comunes, especializaciones previas, permisos y contrato preservados. Sin instalación, escaneo, incorporación de material externo, dictamen jurídico, runtime ni revisión independiente.

## F08 — Faro: Comparative Technology & Decision Intelligence
Especialización documental 0.1.0; Faro 0.2.8, technical-documentation y referencia 0.9.0, candidato Faro 0.8.0, familia investigación/editorial 0.9.0, catálogo 0.132.0, F08 0.121.0, manifiesto 0.218.0. Comparación de alternativas, multicriterio, sensibilidad, benchmarks, costes de ciclo de vida, sostenibilidad y evaluación de herramientas/modelos; doce oráculos conceptuales en RE01–RE03/RE08, no ejecutados. Plan 8/10; Atlas, Ágora, habilidades comunes, F12, especializaciones previas, permisos y contrato preservados. Sin instalación, compras, mediciones, runtime ni revisión independiente.

## F08 — Faro: Knowledge Synthesis & Technical Documentation Intelligence
Especialización documental 0.1.0; Faro 0.2.9, technical-documentation y referencia 0.10.0, candidato Faro 0.9.0, familia investigación/editorial 0.10.0, catálogo 0.133.0, F08 0.122.0, manifiesto 0.219.0. Síntesis técnica trazable, compresión sin pérdida de garantías, reutilización contextual, documentación por audiencia, fuente canónica y transferencia verificable; doce oráculos conceptuales RE01–RE04/RE08, no ejecutados. Plan 9/10; knowledge-synthesis, team-context-recovery, Ágora, habilidades comunes, permisos y contrato preservados. Sin nuevo almacenamiento, instalación, runtime ni revisión independiente.

## F08 — Faro: Research Governance & Knowledge Lifecycle
Especialización documental 0.1.0; Faro 0.2.10, technical-documentation y referencia 0.11.0, candidato Faro 0.10.0, familia investigación/editorial 0.11.0, catálogo 0.134.0, F08 0.123.0, manifiesto 0.220.0. Vigencia contextual, procedencia, invalidación selectiva, correcciones, conservación histórica, transferencia de aprendizaje y custodia autorizada; doce oráculos conceptuales RE01–RE04/RE08 no ejecutados. Faro 10/10 DOCUMENTARY_COMPLETE_INDEPENDENT_REVIEW_PENDING; familia aún en progreso, Ágora, habilidades comunes, permisos y contrato preservados. Sin nuevo almacenamiento, vigilancia, aprendizaje automático, instalación, runtime ni revisión independiente.

## F08 — Faro: revisión y conciliación documental integral
Faro 0.3.0, technical-documentation 0.12.0, referencia 0.11.1, candidato Faro 0.11.0, familia investigación/editorial 0.12.0, catálogo 0.135.0, inventario de roles 0.18.0, F08 0.124.0, manifiesto 0.221.0. Consolidación del autor: perfil y selector contextual de diez especializaciones, A–J y 116 oráculos preservados, aclaración de autoría de ejecución, coordinación board/todo sin edición y nomenclatura MCP; versiones F05/F06 y especializaciones históricas distinguidas. Permisos, contrato RE01–RE08, familia editorial y habilidades comunes preservados. Sin revalidación externa de todas las fuentes, nueva skill, instalación, runtime, medición de tokens ni revisión independiente.

## F08 — Ágora: Editorial Methodology & Language Intelligence
Especialización documental 0.1.0, Ágora 0.2.1, editorial-writing y editorial-intelligence 0.2.0, candidato Ágora 0.1.0, familia investigación/editorial 0.13.0, catálogo 0.136.0, F08 0.125.0, manifiesto 0.222.0. Inicia plan de diez especializaciones: intención, destinatario, fidelidad semántica, nivel de intervención, estructura, naturalidad, registro, revisión por capas y transferencia. Doce oráculos EML01–EML12 conceptuales, RE01–RE08 preservados. Faro, shared technical-documentation, permisos, habilidades comunes y expansión del catálogo intactos. Sin nueva skill, publicación externa de contenido, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Technical Writing Intelligence
Especialización documental 0.1.0, Ágora 0.2.2, editorial-writing y editorial-intelligence 0.3.0, candidato Ágora 0.2.0, familia investigación/editorial 0.14.0, catálogo 0.137.0, F08 0.126.0, manifiesto 0.223.0. Documentación técnica según audiencia/tarea, procedimientos, instalación, configuración, código y ejemplos, contratos API/SDK, operación, recuperación, legado/IT-OT, fuente canónica y handoff. Doce oráculos TWI01–TWI12 conceptuales, dos de diez especializaciones documentadas. RE01–RE08, Faro consolidado, technical-documentation compartida, permisos y expansión del catálogo preservados. Sin nueva skill, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: UX Writing & Content Design
Especialización documental 0.1.0, Ágora 0.2.3, editorial-writing y editorial-intelligence 0.4.0, candidato Ágora 0.3.0, familia investigación/editorial 0.15.0, catálogo 0.138.0, F08 0.127.0, manifiesto 0.224.0. Microcopy, navegación, formularios, errores, estados, conciliación, confirmaciones, ayuda, onboarding, notificaciones, conversación y contenido adaptable en Crystal World. Doce oráculos UXC01–UXC12 conceptuales; tres de diez especializaciones documentadas. RE01–RE08, Faro, technical-documentation, Lumen, UX/UI/Crystal World, permisos y expansión del catálogo preservados. Sin nueva skill, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Professional Communication Intelligence
Especialización documental 0.1.0, Ágora 0.2.4, editorial-writing y editorial-intelligence 0.5.0, candidato Ágora 0.4.0, familia investigación/editorial 0.16.0, catálogo 0.139.0, F08 0.128.0, manifiesto 0.225.0. Comunicación profesional por canal y autoridad, solicitudes, acuerdos, soporte, reuniones, informes, incidentes, negociación y privacidad. Doce oráculos PCI01–PCI12 conceptuales; cuatro de diez especializaciones documentadas. RE01–RE08, Faro, Lumen, technical-documentation, coordinación, permisos y expansión del catálogo preservados. Sin nueva skill, envío, publicación de mensajes, agenda, CRM, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Brand Voice & Narrative Intelligence
Especialización documental 0.1.0, Ágora 0.2.5, editorial-writing y editorial-intelligence 0.6.0, candidato Ágora 0.5.0, familia investigación/editorial 0.17.0, catálogo 0.140.0, F08 0.129.0, manifiesto 0.226.0. Identidad verbal propia, voz/tono, narrativa, propuesta de valor, alternativas creativas, eslóganes, coherencia multicanal, guía mínima y coordinación Crystal World/Depth por marca. Doce oráculos BNV01–BNV12 conceptuales; cinco de diez especializaciones documentadas. RE01–RE08, Faro, Lumen, technical-documentation, permisos, coordinación y expansión del catálogo preservados. Sin nueva skill, registro jurídico, campañas, publicación de mensajes, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Marketing & Commercial Writing
Especialización documental 0.1.0, Ágora 0.2.6, editorial-writing y editorial-intelligence 0.7.0, candidato Ágora 0.6.0, familia investigación/editorial 0.18.0, catálogo 0.141.0, F08 0.130.0, manifiesto 0.227.0. Copywriting comercial, oferta y condiciones, landing, fichas, propuestas, SEO editorial, email/anuncios, persuasión responsable, variantes no medidas y colaboración Crystal World. Doce oráculos MCW01–MCW12 conceptuales; seis de diez especializaciones documentadas. RE01–RE08, Faro, Lumen, technical-documentation, permisos, coordinación y expansión del catálogo preservados. Sin nueva skill, campañas ejecutadas, CRM, tracking, envío, publicación externa de contenido, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Localization & Multilingual Intelligence
Especialización documental 0.1.0, Ágora 0.2.7, editorial-writing y editorial-intelligence 0.8.0, candidato Ágora 0.7.0, familia investigación/editorial 0.19.0, catálogo 0.142.0, F08 0.131.0, manifiesto 0.228.0. Traducción contextual, localización y fronteras i18n, terminología, claves y argumentos, plurales/selectores, formatos regionales, bidi, expansión y colaboración Crystal World. Doce oráculos LMI01–LMI12 conceptuales; siete de diez especializaciones documentadas. RE01–RE08, Faro, Lumen, technical-documentation, permisos, coordinación y expansión del catálogo preservados. Sin nueva skill, librería, servicio de traducción, memoria paralela, publicación externa de contenido, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Accessibility & Inclusive Language
Especialización documental 0.1.0, Ágora 0.2.8, editorial-writing y editorial-intelligence 0.9.0, candidato Ágora 0.8.0, familia investigación/editorial 0.20.0, catálogo 0.143.0, F08 0.132.0, manifiesto 0.229.0. Lenguaje claro, comprensión cognitiva, inclusión contextual, lectura fácil candidata, instrucciones, nombres textuales, alternativas de contenido visual/audiovisual, precisión crítica y Crystal World. Doce oráculos AIL01–AIL12 conceptuales; ocho de diez especializaciones documentadas. RE01–RE08, Faro, Lumen/accessibility, technical-documentation, permisos, coordinación y expansión del catálogo preservados. Sin nueva skill, certificación, pruebas, runtime, instalación ni revisión independiente. Orientación WAI suplementaria no normativa; consulta ONU bloqueada HTTP 403.

## F08 — Ágora: Information Architecture & Content Strategy
Especialización documental 0.1.0, Ágora 0.2.9, editorial-writing y editorial-intelligence 0.10.0, candidato Ágora 0.9.0, familia investigación/editorial 0.21.0, catálogo 0.144.0, F08 0.133.0, manifiesto 0.230.0. Organización semántica, inventario acotado, taxonomía candidata, jerarquía, fuentes y referencias, reutilización, lectura contextual, estrategia y ciclo de vida, Crystal World. Doce oráculos ICS01–ICS12 conceptuales; nueve de diez especializaciones documentadas. RE01–RE08, Faro, Lumen, Atlas, technical-documentation, knowledge-synthesis, team-context-recovery, permisos y expansión del catálogo preservados. Sin nueva skill, indexador, memoria, migración, publicación de contenido, medición de tokens, pruebas, runtime, instalación ni revisión independiente.

## F08 — Ágora: Editorial Governance & Quality Intelligence
Especialización documental 0.1.0, Ágora 0.2.10, editorial-writing y editorial-intelligence 0.11.0, candidato Ágora 0.10.0, familia investigación/editorial 0.22.0, catálogo 0.145.0, F08 0.134.0, manifiesto 0.231.0. Gobernanza editorial proporcional, integridad factual y procedencia, revisión por capas, hallazgos, versiones, privacidad, selección contextual y separación de revisión de autor/validación/aceptación. Doce oráculos EGQ01–EGQ12 conceptuales; diez de diez especializaciones documentadas, 120 oráculos acumulados, consolidación integral del autor pendiente. RE01–RE08, Faro, Veritas, Lumen, technical-documentation, permisos, coordinación y expansión del catálogo preservados. Sin nueva skill, política, auditor, registro, publicación externa de contenido, pruebas, runtime, instalación ni revisión independiente.

## F08 — consolidación documental integral de Ágora
Ágora 0.3.0, editorial-writing 0.12.0, editorial-intelligence 0.11.1, candidato Ágora 0.11.0, familia investigación/editorial 0.23.0, catálogo de skills 0.146.0, inventario de agentes 0.19.0, F08 0.135.0, manifiesto 0.232.0. Selector contextual único, depuración de instrucciones repetidas, método base y límites conservados; precisión de revisión independiente frente a aceptación de Code. Diez secciones A–J intactas, 120 oráculos NOT_RUN y 44 entradas de fuentes preservadas; reducción estática perfil+skill 46.19 % de caracteres JS, no tokens medidos. Ambos perfiles de familia consolidados por autor, conciliación transversal e independiente pendientes, RE01–RE08 intacto, no nueva skill, publicación de contenido externo, instalación, ejecución ni activación.

## F08 — conciliación transversal de los nueve especialistas
team-routing 0.6.0: nueve competencias y ocho fronteras mixtas por resultado, autoridad, escritor, evidencia y aceptación; conserva selección N1–N4 y reparto proporcional. Lumen 0.4.2 aclara revisión independiente frente a aceptación de Code; Forja 0.3.1 separa representación/interacción de estados de contenido textual. Nueve frontmatters intactos, siete perfiles sin modificación, tres skills vecinas de equipo y política 0.24.0 intactas; seis contratos de familia y casos existentes preservados. Inventario de agentes 0.20.0, catálogo de skills 0.147.0, candidata común 0.8.0, F08 0.136.0, manifiesto 0.233.0. Conciliación focalizada del autor, independiente pendiente, AUD07 sigue PENDING_CROSS_REVIEW, expansionHold true, runtime NOT_RUN. Sin nueva skill, suite, política, delegación, instalación ni certificación.

## F08 — inteligencia contextual 01: comprensión del proyecto
project-intelligence 0.2.0: identidad de raíz/worktree/módulo/destino, reconocimiento proporcional por incógnita residual, hechos con alcance y vigencia, base compartida y delimitación de adopción de calidad. Candidata contextual 0.6.0, catálogo 0.148.0, F08 0.137.0, manifiesto 0.234.0. PI01–PI08 y los 40 casos contextuales NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, permisos, política, marcador, instalación, ejecución ni certificación.

## F08 — inteligencia contextual 02: navegación por código
codebase-navigation 0.2.0: búsqueda dirigida por pregunta residual, alcance efectivo del índice, fallback textual, identidad de símbolos, fuente de generación, consumidores materiales y revalidación selectiva de anclas. Candidata contextual 0.7.0, catálogo 0.149.0, F08 0.138.0, manifiesto 0.235.0. CN01–CN08 y 40 casos contextuales NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, índice, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia contextual 03: adaptación tecnológica
technology-adaptation 0.2.0: identidad y variantes efectivas, evidencia por afirmación, fronteras de API/ABI, resolución, build, target, alternativas reversibles y condiciones offline. Candidata contextual 0.8.0, catálogo 0.150.0, F08 0.139.0, manifiesto 0.236.0. TA01–TA08 y 40 casos contextuales NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, dependencia, migración, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia contextual 04: entorno efectivo
environment-intelligence 0.2.0: frontera de ejecución, permisos y recursos efectivos, restricciones de alimentación, conectividad por proceso/destino, alternativas offline, continuidad y vigencia selectiva. Candidata contextual 0.9.0, catálogo 0.151.0, F08 0.140.0, manifiesto 0.237.0. EI01–EI08 y 40 casos contextuales NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, configuración, infraestructura, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia contextual 05: dominio empresarial
business-domain-intelligence 0.2.0: autoridad, vocabulario situado, identidad de operaciones, hechos e incertidumbre, invariantes, excepciones, vigencia y transferencia semántica. Candidata contextual 0.10.0, catálogo 0.152.0, F08 0.141.0, manifiesto 0.238.0. BD01–BD08 y 40 casos contextuales NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Cinco refinamientos focalizados del autor, conciliación transversal e independiente pendientes, expansión suspendida. Sin nueva habilidad, modelo, registro, permisos, política, instalación, ejecución ni certificación.

## 2026-11-30 — LAI-01 descubrimiento
- Investigación: RunOnWeb, CanIRun, AutoSkills y referencias complementarias; restricciones de licencia y comparación nativa primero.
- Plataforma: diagnóstico local de solo lectura 0.1.0; sin instalación ni inferencia. Estado NOT_RUN; F09/F10/F11 conservan puertas.

## 2026-11-30 — LAI-02/03/04 laboratorio
- Recuperación: baseline lexical sintética, diez consultas y seis guardas; contrato de embeddings y ranking coseno.
- Proveedores: adaptadores experimentales Ollama y RunOnWeb, nueve y ocho pruebas simuladas respectivamente; fuente RunOnWeb fijada, bloqueo de activación real hasta aislamiento y auditoría de pesos. Runtime NOT_RUN; sin instalación ni MCP nuevo.

## 2026-12-01 — LAI-05/06 laboratorio
- Recuperación híbrida: fusión de rankings, prioridad exacta, fallback lexical, diez pruebas diseñadas.
- Índices: PoC SQLite en memoria, claves por proyecto/modelo/documento, invalidación SHA-256 y siete pruebas diseñadas. Sin persistencia en disco, instalación ni integración Kilo. Runtime NOT_RUN.

## 2026-12-01 — LAI-07 recursos
- Admisión por perfil y RAM estimada, concurrencia unitaria, cuarentena ante timeout; caché FIFO acotada de embeddings. 14/14 pruebas simuladas PASS en Node 22.16.0 Linux, cinco blobs remotos coincidentes. Sin certificación Windows, inferencia real, integración SQLite ni revisión independiente.

## 2026-12-01 — LAI-08 recomendación contextual
- Recomendador experimental de cinco habilidades propias por señales npm, objetivo explícito, IDs autorizados y catálogo confiable; comprobación SHA-256 de bytes, sin carga automática ni nuevo catálogo global. Node 22.16.0 Linux: 10/10 PASS sintético, dos blobs remotos MATCH. Integración nativa, comparación diferencial, Windows y revisión independiente pendientes.

## 2026-12-01 — LAI-09 composición
- Laboratorio opt-in: recuperación híbrida, caché SQLite en memoria, admisión de inferencia, cuarentena y cierre seguro lógico. Node 22.16.0 Linux: 7/7 PASS con proveedor simulado, siete blobs remotos MATCH. Integración efectiva Kilo, permisos por rol, inferencia, Windows y revisión independiente pendientes; no MCP ni activación global.

## 2026-12-01 — LAI-10 certificación limitada
- 65/65 pruebas iniciales y 6 guardas PASS; corrección de puntuación en recuperación híbrida 0.1.1, regresión añadida, 66/66 PASS y seis guardas PASS en Linux Node 22.16.0. Ejecutor de laboratorio y evidencia; base textual 8/10. Reconciliación con main preservando cambios de Faro. Windows, proveedores reales, revisión independiente e integración efectiva pendientes; sin instalación ni release.

## 2026-12-01 — LIRO-01 responsable único
- Retirada del adaptador Ollama y seis pruebas específicas; composición RunOnWeb única y backend explícito, nueva prueba negativa. 61/61 pruebas y seis guardas PASS en Linux Node 22.16.0; verificar blobs remotos. Diagnóstico sin dependencia Ollama; investigación Kilo nativo, extracción PDF/DOCX y preparación offline, sin instalaciones ni activación. Windows, inferencia real y revisión independiente pendientes.

## 2026-12-01 — LIRO-02 preparación offline
- Verificador de manifiesto aprobado y archivos declarados por SHA-256, límites, identidad y rutas; 10/10 pruebas sintéticas PASS Linux Node 22.16.0. Ejecutor incluye nueva suite (reejecución integral pendiente). Carga real, aislamiento de red y Windows no certificados. Sin nuevo motor ni instalación.

## 2026-12-01 — LIRO-02-R1 continuidad multimodal
- Aclaración aprobada: online, híbrido y offline como modalidades complementarias; restricciones offline limitadas a ese modo. Catálogo de trece módulos RunOnWeb conservado, con preparación individual, idiomas, tamaños orientativos, límites y fuentes. Sin duplicar motores, instalar recursos ni ejecutar inferencia. Revisión documental; runtime NOT_RUN en este delta.

## 2026-12-01 — LIRO-03 planificación de modelos
- Candidato determinista para trece módulos: modalidades, identidad, licencia, hardware, memoria/disco y adquisición autorizada; reutilización local o conectada sin motor redundante. 13/13 pruebas sintéticas PASS Node 22.16.0 Linux; suite integral no reejecutada. Reconciliación con main preservando trabajo de Faro; sin instalación ni certificación real. Revisión independiente pendiente.

## 2026-12-01 — LIRO-04 inteligencia documental
- Planificador por documento/página, extracción nativa primero, OCR RunOnWeb condicionado a evidencia y modalidad; 14 pruebas nuevas, reejecución integral 98/98 PASS, seis guardas PASS en Linux Node 22.16.0. Sin extracción real, instalación, red o integración Kilo. Revisión independiente pendiente.

## 2026-12-01 — LIRO-05 capacidades nativas
- Diagnóstico existente 0.2.0: identidad y hash de binarios CLI/Desktop indicados, sin ejecutar ni resolver Kilo desde PATH. Fuentes oficiales actuales y pruebas focalizadas F09/LIRO; Conda, GGUF, tool calling y semantic_search sujetos a evidencia efectiva. Windows y runtime NOT_RUN; sin instalaciones, servicios, cambios de permisos ni revisión independiente.

## 2026-12-01 — LIRO-05 reconciliación
- Incorporada revisión documental concurrente de Faro desde main, sin alterar los seis blobs ajenos al changelog. No supone fusión en main ni revisión independiente.

## 2026-12-01 — LIRO-06 optimización de contexto y recursos
- Índice lexical privado por instancia, validación de arrays dispersos, límites explícitos de admisión con reserva y cuarentena preservadas; composición adaptada sin otro proveedor. 37/37 pruebas focales y 105/105 integrales PASS, seis guardas PASS en Linux Node 22.16.0; benchmark sintético mediana 1971.36 ms a 8.18 ms con resultados idénticos, no acredita ahorro de tokens. Windows, inferencia real y revisión independiente pendientes.

## 2026-12-01 — LIRO-06 reconciliación
- Incorporada actualización concurrente del perfil editorial desde main, preservando los cinco blobs ajenos al changelog y la suite de laboratorio ya probada. No supone fusión en main ni revisión independiente.

## 2026-12-01 — LIRO-06 segunda reconciliación
- Incorporados cambios concurrentes adicionales de main, sin alterar los archivos de laboratorio ya probados. Integración en main y revisión independiente pendientes.

## 2026-12-01 — LIRO-07 seguridad y aceptación limitada
- Cuarentena de RunOnWeb ante limpieza no acreditable o fallida, snapshot de lote, validación de backend y forma/tamaño de salida antes de conversión; composición conserva recuperación textual. 23/23 focales, 111/111 integrales y seis guardas PASS Linux Node 22.16.0. Contrato de aceptación y revisión independiente, sin instalación ni certificación operativa. Windows, Kilo y RunOnWeb real pendientes.

## 2026-12-01 — LIRO-07 reconciliación
- Incorporados cambios concurrentes de main sin alterar los blobs de laboratorio probados. Revisión independiente y aceptación de integración pendientes.

## 2026-12-01 — OP-01 evidencia reproducible
- Ejecutor de certificación 0.2.0: TAP estricto, baseline congelado, informe JSON, SHA256 antes/después y omisión Windows explícita. Ocho nuevas pruebas, 119/119 integrales y seis guardas PASS en Linux Node 22.16.0. Protocolo Windows sin instalación; Windows real, Kilo y revisión independiente pendientes.

## 2026-12-01 — OP-01 reconciliación
- Incorporados cambios concurrentes de main sin alterar los 26 blobs de laboratorio probados. Integración y revisión independiente pendientes.

## 2026-12-01 — OP-02 preparación controlada de RunOnWeb
- Transformación mínima de TextEmbedder exacto upstream, ruta local y revisión explícitas, espera de dispose, forma de lote y escritura sin sobrescritura; fuente adaptada probada con loader sintético (6/6). Cinco pruebas nuevas, 124/124 integrales y seis guardas PASS Linux Node 22.16.0. Ejecutor 0.2.1, 28 blobs verificados. SDK/dependencias/pesos reales no instalados; Windows, inferencia real, aislamiento y revisión independiente pendientes.

## 2026-12-01 — OP-02 reconciliación
- Incorporados cambios concurrentes de main sin alterar los 28 blobs probados. Integración y revisión independiente pendientes.

## 2026-12-01 — OP-03 auditoría de módulos
- Revisión de 13 interfaces RunOnWeb y criterios de evaluación por variante; VALIDATE_LOCAL explícito con paquete, licencia, hardware y egress requeridos; VALIDATE_OCR separa primera evaluación de adquisición y extracción. BEN2 WebGPU candidato condicionado; rechazo de identificador coercible. Siete regresiones, 34/34 focales y 131/131 integrales, seis guardas PASS Linux Node 22.16.0. Inferencia real, Windows, Kilo y revisión independiente pendientes.

## 2026-12-01 — OP-03 reconciliación
- Incorporados cambios concurrentes de main sin alterar los 28 blobs probados. Integración y revisión independiente pendientes.

## 2026-12-01 — OP-04 continuidad adaptativa
- Estado de operación explícito, bloqueo conservador de reenvío y permiso conectado separado de adquisición; conservación de unidades documentales independientes, sin nuevo registro de tareas. Siete regresiones, 41/41 focales y 138/138 integrales, seis guardas PASS Linux Node 22.16.0. Continuidad real, Windows, Kilo y revisión independiente pendientes.

## 2026-12-01 — OP-05 integración por competencia
- Handoff de Code y nueve especialistas, 13 módulos RunOnWeb contemplados, referencias de skills existentes, piloto y pruebas negativas. Sin cambios de permisos, perfiles ni código de laboratorio. Evidencia OP-04 preservada, no reejecutada. Reconciliado main concurrente, integración nativa y revisión independiente pendientes.

## 2026-12-01 — OP-06 revisión propia y consistencia TAP
- Corrección reproducida de resumen TAP sin resultados individuales: validar cabecera, ordinales y resultados antes del plan; tres regresiones, 11/11 focales PASS Linux Node 22.16.0. Compatibilidad con TAP real de fixture de formato; suite integral 141 esperados NOT_RUN. Encargo independiente no despachado por falta de Kilo nativo; preservar cambios concurrentes de main, sin fusión.

## 2026-12-01 — OP-06 reconciliación
- Incorporados cambios concurrentes de main sin alterar los 28 blobs del candidato. Suite integral actual y revisión independiente pendientes; sin fusión.

## 2026-12-01 — OP-06-R1 conciliación y verificación focal
- Reejecución del validador 11/11 PASS, dos blobs exactos, Linux Node 22.16.0. Conservados cambios concurrentes de main. Suite integral actual, revisión independiente y fusión pendientes; sin activación.

## 2026-12-01 — OP-07 integración de laboratorio autorizada
- El usuario autoriza integrar PR #178 en main antes de completar la suite integral y revisión independiente. Alcance exclusivo de laboratorio inactivo; verificaciones pendientes, sin certificación operativa, instalación, activación global ni avance de puertas F09/F10/F11. Se preserva trabajo concurrente de main y los 28 blobs de código del candidato.

## 2026-12-01 — OP-07 reconciliación final
- Preservado avance concurrente de main antes de fusión autorizada; código de laboratorio intacto y validaciones pendientes.

## F08 — conciliación transversal de las cinco habilidades contextuales
Cinco candidatas 0.2.1: selector por pregunta residual, límites de navegación con ruta conocida, compatibilidad dentro del alcance demostrado, autoridad semántica y separación de identidad de proyecto/entorno efectivo. Depuración de instrucciones repetidas, 34214 a 31317 caracteres JS (no tokens); procedimientos autónomos y 40 casos NOT_RUN conservados. Candidata contextual 0.11.0, catálogo 0.153.0, F08 0.142.0, manifiesto 0.239.0. Base main 67f999f50c0daf1d150bb9213a07038df5143c74; trabajo concurrente LIRO/OP preservado. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, referencia, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 01: razonamiento crítico
critical-reasoning 0.2.0: activación residual, premisas y alcance, contraste discriminante, procedencia e independencia, cobertura de afirmaciones negativas, invalidación selectiva y efectos inciertos. Candidata complementaria 0.9.0, catálogo 0.154.0, F08 0.143.0, manifiesto 0.240.0. CR01–CR08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 02: creatividad aplicada
creative-problem-solving 0.2.0: contradicción material y requisitos preservados, reutilización focalizada, mecanismos distintos, cambio de representación, diferimiento condicionado, coste desplazado y comprobación discriminante. Candidata complementaria 0.10.0, catálogo 0.155.0, F08 0.144.0, manifiesto 0.241.0. CP01–CP08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, dependencia, prototipo, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 03: pensamiento sistémico
systems-thinking 0.2.0: frontera y resultado global, cadenas de impacto, realimentación condicionada, garantías compuestas, carga agregada, coste desplazado, intervención proporcional y comprobación integrada. Candidata complementaria 0.11.0, catálogo 0.156.0, F08 0.145.0, manifiesto 0.242.0. ST01–ST08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, grafo, herramienta, modelo obligatorio, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 04: inteligencia de decisión
decision-intelligence 0.2.0: elección residual, autoridad reservada, viabilidad condicionada, comparación homogénea, coste de oportunidad, transición, reversibilidad real, sensibilidad, valor de información y avance parcial autorizado. Candidata complementaria 0.12.0, catálogo 0.157.0, F08 0.146.0, manifiesto 0.243.0. DI01–DI08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, matriz obligatoria, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 05: síntesis de conocimiento
knowledge-synthesis 0.2.0: integración residual, procedencia por afirmación, deduplicación sin pérdida de identidades, composición condicionada, compresión sin pérdida de garantías, transferencia mínima e invalidación selectiva. Candidata complementaria 0.13.0, catálogo 0.158.0, F08 0.147.0, manifiesto 0.244.0. KS01–KS08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, memoria, índice, permisos, política, instalación, ejecución ni certificación.

## F08 — inteligencia complementaria 06: optimización de recursos
resource-optimization 0.2.0: medición atribuible, reutilización válida, contexto focalizado, operaciones deterministas, agrupación trazable, concurrencia útil, modalidad local/remota/híbrida condicionada y garantías preservadas. Candidata complementaria 0.14.0, catálogo 0.159.0, F08 0.148.0, manifiesto 0.245.0. RO01–RO08 y 48 casos complementarios NOT_RUN preservados; investigación previa reutilizada sin revalidación externa, contraste documental LIRO sin promover laboratorio. Seis refinamientos focalizados del autor; conciliación transversal e independiente pendientes, expansión suspendida. Sin nueva habilidad, herramienta, proveedor, modelo, permisos, política, instalación, ejecución ni certificación.

## F08 — conciliación transversal de las seis habilidades complementarias
Seis candidatas 0.2.1: selector por pregunta residual, creatividad condicionada por diagnóstico material, fronteras entre inferencias, alternativas, interacciones, elección, síntesis y eficiencia, referencia team-context-recovery corregida. Depuración de instrucciones repetidas, 46786 a 40569 caracteres JS (no tokens); procedimientos autónomos y 48 casos NOT_RUN conservados. Candidata complementaria 0.15.0, catálogo 0.160.0, F08 0.149.0, manifiesto 0.246.0. Revisión focalizada del autor, independiente pendiente, expansión suspendida. Sin nueva habilidad, herramienta, proveedor, modelo, política, permiso, instalación, ejecución ni certificación.

## F08 — conciliación global de habilidades
Contraste de 45 cabeceras, activadores y responsabilidades iniciales, 30 enlaces relativos directos por ruta; 44/45 versiones concordaban antes. architecture-decisions 0.9.1 aclara frontera semántica con business-domain-intelligence, corrige registro común obsoleto y alinea ambos registros vigentes sin transferir evidencia histórica. Catálogo de especializadas por ámbito, diez fronteras y selector transversal sin dependencia runtime. 44 skills restantes intactas. Candidata común 0.9.0, arquitectura/backend 0.19.0, catálogo 0.161.0, F08 0.150.0, manifiesto 0.247.0. Revisión focalizada del autor, no auditoría semántica exhaustiva; casos y puertas conservados, runtime NOT_RUN, independiente pendiente, AUD02/AUD07 abiertos, sin expansión, instalación ni certificación.

## F08 — conciliación integral de Code y los nueve especialistas
Contraste focalizado de diez identidades y cuatro familias (45 IDs verificados contra árbol Git), política 0.24.0 y routing 0.6.0. Inventario de agentes 0.21.0 documenta selección por resultado y brecha, habilidades compartidas y transferencia sin cargas ni permisos automáticos. Lumen 0.4.3 corrige ambigüedad residual de aceptación en el retorno; nueve frontmatters y ocho perfiles intactos. F08 0.151.0, manifiesto 0.248.0, siguiente revisión documental de política/contratos/activación; auditoría semántica pendiente preservada. 45 skills, política, contratos, casos y laboratorio sin cambios. AUD02/AUD07 abiertos, revisión independiente pendiente, runtime NOT_RUN, sin instalación ni promoción.

## F08 — conciliación de política, contratos y activación
Política 0.25.0: selección residual entre cuatro familias, evidencia nativa, autonomía dentro de autorización, concurrencia útil y aceptación parcial estable. Contratos 0.5.0: semántica de dependencias, retorno, exclusividad, incertidumbre y revisión, sin cambio del contrato lógico v0.1. Integración Kilo 0.14.0: criterio documental de activación futura y separación de evidencia histórica; sin modificación de configuración. Candidata común 0.10.0, F08 0.152.0, manifiesto 0.249.0. 45 skills, nueve perfiles/permisos, casos, puertas y laboratorio preservados; auditoría semántica AUD02/AUD07 y revisión independiente pendientes, runtime NOT_RUN, sin instalación ni promoción. Siguiente verificación documental global.

## F08 — verificación documental estructural global
Inventario vigente 45/45 y versiones conciliadas mediante continuidad de 44 blobs y lectura de architecture-decisions 0.9.1; nueve perfiles por ocho blobs intactos y lectura de Lumen 0.4.3. 24 referencias recuperadas con cabecera versionada, 13 documentos/perfiles de gobernanza/entrada recuperados, 153 ocurrencias de enlaces Markdown relativos con destino existente (sin comprobación de anclas ni enlaces externos). README 0.6.0 y roadmap 0.192.0 actualizan estado vigente sin reescribir historia. Manifiesto 0.250.0, F08 0.153.0. Auditoría de autor estructural, no lectura semántica exhaustiva, no runtime ni revisión independiente. AUD02/AUD07 y expansión suspendida; siguiente contraste semántico residual A03-R4 y preparación de F08.11. Sin cambios de habilidades, referencias, roles, política, casos, permisos, legacy ni laboratorio local.

## F08-A03-R4 — contraste semántico de arquitectura, backend e integración
Tres habilidades y dos referencias completas contrastadas con AB01–AB08. integration-contracts y architecture-integration-intelligence 0.2.1: retry solo con ausencia acreditada sin ejecutor anterior o deduplicación efectiva de misma identidad/intención vigente; protección de evaluaciones fijadas sin prohibir evolución autorizada; Code decide, Atlas propone, IPC local diferenciado y selección residual. architecture-decisions 0.9.1, backend-api 0.9.0, operation-guarantees 0.9.0 y contrato de evaluación intactos. Candidato arquitectura/backend 0.20.0, F08 0.154.0, manifiesto 0.251.0. Revisión de autor de esta familia, no dictamen independiente ni ejecución; AUD02/AUD07 y expansión suspendida. Siguiente datos/sincronización y restantes deltas semánticos.

## F08 — contraste semántico de Prisma: datos, migraciones y sincronización
Tres skills, tres referencias completas y contrato D01–D13 contrastados. modeling-intelligence 0.8.1 precisa autoridad de Code y límite de réplica atrasada. data-migrations/migration-recovery 0.3.1 incorporan barrera de retorno tras restaurar permisos, bajas, retenciones y efectos; local-first-sync/sync-intelligence 0.2.1 alinean retry con autoridad y deduplicación, separan proyección confirmada e intención pendiente durante resync. database-modeling 0.8.1 y casos intactos. Candidato datos 0.13.0, F08 0.155.0, manifiesto 0.252.0. Revisión semántica de autor focalizada, independiente pendiente y runtime NOT_RUN; AUD02/AUD07 abiertos y expansión suspendida. Sigue plataforma e infraestructura. Sin nuevos componentes, permisos ni instalación.

## F08 — contraste semántico de Forja: plataforma e infraestructura
Cinco skills, cinco referencias completas y contrato PL01–PL14 contrastados. native-platforms 0.3.1 precisa ciclo de vida, retry y actualización segura. windows-powershell/windows-automation 0.3.1 refuerzan conciliación y exclusividad tras interrupción. linux-infrastructure/linux-operations 0.5.1 alinean retorno operativo con barrera de datos y autoridad de Code. devops-ci/delivery-intelligence 0.5.1 precisan identidad final firmada, procedencia, revalidación y recuperación sin duplicación. desktop-tauri 0.3.0 y performance-profiling 0.2.1 con referencia 0.2.0 intactos; PL01–PL14 preservados. Candidato plataforma 0.13.0, F08 0.156.0, manifiesto 0.253.0. Revisión semántica de autor focalizada, runtime NOT_RUN e independiente pendiente; AUD02/AUD07 abiertos y expansión suspendida. Sigue calidad/seguridad. Sin nuevos componentes, permisos, instalación ni despliegue.

## F08 — contraste semántico de Veritas y Bastión: calidad y seguridad
Cuatro habilidades, cuatro referencias y contrato QS01–QS16 contrastados. test-intelligence 0.7.1 refuerza calibración y oráculos de incertidumbre/restauración; code-review/review-intelligence 0.5.1 fijan objeto, criterios, condiciones e independencia y garantías de retorno/artefacto final. threat-intelligence 0.10.1 alinea dictámenes con aceptación de Code, conciliación de efectos y recuperación segura. dependency-audit 0.2.2 y supply-chain-intelligence 0.2.1 aclaran dictamen, identidad final, procedencia y vigencia de evidencia VEX/excepciones. test-automation 0.7.1 y threat-modeling 0.11.0 preservadas; QS01–QS16 intactos. Candidato calidad/seguridad 0.24.0, F08 0.157.0, manifiesto 0.254.0. Revisión de autor, independiente pendiente y runtime NOT_RUN; AUD02/AUD07 abiertos, expansión suspendida. Sigue investigación/editorial. Sin nuevos componentes, permisos, instalación ni ejecución de pruebas.

## F08 — contraste semántico de Faro y Ágora: investigación y editorial
Dos cuerpos completos, pasajes focalizados de referencias A–J y contrato RE01–RE08 contrastados. technical-documentation y editorial-writing 0.12.1, referencias 0.11.2: autoridad de Code, dictamen independiente, procedencia recuperable por receptor autorizado, retry y recuperación conforme garantías previas, estados vinculados a revisión/método/actor y publicación documental diferenciada de release. Oráculos y enlaces de fuentes preservados; no nueva consulta externa ni auditoría exhaustiva de referencias. Candidato investigación/editorial 0.24.0, F08 0.158.0, manifiesto 0.255.0. Revisión focalizada de autor, independiente pendiente y runtime NOT_RUN; AUD02/AUD07 abiertos, expansión suspendida. Sigue delta frontend y conciliación transversal. Sin nuevos componentes, permisos, instalación o ejecución.

## F08 — contraste semántico de Lumen y actualización del roadmap (2026-12-02)
Cinco cuerpos completos y pasajes focalizados de siete referencias, contrato U01–U10 contrastado. UX 0.4.1/interaction-contract 0.2.1 y frontend-engineering 0.6.1/platform-and-components 0.3.1 refuerzan identidad pendiente, recuperación, autoridad y cambios de representación; crystal-world 0.3.2, accessible-interaction 0.1.1 y visual-evidence 0.2.1 alinean perfiles, estados accesibles, oráculos e independencia. Tres cuerpos y dos referencias de diseño preservados. Roadmap 0.193.0 sincroniza seis intervenciones documentales y próximo contraste transversal; candidato frontend 0.24.0, F08 0.159.0, manifiesto 0.256.0. Revisión de autor focalizada; independiente pendiente y runtime NOT_RUN, AUD02/AUD07 abiertos, F08.11/F08.12 pendientes, expansión suspendida. No instalación ni release.

## F08 — Crystal Premium Finish (2026-12-02)
Refinamiento visual solicitado por operador: design-system 0.7.1, crystal-world 0.4.0, platform-and-components 0.3.2 y visual-evidence 0.2.2. Gramática óptica de espesor, bisel, reflejo, tintes, contacto/elevación, composición y componentes refinados, motion por propósito y alternativa compatible; hipótesis de duración no normativas. Perfiles equivalentes en marca, accesibilidad, semántica y autoridad. Sin duplicar CQ01–CQ09 ni U01–U10; sin renderer, assets nuevos, dependencias o mediciones. Roadmap 0.194.0, manifiesto 0.257.0, F08 0.160.0, frontend 0.25.0. Autor documental, render/runtime/comparación NOT_RUN, independiente pendiente; AUD02/AUD07 abiertos, expansión suspendida, sin instalación/release. Siguiente conciliación transversal.

## F08 — conciliación transversal focalizada y roadmap operativo (2026-12-02)
Inventario 45/45 contrastado por continuidad de 31 blobs y cabeceras de 14 deltas previos; revisión focalizada de cuatro familias, fronteras, política y contrato. team-coordination 0.4.1, team-context-recovery 0.3.1 y secure-development 0.3.1: ausencia de efecto sin ejecutor previo capaz o deduplicación vigente de misma identidad/intención, autorización actual; política 0.25.1 y contrato 0.5.1 alineados; criterio obligatorio no sustituible. Catálogo 0.162.0 y README 0.6.1 distinguen propuesta, dictamen y aceptación. Roadmap 0.195.0 detalla F08.11–F14, dependencias F10/F11 y primera versión instalable. Manifiesto 0.258.0, F08 0.161.0, común 0.11.0. Revisión de autor no exhaustiva; AUD01/AUD02/AUD07 abiertos, expansión suspendida, runtime/comparación NOT_RUN, independiente pendiente, F08.11/F08.12 pendientes. Sin nuevas skills, permisos, instalación ni release.

## F08.11 — preparación del contrato de evaluación integral (2026-12-02)
Contrato tests/F08-EVALUATION.md 0.1.0: candidato fuente 189b976d711529ea089efa98c7c0b7d790ba2e7d y árbol b58d6f311801e9ecb9a27bf4a4b75d89212b10ce; 80 blobs fuente protegidos, 197 IDs canónicos en 21 grupos, seis contratos contrastados por tabla, P1–P6 preflight local, selección autónoma/dirigida, R/S condicionado, calibración y revisión independiente. Reutilizar laboratorio único; no ejecutar, instalar ni crear suite. Roadmap 0.196.0, política de pruebas 0.8.0, README 0.6.2, manifiesto 0.259.0, F08 0.162.0. F08.11 contrato preparado; preflight, runtime, comparación e independiente pendientes; AUD01/AUD02/AUD07 abiertos, expansión suspendida, F08.12 pendiente. Sin transferencia de PASS ni release.

## F08.11 — auxiliar de preflight de solo lectura (2026-12-02)
Verificar-F08-Preflight.mjs y pruebas 0.1.0, Node nativo; inventario anclado, contenido 80 fuentes y 79 rutas de laboratorio opcionales, SHA256 bytes y binarios explícitos sin ejecutar, límites de rutas y CRLF; sin instalación/escritura. Seis unitarias PASS en Node 22.16.0 Linux (fixtures), Windows/laboratorio real NOT_RUN. Contrato 0.1.1, scripts 0.20.0, roadmap 0.197.0, manifiesto 0.260.0, F08 0.163.0. P1–P6 sin certificar, AUD01/AUD02/AUD07 abiertos, evaluación independiente pendiente; fuente y 197 casos preservados. Sin nuevos componentes runtime, release ni activación.


## 2026-12-03 — propuesta de ingeniería local persistente
- Skills/roadmap: borrador documental local-development-testing 0.1.0 y evaluación LDT01–LDT12 fuera de catálogo; contraste de fronteras y fuentes, DEV/TEST, recuperación, pruebas rápidas, offline y MCP opcional. Promoción condicionada a F08.12 y revisión; no cambia inventario, candidato fijo, permisos, manifiesto, integración ni instalación. Casos NOT_RUN.


## 2026-12-03 — F09.1 inventario y priorización documental
- Integración/roadmap: preparación F09 en paralelo, 12 capacidades y 10 controles de piloto propuestos; fuentes oficiales fijadas, nativo primero, DEV/TEST y límites de permisos, sin servidores activados. F09.2–F09.4 pendientes; preservados F08 y manifiesto base, sin certificación ni instalación.


## 2026-12-03 — evidencia de smoke local Estancia
- Calidad/roadmap: ocho pruebas básicas de navegador PASS_REPORTED por operador con capturas, límites de persistencia, conciliación simulada, compatibilidad y revisión explicitados. R6.2 evaluación visual habilitada en paralelo a pendientes R6.1-C; F08 y expansión del catálogo sin promoción. Sin modificar candidato, manifiesto, producto o permisos.


## 2026-12-03 — candidato visual Estancia R6.2
- Calidad/roadmap: evaluación estática reportada de Lumen y delta visual externo CSS, conservando HTML/JS, con análisis estático, servidor y aplicador de fixture comprobados. Regresión de navegador, controles geométricos, inspección y dictamen independiente pendientes. No modificar producto del operador, candidato fijo F08, skills, permisos ni manifiesto desde el repositorio.


## 2026-12-03 — contraste visual y funcional R6.2-C
- Calidad/roadmap: S01–S08 y V01–V04 PASS_REPORTED en Windows/Chrome 157; inspección estética favorable de capturas, limitaciones de accesibilidad, rendimiento, targets y aplicación local explícitas. R6.3 habilitada en alcance independiente; F08.11, expansión y manifiesto sin promoción.


## 2026-12-03 — contraste de datos R6.3
- Calidad/roadmap: suite SQLite 18/18 y sintaxis 4/4 PASS_REPORTED, persistencia y recuperación sintéticas, revisión focal independiente y límites explícitos. Marcador PARTIAL, ajuste de oráculo posterior y timeout conservados; coste de coordinación pendiente de análisis. R6.4 habilitada en alcance focalizado; sin promoción de catálogo, instalación ni modificación del manifiesto.


## 2026-12-04 — contraste de plataforma R6.4
- Calidad/roadmap: parser PowerShell y suite sintética 15/15 PASS_REPORTED, ZIP, simulación, actualización/recuperación y conservación de datos; revisión focal, marcador PARTIAL y límites de plataforma/eficiencia explícitos. R6.5 habilitada en alcance acotado. Sin promoción de catálogo, cambios de permisos, instalación ni modificación de manifiesto.


## 2026-12-04 — inicio de consolidación F08.12
- Calidad/roadmap: R6.5 decisión e incertidumbre, revisión focal reportada; matriz inicial de 197 disposiciones con evidencia parcial o pendiente, P1–P6 y auditorías abiertas. Optimización y candidata local-development-testing condicionadas a contraste. No se altera catálogo, fuente fija, manifiesto ni permisos.


## 2026-12-04 — F08.12-A delta mínimo de eficiencia
- Calidad/skills: propuesta fuera de catálogo con seis deltas verificables por anclas y seis controles EFF pendientes; nueve skills contrastadas focalmente, tres sin cambios. No se aplica patch, altera fuente fija, manifiesto, permisos o catálogo; revisión independiente, comparación y promoción pendientes.


## 2026-12-04 — F08.12-B reconciliación de garantías
- Calidad: fuente protegida 80/80, contratos 6/6 e IDs 197/197 contrastados; plan residual G01–G04, sin cierre integral de puertas, sin cambios de catálogo, manifiesto, permisos o instalación.


## 2026-12-04 — F08.12-C contraste de entornos locales
- Skills: borrador LDT y evaluación 0.2.0, piloto 0.1.0; identidad DEV/TEST, fronteras, cuatro recorridos y doce criterios preservados, comparación NOT_RUN. Sin promoción, instalación, cambios de permisos, catálogo o manifiesto.


## 2026-12-04 — F08.12-D decisión preliminar
- Calidad/roadmap: preservar catálogo fijo y propuestas EFF/LDT; reproducción textual 12/12 hunks en 6/6 fuentes, sin aplicación ni runtime. Preparación A–D y transición G01/G02-F09.2; F08.12 IN_PROGRESS, gates y promoción pendientes. Sin cambios de manifiesto, permisos, catálogo o instalación.


## 2026-12-04 — F09.2 exposición host reportada
- MCP/plataforma: C01–C12 reconciliados con exposición de procesos, terminales, notebooks, Conda y navegador; conexión y permisos efectivos no verificados. F09.3-A piloto nativo preparado, sin ejecución ni instalación; G02 parcial y F08 sin promoción.


## 2026-12-04 — F09.3-A lifecycle nativo reportado
- MCP/plataforma: inicio, ready, logs y detención de instancia Node propia reportados; M01/M09 parciales y límites explícitos. Contraste C04 preparado sin instalación, conexión o cambio de catálogo/manifiesto.


## 2026-12-04 — F09.3-B selección de navegador
- MCP: brecha de automatización reportada, candidato Playwright v0.0.86 y preflight documentado; dependencias alpha y límites de cliente/registro explícitos. Sin instalación, conexión, modificación de permisos ni promoción F08.


## 2026-12-04 — F09.3-B1/B2 preflight y capacidades por rol
- MCP: preflight npm/Chrome reportado, adquisición controlada preparada sin ejecución; mapa de capacidades de Code y nueve perfiles en mismo laboratorio, sin promoción ni cambio de permisos, catálogo o manifiesto.


## 2026-12-04 — F09.3-B2 bloqueo de integridad
- MCP: lock generado reportado, discrepancia SRI y FAIL independiente preservados. Referencia MAIN y metadatos/lock reportados coincidentes; B2-R1 contraste focal pendiente, sin instalación, activación ni cambio de catálogo.


## 2026-12-05 — F09.3-B2-R1 adquisición reportada
- MCP: PASS_REPORTED_LIMITED, 3 paquetes, lock/SRI y LICENSE reportados, cli.js identificado; límites de concurrencia, estado inicial, revisión independiente y riesgos alpha explícitos. B3-A preparación reversible, B3-B autorización y conexión pendientes. Sin activación, modificación de perfiles, catálogo o manifiesto.


## 2026-12-05 — F09.3-B3-A contraste del delta
- MCP: identidad y revisión focal reportadas, READY_FOR_APPROVAL conservado como retorno; aceptación PARTIAL por esquema nativo, origen, precedencia, aislamiento y restauración/concurrencia. B3-A-R1 focal preparado, B3-B bloqueado. Sin activación ni cambios de perfiles, catálogo o manifiesto.


## 2026-12-05 — F09.3-B3-A-R1 conciliación nativa
- MCP: delta nativo conforme documentalmente, origen local y baseline reportados; límites de precedencia, copia y aislamiento explícitos. B3-B1 edición inerte condicionada, B3-B2 activación bloqueada hasta controles efectivos y autorización separada. Sin modificación de perfiles, catálogo o manifiesto.


## 2026-12-05 — F09.3-B3-B1 edición inerte reportada
- MCP: PARTIAL, delta disabled y respaldo exacto reportados, revisión Bastión favorable parcial; validación nativa, precedencia y restauración pendientes. R1 contraste focal no mutante preparado, activación bloqueada. Sin cambios de perfiles, catálogo o manifiesto.


## 2026-12-05 — F09.3-B3-B1-R1 bloqueo de validación
- MCP: BLOCKED reportado, distinción histórica PE/CLI recuperada, seguridad de comandos y vínculo build pendientes. Suspensión de ruta dinámica sin repetir diagnóstico; config disabled preservada según informe. Preparación F11 independiente propuesta, sin promoción F08, activación ni cambios de catálogo/manifiesto.


## 2026-12-05 — F09 reanudación operativa
- MCP: prioridad del operador configuración/activación/uso y modos existentes, misión única con prueba funcional focal, permisos exactos y retorno consolidado. Se preservan bloqueos históricos y límites; sin ejecución local, promoción F08 ni cambios de manifiesto.


## 2026-12-05 — F09 Playwright operativo local
- MCP: conexión, interacción Lumen/Veritas y cinco herramientas por rol PASS_REPORTED_LIMITED, negativo de exposición browser_evaluate, límites de persistencia, aislamiento, egress y retirada explícitos. C07 siguiente por brecha; inventario, estrategia, roles y roadmap reconciliados. Sin promoción de perfiles globales, F08 ni manifiesto fijo.


## 2026-12-05 — F09 C07 Git/GitHub
- Integración: lectura gh existente PASS_REPORTED_LIMITED, MCP duplicado no necesario para el alcance; cuatro modos locales revisados, permisos conservados, runtime delegado pendiente y credencial amplia como límite. C06 y consolidación F09.4 siguientes. Sin cambios al manifiesto fijo ni promoción global.


## 2026-12-05 — F09 C06/C07/C08 operación nativa
- Integración: Forja lectura gh delegada, IndexedDB persistencia y separación de contextos TEST PASS_REPORTED_LIMITED, SQLite evidencia previa y documentación nativa reutilizadas. Siete modos locales con instrucciones revisadas, permisos conservados. F09.4 consolidación/retirada y recuperación pendientes, sin egreso externo verificado ni promoción de manifiesto fijo.


## 2026-12-05 — Distribución global F09/F12/F13
- Diseño: una instalación de usuario para todos los proyectos, referencia sanitizada 13 MCP históricos, recuperación por necesidad, plugins diferenciados, candidato global y pruebas multi-workspace, instalador/rollback F13. F09.4 en curso; sin instalación global, promoción F08 ni cambio de manifiesto.


## 2026-12-05 — Investigación de ecosistema F09.5
- Catálogo de candidatos externos con fuentes de autor, función, roles, disposición y dependencias; integración global y roadmap actualizados. Investigación, no instalación, fijación de versiones ni cambios de permisos/manifiesto.


## 2026-12-05 — Ratificación de laboratorio único y continuidad global
- Gobierno: desarrollo, instalación/configuración local y pruebas en el laboratorio existente antes de construir/distribuir el Harness global completo; investigación, idoneidad, complementariedad y permisos por especialidad como pautas permanentes. Roadmap y plan maestro conciliados, checkpoint F09.4 pendiente de retorno; F09.5/6 siguientes. No se modifica entorno, manifiesto fijo ni autorización de release.


## 2026-12-05 — Roadmap ejecutable de integraciones F09–F14
- Investigación focal de fuentes oficiales y actualización Semgrep; planificación por capacidad A–E/P, adquisición, roles, oráculos, registro, offline/online y transición local/global. Checkpoint F09.4 intacto; no adquisición, ejecución ni cambios de manifiesto/permisos.


## 2026-12-05 — Selección de inteligencia de código y estudio de plugins
- Codebase Memory y Serena seleccionados como preferentes, CodeGraph referencia. Contraste de SDK fijado y catálogo de plugins P01–P12, prioridad de evaluación Context Mode/DCP, métricas, seguridad y aprendizaje. Investigación documental, sin instalaciones, permisos o promoción del manifiesto fijo.


## 2026-12-05 — Investigación de addons F09/F12/F13
- Catálogo AD01–AD18 de complementos CLI, módulos, librerías, diagnóstico y adaptadores, prueba mínima/roles y distribución. Roadmap y plan global actualizados, selección de MCP/plugins anterior preservada; sin instalación, ejecución local ni promoción de manifiesto.


## 2026-12-05 — Optimización operativa de coordinación y rendimiento
- Investigación de patrones multiagente y contraste de política/skills vigentes; plan diferencial O0–O5, despacho, concurrencia, calidad, contexto, métricas y escenarios F12. Roadmap/plan maestro actualizados, checkpoint F09.4 preservado. Sin mutación de perfiles, política fija, permisos ni ejecución local.


## 2026-12-05 — F09.4 retorno y ejecución de inteligencia de código
- Reconciliar paquete de deltas local v0.1.3 preparado no aplicado, cese parcial reportado y garantías generales pendientes; comprobar blobs protegidos remotos. Misión B de implementación directa F09.5/6-A, fuentes/releases y digest candidato CBM, Python compatible Serena, documentación remota, roles y pruebas focales. No ejecutar ni certificar instalaciones desde repositorio, sin promoción de manifiesto.


## 2026-12-05 — B03 Serena directo y continuidad operativa
- Registrar retorno local de dos raíces, lock offline y revisión limitada, incidencias globales no verificadas y host Kilo NOT_RUN. Continuidad focal hacia prueba nativa TEST y capacidades independientes, sin promover deltas privados ni repetir pruebas válidas.


## 2026-12-05 — F09.6-A pruebas directas y desbloqueo del host
- Registrar B01–B05 directos y toggles reportados, Kilo pendiente; aclarar alcance de modos F09 y permiso local por agente, abrir raíz efectiva del candidato, sin modificar fuentes fijas o configuración global. Tratar exposición incidental sin divulgar datos privados; mantener límites de seguridad y pruebas nativas pendientes.


## 2026-12-07 — F09.6-A distribución y bloqueo de modelo
- Registrar ACL y skill locales reportadas, distinguir catálogo de sesión y exposición por rol, bloqueo de créditos previo a delegación y continuidad focal con modelo autorizado. Mantener pruebas directas, permitir avance independiente, no promover candidato ni cambiar configuración global o presupuesto.


## 2026-12-07 — Prioridad de instalación global piloto
- Decisión del operador: adelantar instalación global de usuario, consolidar fuentes locales y MCP existentes, acceso desde todos los proyectos sin copias, actualización incremental. Registro piloto separado, contrato de ejecución/rollback y roadmap actualizados. Instalador, deltas locales y ejecución Windows pendientes; manifiesto fijo y release final no modificados.


## 2026-12-07 — Consolidación de fuentes del piloto global
- Integrar deltas aportados de ocho agentes y cinco skills, normalizar nombres MCP, raíz por proyecto, política y catálogos. Plantilla de configuración inerte, preservación de evidencia parcial y manifiesto fijo; no instalación ni certificación global.


## 2026-12-07 — Resolución dinámica MCP y locks portables
- Añadir launcher de Serena/Codebase Memory con CWD nativo, hash por proyecto, DACL/ACL ancestry y hash de ejecutable; separar CBM cache/rendezvous porque el root de sesión no restringe consultas. Candidato JSON parseado; corregir clasificación Serena como válida bajo mcp. Portar los locks npm sanitizados Context7/ast-grep; uv.lock Serena permanece local y licencias/vulnerabilidades pendientes. Playwright ausente en candidato. Pruebas unitarias/parser/JSON y rechazo cerrado PASS, servicios deshabilitados, host NOT_RUN.

## 2026-12-07 — Corrección focal de máscaras ACL de MCP globales
- GlobalMcpContext/Test 0.1.1: FullControl completo, máscara de mutación sin bits de lectura/sincronización y ACE inherit-only; regresiones propuestas, pruebas nuevas NOT_RUN. Mantener draft, servidores inertes y garantías de host pendientes.

## 2026-12-07 — Continuación PR #180
- Fast-forward protegido; uv.lock/pyproject Serena copiados desde candidato y SHA256 exacto confirmado. Pruebas 0.1.1 y parser PASS. Serena launcher añade `planning`, configuración `read_only:true`, telemetría desactivada y estado central hash-keyed sin LSP ni ficheros en proyectos; memoria/logs solo escriben en estado privado global. MCP siguen inertes; revisar y actualizar PR antes de integrar, luego construir Administrar-KiloTeam-Piloto.

## 2026-12-07 — Integración MAIN y administrador global piloto
- PR #180 listo y mergeado en MAIN como `5463d004`; fast-forward local conservó `.kilo/`. Administrar-KiloTeam-Piloto 0.1.0 implementa acciones globales, manifiesto de propiedad, backup por update y recuperación de transacción pendiente. Test 0.2.0 PASS: 55 fuentes, idempotencia, backup/restore, fallo interrumpido, drift, colisión y uninstall selectivo. Diagnostico real `SAFE_TO_SIMULATE`; instalación global real NOT_RUN. MCP opcionales siguen disabled y no bloquean núcleo.

## 2026-12-07 — Verificación sintética de F13
- Corregir resolución XDG que colisionaba con `$HOME`; TestOnly requiere roots explícitas. Test sintético instala/restaura sin modificar perfil real. GlobalMcpContext/Test 0.1.2 excluyen ACE de creación de hermanos en ancestros pero bloquean DELETE/ACL/owner; DACL privada de estado validada bajo LOCALAPPDATA. Sin instalación real ni MCP.

## 2026-12-07 — Cobertura completa del núcleo global
- Manager 0.1.1/Test 0.2.1: incorporar 24 referencias internas mediante inventario explícito, 79 fuentes, guardas de rutas y pruebas de hashes/ausencia. Tests nuevos Windows NOT_RUN, PASS histórico de 55 fuentes preservado. PR #180/#182 integrados; instalación real y carga de política pendientes.

## 2026-12-07 — Instalación global del núcleo autorizada
- Tras PR #183, Diagnose/Simular exit 0, Instalar -Confirmar y Verificar PASS con manifest 79/79 en raíz XDG global; no se escribió en proyectos, JSONC o perfil Desktop administrado. Kilo CLI del binario activo listó 9/9 agentes desde dos CWD. Desktop UI no ofreció terminal/listado de skills, por lo que discovery efectivo de skills/referencias/AGENTS sigue NOT_RUN. MCP opcionales disabled; no repetir pruebas MCP.
