---
name: architecture-decisions
description: "Selecciona y evoluciona arquitectura mediante requisitos, alternativas viables, límites, consecuencias y evidencia. Usar para decisiones estructurales, selección tecnológica, integraciones, cambios de contratos, despliegue o datos con impacto material. No cargar para ajustes locales que conservan arquitectura ni sustituir requisitos, implementación o especialización de stack."
metadata:
  version: "0.9.0"
  last_modified: "2026-11-29"
---

# Arquitectura suficiente, verificable y evolutiva

## Responsabilidad y límites
Code integra y decide dentro de autorización; Atlas aporta criterio arquitectónico especializado y los especialistas pertinentes contrastan consecuencias de su dominio. Una decisión material se revisa según riesgo y política; una propuesta no autoriza implementación, compra, migración ni despliegue. Requirements-acceptance delimita qué resolver; esta skill determina cómo estructurarlo, implementation-discipline lleva cambios al código y focused-testing comprueba resultados. No requiere cargarlas. No añadir permisos, scripts, plantillas obligatorias, motores ni stacks globales.

## 1. Identificar la decisión real
Distinguir elección local reversible de cambio arquitectónico: límites de responsabilidad, contratos públicos, datos/consistencia, dependencias, topología, seguridad, operación o coste de sustitución. Si las convenciones vigentes resuelven el ajuste local, seguirlas sin ADR ni análisis masivo.
Para decisión material, recuperar requisitos/criterios, restricciones y decisiones vigentes; inspeccionar solo elementos afectados (interfaces, dependencias, manifiestos, flujos, configuración autorizada y evidencias de operación). En proyecto nuevo, partir de actores, límites operativos y capacidades disponibles, no de un árbol de directorios prefabricado. Separar hechos, requisitos, estimaciones e incógnitas. Verificar versión, soporte, licencia, plataforma y capacidad de integración en fuentes primarias cuando sean decisivos; no inferir compatibilidad por marketing. Identificar qué no se cambia.
Priorizar atributos de calidad por escenarios concretos: condición, estímulo, respuesta y medida/criterio acordado. No convertir atributos deseables en obligaciones inventadas ni definir SLA sin base. Ejemplo: caída de red durante operación local, pérdida de energía tras escritura o actualización de cliente con versión anterior, solo cuando sean relevantes.

## 2. Comparar alternativas reales
Considerar conservar/ampliar el sistema actual antes de sustituirlo; si es viable, incluir solución simple y alternativa que atienda la incertidumbre dominante. Si una sola satisface restricciones, explicar por qué sin fabricar opciones. Separar restricciones excluyentes de preferencias ponderables: una alternativa que viola un invariante obligatorio no gana por compensación de ventajas. Si hay varias, comparar con criterios comunes y evidencia equivalente; usar valoraciones cualitativas cuando no existan medidas, sin puntuaciones, costes ni benchmarks inventados.
Contrastar según alcance: adecuación funcional, integridad/consistencia, límites de confianza, mantenibilidad y pruebas, compatibilidad, rendimiento medido o incertidumbre, operación, recuperación, disponibilidad de habilidades y herramientas, consumo, licencia, coste total de construir/operar/migrar/retirar y dependencia de proveedor. No confundir precio inicial con coste total ni popularidad con idoneidad. Un patrón no demuestra una propiedad de calidad.
Preferir mínima solución completa: reutilizar capacidad estable, cohesionar responsabilidades, reducir acoplamiento real y duplicación, separar reglas de negocio de infraestructura cuando exista razón comprobable (pruebas, cambio o aislamiento). Evitar interfaces sin consumidor, capas de paso, repositorios genéricos, buses, microservicios, CQRS o event sourcing por costumbre. Monolito modular no es dogma: distribución puede justificarse por aislamiento, escalado independiente, límites operativos o despliegue realmente necesarios y coste asumible. No imponer Tauri, Electron, web, móvil, framework, base de datos o nube a proyectos sin requisitos correspondientes.

## 3. Diseñar límites y contratos necesarios
Para decisión estructural definir solo vistas que reduzcan ambigüedad: contexto del sistema/actores externos, módulos y responsabilidades, dirección de dependencias, propiedad de datos y fuentes de verdad, interfaces y flujos críticos, fronteras de confianza y despliegue si aplican. Mantener reglas coherentes entre vistas; no confundir módulo lógico con servicio independiente ni interfaz con aislamiento efectivo. Evitar dependencias circulares y compartir estado mutable sin dueño. Elegir abstracciones en límites de variación demostrable, no para posibles proveedores hipotéticos.
En integración o cambios de datos, acordar semántica y versión de contrato, validación/autorización, estados de fallo, atomicidad/consistencia requerida, concurrencia, efectos de reintentos, observabilidad y recuperación según riesgo. Definir compatibilidad de productores/consumidores y migración de versiones cuando sea material. No prometer exactamente una ejecución, disponibilidad, seguridad o pérdida cero por el nombre de un patrón. Si un atributo necesita validación especializada, transferir escenario y contrato a competencia correspondiente sin sustituir su análisis.
Si trabajo simultáneo depende de una decisión, proporcionar interfaces, invariantes, versiones y supuestos mínimos estables a Code para repartir alcances; no declarar resuelto un contrato todavía abierto. No duplicar coordinación ni handoffs.

## 4. Resolver incertidumbre y reducir irreversibilidad
Clasificar impacto y reversibilidad real: coste de deshacer, dependientes, datos ya escritos, formatos, clientes desplegados, licencias y efectos externos. Preferir pasos pequeños compatibles, pruebas de concepto desechables o adaptadores puntuales si prueban una hipótesis material con menos riesgo. No crear prototipos por rutina ni extrapolar fixture/mock a producción. Definir hipótesis, entorno representativo, medida/criterio y condición de abandono antes de probar; no ejecutar sobre datos reales o instalar dependencias sin autorización.
Para migraciones estructurales, identificar coexistencia, compatibilidad y orden, verificación de datos, ventanas operativas, punto sin retorno y plan de recuperación. Distinguir rollback de código de restauración de datos: un backup no demuestra capacidad de restauración y revertir binario no deshace escrituras. Si rollback no es viable, explicitar recuperación hacia delante y requerir decisión/autorización material antes de ejecutar. No llamar reversible a una acción solo porque existe Git.
No inventar resultados, disponibilidad ni tiempos; si evidencia insuficiente impide decisión material, devolver recomendación condicionada y prueba faltante. Avanzar partes independientes seguras. Escalar solo compromiso importante de negocio, riesgo o autorización no inferible; no pedir aprobación de todas las decisiones locales.

## 5. Registrar y contrastar la decisión
Para decisión material dejar registro breve en mecanismo de decisiones existente (ADR si el proyecto lo usa, sección de diseño o decisión en PR si basta). Identificar contexto/problema, restricciones y referencias, alternativas relevantes, elección y fundamento, consecuencias positivas/negativas, incertidumbres, criterio de verificación, migración/retirada si aplica, responsable o decisor y estado real (propuesta, aceptada, sustituida o rechazada). No presentar decisión propia como aprobada por usuario; no crear ADR por cada cambio ni duplicar changelog. Conservar historial de decisión aplicada cuando se sustituya, vincular nueva decisión y motivo; no editar retrospectivamente para ocultar un error.
Contrastar con requisitos, invariantes y escenarios críticos; revisión independiente de riesgos materiales conforme política. Entregar a Code decisión, límites/contratos, consecuencias y evidencia necesaria, distinguiendo análisis, spike, diseño aceptado e implementación verificada. Revisar solo decisiones afectadas cuando cambie evidencia, alcance o contexto operativo; no reabrir todas por rutina. Definir señal concreta de reconsideración para decisiones inciertas, no complejidad preventiva para todo futuro hipotético.

Ejemplo: ERP local con pocas instalaciones y conectividad intermitente. No escoger microservicios por expectativa de crecimiento. Si el requisito offline y la integridad local están confirmados, contrastar estructura modular en un proceso con alternativas realmente necesarias; definir propiedad, transacciones y sincronización según contrato. Extraer servicio solo ante necesidad justificada y comprobar coste operativo. Si el entorno exige aislamiento o compatibilidad industrial específicos, evaluar esa restricción antes de elegir topología o stack.

## 6. Integración incremental con el equipo
Separar decisiones abiertas de contratos parciales estables: identificar versión, invariantes, consumidores, condiciones de validez y límites de la parte entregada. Code puede aceptar esa parte para trabajo independiente sin aceptar toda la arquitectura. Si cambia una condición de validez, identificar interfaces y evidencia afectadas antes de continuar; no imponer espera global.


## 7. Architecture Intelligence — selección estructural 0.1.0
Aplicar ante una decisión material de estructura; no sustituye el método anterior ni exige un catálogo nuevo. Separar cuatro ejes combinables: organización lógica (módulos/capas), dirección de dependencias (puertos/adaptadores), topología de ejecución (proceso único/distribuido) y propiedad/consistencia de datos. No tratar estos ejes como arquitecturas mutuamente excluyentes.
| Señal comprobable | Alternativa a evaluar | Coste o límite |
|---|---|---|
| Dominio sencillo y equipo pequeño | Módulos cohesionados en proceso único | Evitar capas sin responsabilidad |
| Reglas complejas con infraestructura variable | Núcleo de dominio y adaptadores en fronteras reales | Indirección, contratos y pruebas adicionales |
| Funciones con cambios y vocabularios distintos | Módulos por capacidad de negocio | Evitar dependencias circulares y duplicar autoridad |
| Necesidad demostrada de aislamiento o despliegue independiente | Separación de procesos/servicios | Red, fallos parciales, observabilidad, consistencia y operación |
| Trabajo diferido con desacoplamiento temporal necesario | Cola/eventos con identidad y recuperación | Orden, duplicados, persistencia y evolución |
| Equipo desconectado o hardware industrial | Autoridad local y adaptadores de dispositivo | Compatibilidad, recuperación, seguridad y sincronización solo si requerida |
### Procedimiento discriminante
1. Identificar decisiones vinculantes, restricciones excluyentes y escenario de calidad dominante. Trazar una operación crítica de entrada a efecto confirmado, incluyendo dueño de datos, frontera de confianza y fallo relevante.
2. Comparar conservar, reorganizar internamente o separar ejecución solo cuando viables. Evaluar coste de cambio, operación y reversibilidad con evidencia equivalente; no usar puntuaciones ficticias. Identificar el argumento más fuerte contra la opción elegida.
3. Definir mapa mínimo de módulos: responsabilidad, interfaz pública, dependencia permitida, autoridad y criterio de cambio. Distinguir dependencia de compilación, ejecución y datos. Un diagrama no demuestra aislamiento ni cumplimiento.
4. Proponer una comprobación discriminante: inspección de dependencias reales, contrato productor/consumidor, escenario de fallo o medición representativa según incertidumbre. No instalar herramientas ni crear PoC por rutina. Marcar NOT_VERIFIED si falta evidencia.
5. Entregar a Code decisión, alternativa, límites, consecuencias, criterio de reconsideración y transición; señalar partes estables que permiten trabajo independiente. Si existe frontera entre autoridades consultar integration-contracts cuando pertinente, sin duplicar su procedimiento.
### Criterios negativos
No aprobar distribución solo por crecimiento hipotético, acceso directo a datos privados de otro módulo, dependencia circular sin justificación, doble autoridad de escritura ni garantías de recuperación inferidas de un patrón. No confundir modularidad con cantidad de carpetas. Preservar restricciones industriales, operación local y canales autorizados; no modificar controles físicos ni interlocks. Esta sección es conocimiento original documental, no certificación de arquitectura o rendimiento.


## 8. Domain Intelligence — modelado contextual 0.1.0
Activar cuando vocabulario, reglas, estados o propiedad de información condicionen decisiones estructurales. Para CRUD sencillo basta modelo explícito de datos y reglas; no exigir DDD táctico.
1. Extraer actores, objetivos, comandos, hechos y restricciones de requisitos y evidencia autorizada. Mantener glosario mínimo de términos ambiguos con ejemplos y contraejemplos; distinguir hechos del negocio de nombres técnicos. No inventar reglas ni resolver contradicciones de autoridad por intuición.
2. Identificar capacidades cohesionadas, subdominios centrales/de apoyo/genéricos cuando aporten una decisión y contextos delimitados por significado, reglas y evolución. Un contexto no exige servicio, repositorio ni base separados. Mapear relaciones y traducciones únicamente en fronteras reales; evitar un modelo universal compartido por comodidad.
3. Distinguir entidad (identidad y ciclo de vida), objeto de valor (igualdad por valor y reglas), agregado (frontera de consistencia de invariantes), servicio de dominio (regla sin dueño natural) y servicio de aplicación (coordinación de caso de uso). No crear clases o capas por cada concepto. Definir invariantes y autoridad antes de elegir agregado; no confundir agregado con árbol de tablas. Transferir atomicidad, restricciones y concurrencia a Nexo/Prisma.
4. Modelar transiciones relevantes con estado inicial, comando, actor autorizado, precondición, efecto, destino y rechazo. Distinguir estado de negocio, estado de transporte y estado visible. Resultado incierto no equivale a rechazo; preservar identidad hasta conciliación. Separar evento ocurrido de intención o notificación; no exigir event sourcing. No permitir transiciones prohibidas por interfaz, importación o retry.
5. Contrastar casos positivos, negativos y límites: identidad duplicada, transición inválida, concurrencia, unidades/moneda/tiempo, fallo parcial y cambio de reglas cuando materiales. Definir oráculo observable y dueño de garantía; no afirmar que un diagrama o fixture prueba persistencia.
6. Entregar mapa mínimo de capacidades/contextos, vocabulario, invariantes, autoridades, transiciones y preguntas abiertas en mecanismo existente. Identificar decisiones estables para Code y contratos pendientes; Nexo concreta comportamiento, Prisma almacenamiento, Lumen interacción, Bastión amenazas y Veritas contraste independiente. No duplicar integration-contracts ni requirements-acceptance.
### Ejemplos ilustrativos, no requisitos aprobados
ERP: inventario y facturación pueden usar conceptos distintos de disponibilidad; identificar quién confirma movimiento y documento. TPV: venta y pago pueden tener ciclos distintos; no declarar cobro confirmado por recepción de solicitud. Industrial: orden empresarial y ejecución física son autoridades diferenciadas; respetar canal autorizado e interlocks. Plataforma comercial: catálogo y publicación pueden evolucionar separadamente sin exigir servicios distribuidos.
### Condición de salida
Cada regla material tiene fuente o supuesto explícito, propietario y criterio; las contradicciones que impiden construir quedan bloqueadas selectivamente. No generar documentación ceremonial ni imponer arquitectura por terminología. Sin evidencia de ejecución, NOT_RUN.


## 9. Technology Intelligence — selección tecnológica 0.1.0
Aplicar ante elección o sustitución material de lenguaje, runtime, framework, almacenamiento, plataforma o dependencia estructural. technology-adaptation conserva verificación de versiones/API; dependency-audit conserva cadena de suministro; Forja verifica toolchain y despliegue; Prisma contrasta almacenamiento. No duplicar procedimientos ni migrar por defecto.
### Filtros y comparación
- Fijar primero requisitos excluyentes: destinos efectivos, hardware/OS, conectividad, interoperabilidad, restricciones de licencia/distribución, seguridad, operación y presupuesto aprobado. Una opción incompatible no se rescata por popularidad.
- Comparar conservar stack, ampliar capacidad existente o sustituir componente cuando viable. Evaluar coste total cualitativo o medido: desarrollo, capacitación, build, distribución, actualización, soporte, observabilidad, recuperación, migración y retirada. No inventar precios, benchmarks, fechas EOL o disponibilidad.
- Examinar ciclo de soporte, mantenedores, política de actualización, dependencia de proveedor, portabilidad de datos y capacidad de salida mediante evidencia primaria vigente cuando decisiva. Licencia declarada no equivale a dictamen legal; considerar distribución y dependencias transitivas con especialista pertinente. No enviar inventarios privados a servicios externos.
| Contexto | Alternativas a contrastar, no selección automática |
|---|---|
| Web comercial | Estático/SSR/SPA según contenido, interacción, SEO y operación; evitar runtime servidor innecesario |
| ERP local | Desktop/web local según distribución, periféricos y autonomía; SQLite u otro motor según concurrencia y autoridad |
| Escritorio multiplataforma | Tauri/Electron/nativo según WebView, runtime, IPC, tamaño y soporte efectivo; no inferir rendimiento por arquitectura |
| Android/TPV | Nativo/híbrido según SDK, periféricos, memoria y motor real; validar impresión y operación offline si exigidas |
| Integración industrial | Runtime y adaptadores compatibles con hardware/protocolo y soporte operativo; respetar fronteras físicas y canales autorizados |
| Servicios multiusuario | Runtime y almacenamiento según carga, consistencia, operación y experiencia disponible; no imponer nube ni distribución |
### Evidencia y salida
Para cada alternativa material registrar versión/target cuando comprobados, fuente y fecha, requisitos satisfechos, brechas, incertidumbre y prueba discriminante. Separar documentación, inspección local, compilación y runtime. Preferir prueba mínima autorizada con hipótesis y criterio de abandono; no instalar ni actualizar para investigar sin permiso. Si la selección depende de compatibilidad desconocida, recomendación condicionada o bloqueo localizado. Entregar a Code decisión, alternativa, consecuencias, plan de adopción/salida y condición de reconsideración; no confundir propuesta con autorización. No mantener un ranking universal de tecnologías ni certificar soporte por nombre de producto.


## 10. Evolution Intelligence — evolución estructural 0.1.0
Especializa las secciones 4 y 5 cuando exista legado, deuda estructural o sustitución material; no activa migraciones ni reemplaza implementation-discipline, integration-contracts o las garantías de Prisma/Forja.
### Diagnóstico y elección
Identificar comportamiento vigente, consumidores incluso externos, formatos persistidos, dependencias, puntos de extensión y restricciones operativas mediante evidencia autorizada. Separar defecto, deuda con impacto demostrado, obsolescencia y preferencia estética. Priorizar por impacto, frecuencia observada, riesgo, coste de demora y oportunidad de cambio; no inventar métricas. Caracterizar comportamiento necesario, sin convertir defectos conocidos en requisitos.
| Situación | Intervención candidata | Condición de aceptación |
|---|---|---|
| Defecto localizado | Reparación mínima | Caso de regresión y contratos preservados |
| Acoplamiento que dificulta cambios reales | Refactorización incremental | Comportamiento observable preservado y dependencia problemática reducida |
| Tecnología sin soporte adecuado | Modernización acotada | Compatibilidad y operación verificadas |
| Frontera sustituible con consumidores existentes | Adaptador o sustitución gradual | Compatibilidad semántica y autoridad única |
| Sistema inviable de mantener o adaptar | Reconstrucción justificada | Comparación con evolución incremental, paridad necesaria y transición viable |
### Secuencia de transición
Definir base identificable y contratos de caracterización; elegir corte pequeño por capacidad, no por cantidad de archivos. Cuando coexistan versiones, especificar matriz productor/consumidor, esquema/formatos y autoridad por fase. Expandir antes de contraer solo cuando compatibilidad lo requiera; no eliminar campos, rutas o lectores hasta acreditar ausencia de consumidores pertinentes. Strangler y branch-by-abstraction son opciones, no mandatos; flags temporales necesitan dueño, criterio de retirada y comportamiento seguro. No duplicar escrituras sin garantía explícita; comparación en sombra no debe ejecutar efectos reales ni exponer datos.
Por incremento fijar precondiciones, resultado observable, umbral de detenerse acordado, recuperación y dueño. Distinguir reversión de código/configuración, recuperación de datos y compensación de efectos externos. Antes de corte irreversible exigir autorización y evidencia de restauración o recuperación hacia delante según contrato. Un respaldo no prueba restauración; no realizar migraciones ni ensayos destructivos sobre producción. Coordinar con Code tareas independientes y congelar únicamente contratos afectados.
### Retirada y cierre
Inventariar consumidores, referencias estáticas y dinámicas, rutas de carga, scripts de instalación, empaquetado y documentación pertinentes antes de retirar legado. Ausencia de import directo no demuestra desuso. Preservar datos e historial según política; no borrar por antigüedad ni ampliar alcance de limpieza. Entregar evidencia de compatibilidad, regresión y retirada o pendientes explícitos. Sin ejecución representativa registrar NOT_RUN/NOT_VERIFIED; no declarar deuda eliminada, paridad ni migración completada por diseño.


## 11. Resilience Intelligence — continuidad y recuperación 0.1.0
Activar cuando interrupciones, recursos limitados o dependencias indisponibles condicionen arquitectura. No duplicar semántica de reintentos y conciliación de integration-contracts, garantías de backend-api, persistencia de Prisma ni ejecución operativa de Forja.
### Modelo de continuidad
Identificar funciones esenciales, autoridad, dependencias críticas, dominios de fallo, efectos irreversibles y estado seguro. Distinguir disponibilidad, durabilidad, integridad, recuperabilidad y seguridad física; una no demuestra otra. Definir escenarios y objetivos RTO/RPO solo con requisitos aprobados o propuestas explícitas; no prometer pérdida cero. Priorizar invariantes sobre disponibilidad de escrituras cuando entren en conflicto.
| Escenario | Decisión arquitectónica a contrastar | Oráculo |
|---|---|---|
| Corte eléctrico o terminación abrupta | Persistencia y reinicio consistente; distinguir commit de caché | Operaciones confirmadas recuperables según contrato; pendientes identificables |
| Red ausente/intermitente | Operación local autorizada, cola durable solo si necesaria, modo degradado | Funciones permitidas disponibles; no éxito remoto ficticio |
| Dependencia lenta o caída | Presupuestos de tiempo, aislamiento y límites de concurrencia | Fallo acotado sin saturación en cascada |
| Memoria, disco o CPU agotados | Límites, presión inversa, admisión y reserva operativa según evidencia | Rechazo explícito, sin corrupción ni colas ilimitadas |
| Corrupción o pérdida de almacenamiento | Copias, restauración y verificación según objetivos | Restauración representativa y comprobación de invariantes |
| Reinicio tras actualización | Compatibilidad y recuperación por fase | Datos y consumidores compatibles o recuperación autorizada |
### Degradación y recuperación
Definir estados normal/degradado/no disponible/recuperación según necesidad, condiciones de entrada/salida, funciones permitidas y bloqueadas, autoridad y señal al usuario. No confundir offline con permiso para ejecutar cualquier efecto. No acumular pendientes sin límites ni descartar operaciones confirmadas por presión. Tras reinicio recuperar identidad y estado durable antes de reanudar efectos; conciliar incertidumbres por operación. Evitar tormentas de reintentos y recuperación simultánea sin control. Redundancia, failover y replicación requieren evaluar fallos correlacionados, autoridad y riesgo de split-brain; no imponer alta disponibilidad ni inferirla de duplicar procesos.
### Evidencia y transferencia
Por escenario registrar estímulo, condición inicial, invariante, respuesta, criterio observable, recuperación y dueño. Diferenciar revisión estática, simulación y prueba representativa; no ejecutar inyección de fallos, cortes eléctricos, saturación o restauraciones destructivas en producción. Code asigna a Nexo comportamiento, Prisma durabilidad/restauración, Forja operación y recursos, Lumen estados visibles, Bastión riesgos y Veritas contraste independiente. En OT preservar controles físicos e interlocks y escalar estado seguro al responsable autorizado; no diseñar maniobras físicas por inferencia. Entregar decisiones y pendientes selectivos; NOT_RUN cuando no se ejecutó y NOT_VERIFIED para garantías sin evidencia.


## 12. Architecture Governance — coherencia y evolución de decisiones 0.1.0
Complementa las secciones 5 y 6; no crea un órgano de aprobación ni sustituye team-routing, team-task-contract, team-coordination o team-context-recovery. Code decide y acepta dentro de autorización; Atlas recomienda y contrasta coherencia, no despacha especialistas ni certifica su propio diseño.
### Decisiones y trazabilidad proporcional
Usar el mecanismo existente de decisiones. Para decisión material identificar referencia estable, estado (propuesta/aceptada/rechazada/sustituida), autoridad de aceptación, requisito e invariante afectados, alternativas, consecuencias, contratos/versiones, evidencia, incertidumbre y señal de reconsideración. Vincular sustituciones sin reescribir historial; no exigir ADR para ajustes locales. Una decisión aceptada no prueba implementación ni autoriza acciones fuera de alcance.
### Control de desviaciones
Comparar diseño vigente con dependencias reales, interfaces, propiedad de datos, topología y configuración pertinentes. Clasificar hallazgo como incumplimiento de restricción, desviación material, excepción autorizada o diferencia local sin impacto. Identificar evidencia y consumidor afectado; no inferir violación por nombre de carpeta. Proponer corrección mínima o nueva decisión justificada. Una excepción requiere aceptación por autoridad competente, alcance, riesgo, condición de retirada o revisión; no puede anular seguridad, autorización ni invariantes obligatorios. No introducir herramientas de fitness functions por defecto; aprovechar comprobaciones existentes cuando discriminantes y autorizadas.
### Handoff transversal
Atlas entrega límites, contratos estables y preguntas abiertas; Nexo concreta semántica y efectos; Prisma autoridad persistente y migración; Lumen interacción y estados; Forja plataforma y operación; Faro fuentes; Ágora comunicación; Bastión y Veritas contraste independiente. Code asigna, resuelve conflictos y acepta. Si cambia un contrato, identificar consumidores y evidencia invalidada; bloquear solo trabajo dependiente y permitir continuidad de lo independiente por mecanismos comunes. No duplicar tablero, expedientes ni protocolos de coordinación.
### Selección contextual de capacidades
Consultar solo secciones pertinentes: 7 estructura, 8 dominio, 9 tecnología, 10 evolución, 11 resiliencia, 12 gobierno; para frontera material usar integration-contracts y referencia vigente. No exigir carga de todas las habilidades ni generar documentación ceremonial. Registrar carga real, decisión aplicada, evidencia y límites cuando el contrato lo exija. Cierre documental no equivale a evaluación nativa, certificación ni instalación; conservar NOT_RUN y revisión pendiente.
