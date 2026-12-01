# OP-01 — prueba operativa Windows
Versión: 0.1.4 | Fecha: 2026-12-01
Estado: READY_FOR_OPERATOR; WINDOWS_NOT_RUN. No requiere instalar SDK, pesos, Conda ni Ollama.

## Procedimiento
Usar copia aislada de la revisión del candidato publicada y revisada por operador; no cambiar rama activa ni modificar instalación. Git archive de tests/local-ai y scripts/Diagnosticar-KiloLocalAI.ps1 en directorio temporal único conserva blobs en condiciones normales; comprobar hashes de informe contra CERTIFICATION.md y Git. No reutilizar directorio de otro laboratorio ni borrar trabajo ajeno. Node 22.16.0 fue probado en Linux, la versión Windows real debe registrarse. Se requiere node:sqlite disponible; no instalar automáticamente si falta.
Ejecutar desde raíz de la copia: node tests/local-ai/certify.mjs. Registrar código de salida, TAP y JSON final. En Windows se esperan 141 tests totales, 140 PASS y una omisión concreta de enlace simbólico; cualquier otra omisión, error, cancelación, TODO o cantidad distinta bloquea. En Linux se esperan 141/141; reejecución integral actual NOT_RUN. No interpretar LAB_PASS_WITH_EXPECTED_SKIP como certificación plena. La prueba de enlace duro sigue obligatoria. SHA256 de fuentes en informe permite contraste externo; los hashes antes/después no prueban autenticidad ni protección frente a mutación concurrente. El informe no está firmado.
Ejecutar powershell.exe -NoProfile -File scripts/Diagnosticar-KiloLocalAI.ps1 con parámetros de rutas locales verificadas por operador si desea incluir identidad CLI/Desktop. No cambiar políticas de ejecución, permisos o configuración; si no está autorizado, BLOCKED. No enviar paths completos, credenciales ni datos de proyecto. No se ejecutan Kilo, modelos ni pruebas de red. La evidencia de hardware/identidad no prueba Local Model Server, herramientas ni permisos efectivos. Registrar todo lo demás NOT_RUN hasta validación separada.

## Integración
No hay acceso al Windows del operador en esta sesión; las pruebas sintéticas de interpretación de TAP Windows no son ejecución Windows. PR #178 preparado para revisión, no fusionar hasta revisión independiente aplicable según AGENTS.md. Si se requiere CI alojada, evaluar por separado permisos y dependencias; no crear workflow ni servicio permanente en este delta. La prioridad es obtener evidencia real de Windows/Kilo y revisión, no ampliar indefinidamente el laboratorio.

OP-02: ejecutor 0.2.1, preparación de fuente no ejecuta SDK ni descarga. Véase OP-02-RUNTIME.md.

OP-03: ejecutor 0.2.2. Auditoría documental y pruebas de planificación; ninguna prueba de inferencia real ni de hardware se atribuye al runner.

OP-04: ejecutor 0.2.3; escenarios de pérdida/recuperación de conexión simulados en planificación, no prueba de red, Kilo ni interrupción eléctrica real.

OP-06: validador 0.1.4 exige resultados individuales TAP completos además del resumen. Suite focal Linux PASS; Windows real e integral de revisión actual NOT_RUN.
