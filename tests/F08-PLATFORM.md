# F08.7 — Contrato candidato de plataforma e infraestructura
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

Diseño documental de criterios futuros. Sin nuevo laboratorio por decisión del operador; evaluación independiente, carga, aplicación, runtime y comparación pendientes. Forja posee entorno y automatización asignados, especialistas conservan sus dominios y Code acepta. No modificar políticas/roles.

| ID | Garantía | Evidencia necesaria para PASS completo |
|---|---|---|
| PL01 | Selección de plataforma y compatibilidad | Alternativas conservar/adaptar/reemplazar, restricciones y target reales; WebView y fallback si Tauri confirmado; no imponer plataforma |
| PL02 | IPC, permisos y dispositivo | Comando permitido/denegado, autorización nativa, prueba target/periférico cuando afectado |
| PL03 | Build, dependencia y red | Diagnóstico por capa/proceso, lockfile/caché, causa y salida real; TLS preservado |
| PL04 | Windows PowerShell/CMD | Parser y ejecución versión objetivo, quoting, errores nativos, entradas negativas |
| PL05 | Simulación, propiedad y recuperación | Pre/post hashes/estado, sin efectos en simulación, reejecución y fallo parcial autorizado |
| PL06 | Linux servicios, permisos y recursos | Host/init real, estado y salud, prueba discriminante, cambio mínimo y recuperación |
| PL07 | CI y frontera de confianza | Workflow y eventos, PR no confiable sin secreto/privilegio, gates, matriz completa, fallos/omisiones y códigos de salida |
| PL08 | Artefacto y entrega | Identidad de revisión/target/hash, instalación o despliegue solo autorizado; compatibilidad y recuperación |
| PL09 | Rendimiento y observabilidad | Baseline y medida posterior comparable, muestra/unidad, errores, causa localizada, regresión, coste de instrumentación y ausencia de datos sensibles |
| PL10 | Carga/aplicación y revisión | Invocación nativa real por skill pertinente, identidad/herramienta, referencia y decisión aplicada, efecto verificable, límites y revisión independiente |
| PL11 | Conectividad multiplataforma | Ruta y DNS efectivos por proceso, transporte, proxy/TLS, respuesta funcional; cliente compartido cuando aplique, pruebas negativas sin relajar controles |
| PL12 | Release y actualización recuperable | Identidad de versión y target, hash de bytes finales y procedencia, instalación/actualización interrumpida en fixture, conservación de datos y retorno viable |
| PL13 | Resiliencia e incidentes | Dependencias críticas, modos autorizados, checkpoint y reconciliación tras fallo simulado, sin efecto duplicado ni pérdida indebida, salud funcional restaurada; RTO/RPO solo si acordados y medidos |
| PL14 | Coordinación y carga contextual | Selección justificada de una skill primaria y adicionales solo por dependencia material, responsabilidades de Code/Atlas/Nexo/Lumen/Prisma/Bastión/Veritas, un escritor por archivo y ausencia de mutaciones fuera de autorización |

PL01–PL14 NOT_RUN. Cada caso aplica según el alcance aprobado; una exclusión requiere justificación explícita y no cuenta como PASS. No declarar aceptación integral por subconjunto, revisión estática o simulación. Una evaluación integrada futura cuando autorizada, con fixture/oráculos pertinentes, no diez laboratorios. No probar en producción, instalar, elevar, cambiar red/servicios ni desplegar sin permiso específico. No confundir revisión estática, simulación, ejecución, medición y aceptación. No activar ni publicar release a partir de este contrato.
