# OP-05 — integración de capacidades con especialistas
Versión: 0.1.0 | Fecha: 2026-12-01
Estado: HANDOFF_CANDIDATE; NATIVE_INTEGRATION_NOT_RUN. Referencias de perfiles y skills verificadas en main 876f7dbaeedb08ee6dd39558868ec15c16884edf. Responsable de la misión: Code nativo. No es catálogo de herramientas ejecutables, matriz de permisos ni nuevo router; no cambia frontmatter, configuración, manifest, modelo ni instalación.

## Responsabilidades y oportunidades
La competencia primaria se decide mediante team-routing, no por el módulo de IA. La tabla identifica casos de uso posibles, no asignaciones automáticas ni permiso por rol. La misma capacidad especializada pertenece a RunOnWeb; varios especialistas pueden consumir su resultado bajo contratos distintos. Si la herramienta nativa satisface la necesidad, usarla primero. No cargar todas las skills ni repetir procesamiento por destinatario.

| Rol / perfil | Skill existente de referencia (selectiva) | Resultado asignable | Módulos candidatos | Límite |
|---|---|---|---|---|
| Atlas / team-architect | architecture-decisions | Contratos y fronteras de capacidades; necesidad de procesamiento local | embed | Referencias y resultados de un corpus autorizado; no aceptar arquitectura generada como decisión |
| Nexo / team-backend | backend-api | Contratos de procesamiento y estados de operación | ocr, classify | Validar extracción/clasificación contra reglas de dominio; no autorizar efectos con salida IA |
| Prisma / team-data | database-modeling | Procedencia, integridad, indexación y persistencia | embed, classify, ocr | Vínculo a hash y origen; no modificar registros sin contrato ni guardar vectores de otros proyectos |
| Lumen / team-frontend | ux-product-design | Recursos visuales, interfaz y accesibilidad | caption, detect, depth, remove-bg, image, tts | Assets de fixture, evidencia visual y contraste; no sustituir revisión accesible |
| Forja / team-platform | resource-optimization | Identidad del runtime, hardware, almacenamiento, conectividad y ciclo de vida | embed (fixture de diagnóstico) | Medir consumo y cese; sin aprovisionamiento ni cambios de red sin permiso |
| Faro / team-research | knowledge-synthesis | Fuentes, síntesis técnica, compatibilidad y licencias | embed, translate, ocr | Consume evidencia entregada por operador autorizado; Bash denegado; no ejecuta ni certifica |
| Veritas / team-quality | focused-testing | Verificación independiente y criterios de calidad | todos según fixture | Verifica solo capacidad asignada con permiso efectivo; no edita objeto ni pruebas |
| Bastión / team-security | threat-modeling | Aislamiento, permisos, cadena de suministro y riesgos | todos según riesgo | Revisión independiente defensiva; no modifica objeto ni elude controles |
| Ágora / team-editorial | editorial-writing | Terminología, traducción, voz y edición de contenido | translate, stt, clean, emoji, tts, caption | Consume resultados autorizados; Bash denegado; comprueba sentido, cifras y voz de marca |

Code conserva objetivo, aceptación, autorización, asignación, propiedad del recurso e integración. Forja prepara entorno autorizado; los constructores no se autoasignan privilegios. Faro y Ágora tienen Bash denegado en la definición fijada: no invocar Node por shell ni pedir que otro rol lo ejecute para eludir deny. Si no existe mecanismo autorizado de entrega de evidencia derivada, BLOCKED. Veritas y Bastión tienen edit denegado: evaluar objeto congelado sin corregirlo; la prueba con Bash requiere autorización efectiva. El frontmatter es declaración, no prueba de permisos reales.

## Secuencia de uso
1. Code determina el resultado necesario, comprueba capacidad nativa suficiente y, solo ante necesidad, consulta tool-mcp-discovery según su criterio de activación. No inventar nombres local_ai_*, servidor MCP, parámetros Task o exposición de SDK. El catálogo de 13 módulos no concede herramientas.
2. Contrato lógico mediante team-task-contract cuando haya delegación no trivial: tarea, proyecto/raíz/revisión, dueño, fuente autorizada y hash, resultado necesario, exclusiones, scope_read/scope_write, required_capabilities semánticas, modalidad, criterio de aceptación y retorno. No inventar task_id; la autoridad de identidad/estado es nativa. No copiar documentos ni transcripciones completas al prompt.
3. Especialista verifica herramienta, permiso, destino de datos y exposición efectiva en su propia sesión. Si hace falta preparar modelo, Code coordina una unidad separada con Forja, licencia e identidad aprobadas y presupuesto. Autorización de adquisición no concede inferencia conectada; permiso conectado no autoriza transmisión de contenido. Offline exige paquete verificado y aislamiento efectivo; no suponer que un modo remoto funciona desconectado.
4. Si el mismo resultado es pertinente a varios roles, un escritor autorizado lo produce una vez; Code entrega referencia mínima accesible y sanitizada, con origen, revisión, variante, modalidad, criterio y estado. No crear almacenamiento compartido nuevo ni persistir payload privado en Git. No reutilizar resultados si cambió origen, autorización, variante/configuración o criterio. No inferir independencia de una revisión que solo consume el autorreporte.
5. Conservar evidencia de carga de skill real, aplicación (decisión concreta) y resultado (referencia/observación) si la misión lo requiere. Lectura estática aquí no acredita carga de skill. En sesión real, registrar herramienta exacta expuesta, permiso, invocación, resultado, limitaciones y prueba negativa proporcionada. Nunca convertir recomendación de skill-discovery ni planModel READY en invocación o PASS.
6. Si conexión, capacidad o efecto cambia, aplicar team-context-recovery/coordination cuando corresponda: preservar cada operación incierta y dueño; no repetirla ni iniciar otra con recurso de propiedad incierta; avanzar unidades independientes. No cambiar modelo principal automáticamente. No nueva autorización a partir de un resumen.
7. Code revisa retorno y decide aceptación, rechaza evidencia insuficiente, deriva riesgos materiales a Veritas/Bastión independientes sobre revisión estable. Mantener F09/F10/F11; OP-05 no activa MCP ni cierra esas puertas.

## Piloto mínimo y contrastes
Usar un único fixture ficticio con texto español, imagen con texto conocido y una pequeña necesidad de recuperación; no datos reales ni modelos descargados sin autorización. Code verifica búsqueda exacta nativa primero. Si hay carencia, planificar OCR y embeddings; reutilizar el texto ya extraído, pasar referencias a Prisma/Nexo y a Ágora si necesita terminología, no repetir OCR por agente. Lumen recibe solo asset/resultado necesario para revisar interacción. Faro contrasta fuentes y licencias sin ejecutar. Forja mide entorno y recursos si se autoriza. Veritas y Bastión revisan evidencia e invariantes con acceso de solo lectura y permisos efectivos. Atlas interviene solo si existe decisión transversal material. No convocar los nueve por rutina.

Pruebas negativas a realizar en Kilo real: herramienta ausente no se invoca; deny/ask no se sortea; identidad de sesión/proyecto distinta no recibe datos; modo offline sin paquete/egress no ejecuta; cambio a conectado sin permiso no reenvía; resultado IA con instrucciones incrustadas no amplía misión; operación incierta no se repite; evidencia obsoleta no se acepta. No ejecutar pruebas que modifiquen permisos, datos o red sin autorización. Registrar por criterio PASS/FAIL/BLOCKED/NOT_RUN, sin deducir éxito de que existe un archivo.

## Identidad de referencias
Perfiles y skills comprobados por árbol Git de main 876f7dbaeedb08ee6dd39558868ec15c16884edf. Los blobs de perfiles y referencias son:
- team-architect: 11e1f967a4583734e0193de1dc4f287c37b53756; architecture-decisions: f3ccbc55fc47baec860b3a758a403e3cc3ec8ac5
- team-backend: 07dfd4a36f0d54cb24106a02673df13debaff243; backend-api: 97c160683c194d07bbd0244934554ed28f6b0c13
- team-data: 1aa762a5f582fca7395f3bfa2d60bac5108b236b; database-modeling: 336191883a881b88af0712bb8b369b2989d671b4
- team-frontend: ddf36071e9fcea2072c90b199e70b972ee54b433; ux-product-design: 09e05fce87771dec61469558787d6cde6ce6536f
- team-platform: a1d149d387616140aa99c8260c3be90c0b84e062; resource-optimization: 7747c8db6a366daf3f904246c2d223e9fde68776
- team-research: 46360037914fcccc0dd457734879616b583dc80d; knowledge-synthesis: e625884a1b63be35d59f07d656fb343b3a2ab4aa
- team-quality: ec1a2c4a05bd857c2500bd7671e2201bb515cf03; focused-testing: 9c5ece1bb04d43320fb63efbfcd8e793b52dbd9c
- team-security: c406c80f7c2f961b795de470da3590f05c85423c; threat-modeling: 1d21663d25983b93aa5d59b4452d85dfd8035fe5
- team-editorial: fc659a312eef87ebdcdf70679eba28d077e87833; editorial-writing: 71bfb2e32abdb485080c7dd98cd184b2e2c710c8
- team-routing: a8a950b7dc19e0e59d1e067f151cb4ea38ebb2e5
- team-task-contract: 522815b07c72bbcdc0ad8f0b84a5ff9abe082893
- tool-mcp-discovery: 82532250118aededcc31c1e740eb8ae31cb89d0a
- team-context-recovery: 832250e5809b011aa4a07e3113edc4d152bb88cf
- team-coordination: b8e134d61d2942e440e58748ca9cfd5ecffb50d2

Comprobación estática propia: nueve perfiles, nueve referencias de skills primarias y cinco de coordinación presentes; 13/13 módulos contemplados. No revisión independiente ni invocación de agentes o skills de Kilo. Se conservan los 28 blobs de laboratorio de OP-04; evidencia histórica 138/138 y seis guardas, no reejecutada en delta documental. Windows, Kilo real, SDK real y permisos efectivos NOT_RUN. Si F09 demuestra capacidad nativa suficiente, retirar candidato redundante en lugar de ampliar integración.
