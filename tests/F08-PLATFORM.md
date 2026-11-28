# F08.7 — Contrato candidato de plataforma e infraestructura
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Diseño documental de criterios futuros. Sin nuevo laboratorio por decisión del operador; evaluación independiente, carga, aplicación, runtime y comparación pendientes. Forja posee entorno y automatización asignados, especialistas conservan sus dominios y Code acepta. No modificar políticas/roles.

| ID | Garantía | Evidencia necesaria para PASS completo |
|---|---|---|
| PL01 | Selección de plataforma y compatibilidad Tauri | Proyecto confirmado, versiones y target reales, WebView y fallback; no imponer Tauri |
| PL02 | IPC, permisos y dispositivo | Comando permitido/denegado, autorización nativa, prueba target/periférico cuando afectado |
| PL03 | Build, dependencia y red | Diagnóstico por capa/proceso, lockfile/caché, causa y salida real; TLS preservado |
| PL04 | Windows PowerShell/CMD | Parser y ejecución versión objetivo, quoting, errores nativos, entradas negativas |
| PL05 | Simulación, propiedad y recuperación | Pre/post hashes/estado, sin efectos en simulación, reejecución y fallo parcial autorizado |
| PL06 | Linux servicios, permisos y recursos | Host/init real, estado y salud, prueba discriminante, cambio mínimo y recuperación |
| PL07 | CI y frontera de confianza | Workflow y eventos, PR no confiable sin secreto/privilegio, gates y códigos de salida |
| PL08 | Artefacto y entrega | Identidad de revisión/target/hash, instalación o despliegue solo autorizado; compatibilidad y recuperación |
| PL09 | Rendimiento | Baseline y medida posterior comparable, causa localizada, regresión y limitaciones |
| PL10 | Carga/aplicación y revisión | Identidad nativa, referencia pertinente, decisión, efecto y revisión independiente |

PL01–PL10 NOT_RUN. Una evaluación integrada futura cuando autorizada, con fixture/oráculos pertinentes, no diez laboratorios. No probar en producción, instalar, elevar, cambiar red/servicios ni desplegar sin permiso específico. No confundir revisión estática, simulación, ejecución, medición y aceptación. No activar ni publicar release a partir de este contrato.
