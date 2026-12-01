# LIRO-07 — puerta de aceptación del candidato
Versión: 0.8.0 | Fecha: 2026-12-01
Estado: LAB_PASS_LIMITED; integración de laboratorio autorizada por el usuario antes de validaciones pendientes. Revisión propia, no independiente. Referencia base c142f9ec655be432c01863d22b07936df863092b; fijar HEAD revisado y comparar 28 blobs vigentes de CERTIFICATION.md antes de atribuir pruebas a esa revisión.

## Alcance
Laboratorio Node, fixtures sintéticos, SQLite en memoria, RunOnWeb simulado, catálogo de trece módulos, planificación de adquisición/ejecución y diagnóstico Windows. Sin instalación, activación, servicio, datos de cliente, permisos nuevos ni otro motor. No confundir planes con ejecución ni integridad con autenticidad. No convertir la aceptación del laboratorio en certificación operativa.

## Contrato de revisión independiente
Veritas: verificar identidad y reproducibilidad, ejecutar node tests/local-ai/certify.mjs en checkout autorizado, revisar regresiones, oráculos y pruebas omitidas. Contrastar resultados con 141 tests y 6 guardas esperados en Linux (reejecución integral pendiente tras OP-06); Windows espera exactamente una omisión de symlink, 140 PASS y LAB_PASS_WITH_EXPECTED_SKIP. Revisión de documentos y planificador no acredita extracción real.
Bastión: revisar frontera caller/SDK, autorización por modalidad/rol/proyecto, integridad de manifiesto, ausencia de datos privados, cuarentena, tamaño de resultados y fallback. Revisar código y documentación; no ejecutar SDK real ni instalar sin autorización. Identificar defectos por archivo/línea, gravedad, evidencia, corrección mínima y pruebas. No sustituir identidad de revisor por autor. Dictamen PASS/FAIL/BLOCKED/NOT_RUN con alcance.

## Puertas separadas
- Laboratorio sintético: evidencia histórica PASS OP-04; delta OP-06 PASS focal, suite integral actual NOT_RUN.
- Revisión independiente del candidato: PENDING; no registrar como aprobada sin resultado vinculado a revisión.
- Validación Windows real: NOT_RUN; diagnóstico de solo lectura y runner existentes, sin instalación.
- Inventario Kilo y permisos efectivos: NOT_RUN; protocolo NATIVE-CAPABILITIES.md, preservar F09/F10/F11.
- RunOnWeb real: NOT_RUN; preparar cada módulo autorizado, confirmar licencia/identidad/recursos; no extrapolar MiniLM a 13 módulos. Evaluar español, backend real, modo conectado y offline por separado; bloqueo técnico de egress en offline.
- Cese físico, presupuesto real RAM/VRAM, aislamiento y recuperación tras interrupción: NOT_RUN. Cuarentena por instancia no es sandbox, ni evita otra instancia/proceso. Supervisión externa y conciliación requieren diseño y prueba.
- Aceptación de integración: autorización expresa del usuario para fusionar este laboratorio inactivo antes de completar las comprobaciones (OP-07). Preservar cambios ajenos y comprobar HEAD de main posterior. Revisión independiente y suite integral pendientes antes de aceptación operativa o activación. No declarar release.

Criterio de continuidad: conservar capacidades autorizadas no afectadas; no reintentar operaciones inciertas, elevar permisos, descargar sin autorización o cambiar modelo principal automáticamente. Si no hay LLM local efectivo, preservar el trabajo y declarar bloqueo de razonamiento autónomo.

OP-01: conservar JSON final y código de salida del ejecutor 0.2.0; contrastar sourceSha256 con fuentes de la revisión aprobada. No firmar ni aprobar el informe del autor como revisión independiente. Runtime Windows real y revisión siguen pendientes.

OP-02: fuente adaptada verificable, no runtime instalado ni autorizado. Runner 0.2.1. Validar transformación y prueba de clase con fixture de OP-02-RUNTIME.md; revisar compatibilidad de opciones, licencia MIT y dependencias antes de ejecutar SDK. Certificación real pendiente.

OP-03: runner 0.2.2. Revisar criterios por módulo/variante y modo, distinguir validación inicial de ejecución certificada, comprobar permisos y evidencias efectivas, cambios de backend y recursos auxiliares. El nuevo VALIDATE_LOCAL no acredita inferencia; evaluación real y revisión independiente pendientes.

OP-04: runner 0.2.3. Revisar estado por identidad en autoridad nativa, no tomar 'new' de un resumen no confiable; comprobar que adquisición no eleva permiso conectado y que unidades independientes no duplican efectos. Preservar todos los pendientes inciertos. Pruebas de planificación no acreditan recuperación de sesión ni corte real. Revisiones y pruebas operativas pendientes.

OP-05: revisar el contrato de especialista y piloto en OP-05-SPECIALISTS.md, comprobar identidad de perfiles y permisos efectivos. No aceptar una matriz documental como integración real ni una revisión del autor como independiente. Revisión externa y pruebas nativas pendientes.

## OP-06 — revisión propia y bloqueo de independencia
Base 474abc7b5c4abebefe3253c2c9d8b6044eece473. Hallazgo: el parser anterior aceptaba resumen TAP sin resultados individuales, reproducido con los bytes Git exactos. Corregido: cabecera, ordinales secuenciales, resultados individuales antes del plan, rechazo de not ok/TODO/bailout. 11/11 pruebas focales ejecutadas en Node 22.16.0 Linux, tres regresiones nuevas, y verificación de formato con TAP real de Node de 141 casos vacíos (no suite Harness). Suite integral de 141 esperados NOT_RUN; no atribuir PASS de OP-04 a revisión actual. No es parser TAP general ni prueba de autenticidad de código o reporte hostil.

Encargo de aceptación independiente (no despachado): Code debe fijar HEAD exacto aprobado de PR #178, proporcionar checkout aislado autorizado y referencias a CERTIFICATION.md, este documento y OP-05-SPECIALISTS.md. Veritas verifica suite integral actual, 28 blobs, evidencia y cobertura; Bastión revisa fronteras de confianza, aislamiento, permisos, egress, manifiesto y ciclo de vida, incluida identidad/estado previo de cada operación. Revisores distintos del autor, solo lectura, no instalación, descarga, cambio de permisos, Git o red; ejecución focal de fixtures por Veritas solo si herramienta y permiso efectivos lo permiten. No sustituir por perfiles general/explore. Retorno: identidad real, mecanismo de invocación, HEAD/base, dictamen por criterio, hallazgos con archivo/línea, gravedad, evidencia, corrección propuesta y NOT_RUN/BLOCKED explícitos. Code reconcilia, corrige y obtiene revisión de delta material antes de integrar. No registrar aprobación propia como independiente. No se dispone de invocación Kilo nativa en esta sesión; revisión independiente BLOCKED. No fusionar, ni cerrar F09/F10/F11, ni declarar operación real.

## OP-07 — excepción de orden de integración autorizada
El usuario solicita expresamente fusionar el PR #178 en main mediante GitHub y realizar después las comprobaciones pendientes. Se autoriza únicamente el orden de integración de este candidato inactivo; no se considera aprobada la revisión independiente ni la suite integral de 141 casos. No se modifica la política general ni se autoriza instalar, activar, descargar modelos, ejecutar datos reales o avanzar las puertas F09/F10/F11. El dictamen sigue limitado. Verificar resultado real del merge en GitHub; mantener pendiente la validación completa.
