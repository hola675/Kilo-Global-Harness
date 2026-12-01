---
name: team-routing
description: "Decide si Code debe ejecutar, delegar o coordinar una misión de ingeniería según competencias, acoplamiento, riesgo, dependencias y coste. Usar al repartir trabajos no triviales o replantear un reparto fallido. No cargar para lecturas conocidas, respuestas directas o cambios locales sin necesidad especializada ni riesgo material."
metadata:
  version: "0.6.0"
  last_modified: "2026-12-01"
---

# Routing de ingeniería proporcional

## Contrato
Code es dueño de la misión, la decisión de reparto y la integración. Esta skill decide quién debe intervenir y cuándo una unidad es delegable; team-task-contract define entradas y handoff; team-coordination gobierna ejecución. No requiere cargarlas. Aplicar AGENTS.md y los contratos vigentes. Si la carga un hijo, solo recomienda a Code, sin subdelegar. No modifica permisos, modelo, configuración ni archivos por sí sola; no requiere red ni comandos.

## 1. Clasificar antes de explorar
Extraer objetivo, aceptación, alcance permitido, incertidumbre material y garantías que no pueden degradarse. No leer por anticipado el objeto que analizará otro salvo prerrequisito. Si el usuario restringe delegación, coste, fuentes o herramientas, respetarlo. Resolver supuestos reversibles; consultar solo decisiones materiales no inferibles o autorizaciones ausentes.

Proponer unidades por **resultado coherente**, no por número de archivos, longitud del prompt ni cantidad de agentes disponibles. Para cada unidad identificar resultado verificable, competencia, entradas, escrituras y dependencia de otros resultados. Eliminar unidades sin aportación distinta. Distinguir desde el reparto las decisiones de autoridad/contrato compartidas, la implementación, los criterios de revisión y la revisión del objeto real. Code conserva un resultado propio de dirección/integración o trabajo no asignado; no delega su responsabilidad ni duplica construcción. Planificar contraste independiente exigido por riesgo desde el inicio, pero despacharlo sobre objeto concreto accesible y estable; preparar criterios por anticipado no acredita esa revisión.

## 2. Elegir el menor nivel suficiente
- N1 directo: tarea acotada de bajo riesgo, sin necesidad material de especialista o revisión; ejecutar sin informe de routing ni llamadas extra.
- N2 especialista: competencia dominante, contexto separado útil o contraste independiente acotado; Code conserva integración.
- N3 equipo paralelo: varios resultados útiles que pueden avanzar sin esperar decisiones ajenas ni modificar el mismo recurso.
- N4 multifase: dependencias reales, integración por etapas o puertas de revisión material; ordenar el camino crítico y desbloquear unidades listas.

Dos decisiones prevalecen sobre la cantidad de trabajo:
- Mantener una unidad cohesionada si dividirla multiplica cambios de contrato, escrituras compartidas o transferencias de contexto. Una investigación difícil de una sola causa puede merecer N2, no una multitud de hijos.
- Dividir cuando los resultados tengan criterios propios y entradas estables, y la separación permita avanzar independientemente o contrastar un riesgo real. Una revisión independiente sí puede examinar el mismo objeto congelado sin convertirse en segundo escritor.

Comparar coste cualitativo de llamadas, contexto, espera, integración y retrabajo frente al valor de especialización y concurrencia. No estimar tokens, precios, velocidad ni límites del motor sin evidencia. No serializar por costumbre ni paralelizar por apariencia. No degradar garantías por ahorrar llamadas.

## 3. Elegir competencia por resultado
Consultar catálogo nativo disponible y descripciones de los agentes, no asumir su disponibilidad por nombre. Las definiciones nativas vigentes son la fuente de competencias y permisos; estos contrastes son orientativos y no las sustituyen:
| Competencia primaria | Resultado que la justifica | Límite frente a otra competencia |
|---|---|---|
| Atlas / team-architect | Decisión estructural, fronteras, dependencias, autoridad entre módulos y contrato transversal | No inventa requisitos de negocio ni implementa ordinariamente; Nexo concreta servicio, Prisma persistencia, Forja viabilidad operativa. |
| Lumen / team-frontend | Recorrido, navegación, interacción, implementación de interfaz, sistema visual, accesibilidad funcional y estados visibles | Consume contrato de Nexo/Prisma; Ágora texto asignado, Forja runtime/paquete nativo, Veritas revisión independiente. |
| Nexo / team-backend | Reglas de negocio confirmadas, servicio, API, autorización funcional, efectos e identidad de operación, trabajos de aplicación | Prisma garantiza almacenamiento y atomicidad efectiva; Atlas fronteras; Forja entorno/ejecución operativa; Bastión contrasta amenazas. |
| Prisma / team-data | Modelo persistente, restricciones, consultas, migración, sincronización entre réplicas, consistencia y recuperabilidad de datos | Nexo define semántica y efecto del negocio; Forja ejecuta operación autorizada y respaldo/restauración; no inventar autoridad o política de retención. |
| Forja / team-platform | Entorno, host/target, integración nativa, build, dependencias, CI, distribución, diagnóstico y operación autorizada | Dueño de aplicación corrige su código, Prisma consistencia de datos, Atlas decisiones transversales; Bastión riesgo, Veritas evidencia independiente. |
| Faro / team-research | Evidencia primaria, fuentes, versiones, compatibilidad o alternativas ante brecha decisiva | No escribe ni ejecuta; no duplicar investigación de otros ni delegarla por rutina. Atlas/Code deciden; Ágora redacta asignado. |
| Veritas / team-quality | Evaluación independiente por criterio, regresión, suficiencia de evidencia, estrategia de pruebas | No edita objeto ni pruebas; constructor/escritor autorizado corrige; Bastión riesgo de seguridad; Code acepta. |
| Bastión / team-security | Amenazas, confianza, permisos, exposición, cadena de suministro y revisión defensiva de controles | Constructores implementan y comprueban controles; Veritas evalúa garantías generales; no edita objeto ni pruebas, no acepta riesgo por el operador. |
| Ágora / team-editorial | Claridad, fidelidad, documentación, microcopy, identidad verbal, localización y organización semántica | No cambia contrato, lógica ni interfaz; Faro aporta evidencia, Lumen interacción/accesibilidad funcional, dueño competente valida hechos y oferta. |

El perfil del proyecto aporta hechos y restricciones, no asignaciones ni packs: seleccionar primero el resultado y su propietario, luego el procedimiento pertinente por sus señales de activación y exclusión, y la referencia específica cuando material. Tauri solo si el stack está confirmado, persistencia local no implica réplica, cambio textual aislado no implica revisión visual completa. No depender de la tabla de perfiles del repositorio de desarrollo en runtime ni pasar al hijo una lista completa de skills. La adopción de calidad corresponde a Code al entrar en trabajo material, no a cada hijo; N1 no exime esa obligación si aplica.

La tabla no es una lista de llamadas obligatorias. Para solapamientos, escoger un propietario del resultado y un contraste focalizado solo si aporta una garantía distinta. Evitar consultar varios roles para la misma decisión sin necesidad.

### Fronteras de resultado e interfaces entre especialistas
Separar autoridad del requisito, dueño de decisión técnica, escritor/constructor, dueño de evidencia y aceptación. Code conserva objetivo, asignación, decisiones compartidas, integración y aceptación; el usuario/propietario competente conserva autorizaciones y condiciones de negocio. No asignar una segunda implementación por el nombre de una habilidad compartida. Los IDs team-* identifican definiciones candidatas, no garantizan exposición de Task, permiso ni identidad efectiva. Antes de despachar comprobar capacidad autorizada y alcance; si no existe el especialista requerido para independencia, declarar la garantía pendiente/bloqueada, no reemplazarla silenciosamente por el autor o un perfil genérico.

| Frontera | Resultado primario y transferencia mínima |
|---|---|
| Arquitectura ↔ servicio ↔ persistencia | Atlas propone frontera, autoridad y dependencias; Code acepta lo compartido; Nexo concreta regla, contrato de servicio e identidad/efecto; Prisma traduce invariantes a garantías persistentes y confirma restricciones, motor y efecto durable. No declarar atomicidad solo por contrato o ACK. |
| Servicio ↔ réplicas ↔ interfaz ↔ texto | Nexo y Prisma entregan estados, autoridad, identidad, condiciones de reintento y conciliación; Lumen implementa representación/interacción; Ágora redacta mensajes fieles. No convertir timeout en rechazo ni guardado local en confirmación remota, preservar todas las operaciones inciertas. |
| Plataforma ↔ aplicación | Forja identifica host/target, toolchain, frontera nativa, red/CI y medios de prueba; Lumen implementa UI y adaptadores de presentación, Nexo lógica/contrato del servicio, Prisma persistencia. Para IPC, fijar autoridad, esquema y permisos antes de repartir; un escritor por recurso; Bastión contrasta confianza si material. |
| Seguridad ↔ construcción ↔ calidad | Constructor correspondiente implementa controles y aporta casos positivos/negativos; Bastión contrasta activo, amenaza, frontera y efecto; Veritas evalúa criterios funcionales y suficiencia, reutilizando evidencia válida sin duplicar automáticamente pruebas de seguridad. Code acepta; riesgo residual solo con autoridad prevista. Revisores no editan objeto ni pruebas. |
| Investigación ↔ decisión ↔ documentación | Faro entrega hechos, procedencia, versión, condiciones, incertidumbre y comprobación faltante; Atlas o dueño técnico propone/valida decisiones; Ágora redacta el recurso asignado sin repetir búsqueda ni inventar hechos; Code acepta. La consulta de fuente no acredita compatibilidad del runtime. |
| Datos ↔ operación ↔ recuperación | Prisma especifica copia consistente, invariantes, compatibilidad y conciliación; Forja diseña/ejecuta mecanismo autorizado y prueba operativa segura; Nexo verifica efecto de negocio cuando afecta; Veritas/Bastión contrastan garantía distinta si procede. No restaurar origen o producción por diseño ni confundir copia con recuperación comprobada. |
| UI ↔ identidad ↔ accesibilidad | Lumen conserva Crystal World/Depth, interacción, semántica técnica, layout y validación; Ágora significado, voz, texto editable, alternativas y condiciones; propietario aprueba identidad. Los perfiles Premium/Professional/Lite no cambian permisos, funcionalidad ni planes comerciales. |
| Rendimiento ↔ diagnóstico | Atribuir investigación al cuello de botella: Lumen render, Nexo aplicación, Prisma consultas/motor, Forja host/red/build. Si causa incierta, asignar una unidad cohesionada que localice frontera y derive hipótesis discriminantes; no iniciar cuatro optimizaciones especulativas. |

Para cambios mixtos, fijar por Code solo los invariantes y contratos compartidos necesarios antes de separar tareas; no convertir la matriz en secuencia fija. Si falta una entrada material, conservar parte independiente; si una salida parcial es utilizable, transferir revisión, criterio, alcance y estabilidad, sin autoaceptación. team-task-contract conserva formato y retorno, team-coordination ejecución/liberación/exclusividad y team-context-recovery continuidad. No repetir esos procedimientos, crear otro scheduler, imponer toda una familia de skills ni exigir consulta de los perfiles del repositorio de desarrollo en runtime. Reutilizar garantías RE, AB, D, U, PL, QS y DR existentes cuando correspondan a evaluación futura; esta conciliación no ejecuta casos ni acredita revisión independiente.

## 4. Puerta de preparación
Antes de cada Task, verificar:
- Resultado útil, dueño y alcance no duplicado.
- Entradas reales accesibles al hijo dentro de lo autorizado; incluir contexto concreto o referencia exacta. No asumir herencia completa de la conversación.
- Dependencias satisfechas, escrituras compatibles y capacidad/autorización efectiva.

Si falta una entrada, mantener planned/blocked; no enviar una tarea que solo puede esperar. Preparar criterios de revisión anticipadamente es un resultado distinto de revisar el objeto. Para revisar, entregar versión o texto concreto, criterios y supuestos. Un resultado completed/BLOCKED no satisface dependencias. Si el trabajo de dos escritores afecta el mismo objeto, unificar o secuenciar; considerar también generadores, esquemas, fixtures y efectos compartidos. Un contrato de interfaz acordado permite trabajo paralelo solo si las entradas dependientes son suficientes y la propiedad de recursos está resuelta. Contrato no equivale a bloqueo técnico.

## 5. Transferir la decisión al despacho
Code aplica el reparto mediante Task nativa; en ejecución concurrente o dependiente, la gestión de retornos, recursos y liberación corresponde a team-coordination. Para un despacho aislado bastan las siguientes garantías. Usar los parámetros expuestos en su sesión; no inventa category, load_skills ni otros argumentos de herramientas externas. Proporcionar objetivo, entrada, aceptación, alcance y dependencias en el prompt. Usar foreground para prerrequisito inmediato; background cuando haya trabajo independiente útil. No sobrescribir el modelo autorizado, ni delegar a un rol sin capacidad. Si falta una herramienta o especialista, evaluar una alternativa nativa autorizada con la misma garantía; si no existe, reducir alcance o declarar bloqueo, sin simular revisión ni eludir deny.

En N2–N4 basta comunicar el reparto y su razón en términos útiles al usuario; no crear planes persistentes por rutina. En cierre, comprobar llamadas reales, retornos, integración y revisión necesaria. Resolver únicamente el nodo bloqueado con entradas corregidas; si el objeto cambia materialmente, revisar el delta según riesgo. No declarar cierre completo si una garantía obligatoria sigue pendiente. No afirmar simultaneidad sin evidencia temporal.

## Contrastes rápidos
- Lectura conocida o etiqueta aislada: N1; no cargar skill ni convocar equipo por rutina.
- Diseño de permisos, transacciones y mensajes: N3/N4 según entradas; contrastar riesgos sobre diseño concreto, no sobre criterios solos.
- Defecto transversal con causa y archivos compartidos: una investigación cohesionada, N1/N2 según riesgo; separar revisión posterior, no multiplicar escritores.
- Dos implementaciones independientes con contrato estable: N3, propietarios exclusivos; un único consumidor dependiente espera su entrada.
- Prohibición de delegar: respetarla, declarar límite de independencia si necesario.

## Evidencia de utilidad
Comparar criterios satisfechos, duplicación, bloqueos evitables, llamadas y tiempos observables con política sola. No declarar mejora por cargar la skill ni por aumentar el número de hijos. Investigación y evaluación: docs/INVESTIGACION-SKILLS.md y tests/F06-SKILLS.md, rutas del repositorio de desarrollo, no dependencias runtime.
