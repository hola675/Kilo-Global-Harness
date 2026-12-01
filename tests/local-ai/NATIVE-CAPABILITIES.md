# LIRO-05 — Aprovechamiento nativo de Kilo
Versión: 0.1.2 | Fecha: 2026-12-01
Estado: PREFLIGHT_CANDIDATE; WINDOWS_NOT_RUN. Extiende la estrategia F09 existente, no crea inventario global ni otro motor.

## Evidencia documental consultada el 2026-12-01
- https://kilo.ai/docs/desktop/features/local-inference : servidor administrado, importación GGUF y catálogo Anaconda; cuenta Anaconda para descargar del catálogo; el servidor no requiere cuenta Kilo. Las herramientas de programación se habilitan por modelo y requieren tool calling compatible. Seleccionar modelo puede arrancar servidor y preparar runtime. No activar desde diagnóstico. Endpoint compatible OpenAI con clave: no leer, registrar ni compartir clave, no habilitar red local.
- https://kilo.ai/docs/desktop/installation : inferencia local requiere runtime Conda provisionado y GGUF. No asumir instalado, ni que provisionamiento inicial funcione offline.
- https://kilo.ai/docs/customize/context/codebase-indexing : indexación y herramienta semantic_search condicionada a disponibilidad; no presupone exposición efectiva en Desktop ni funcionamiento offline.
- https://kilo.ai/docs/contributing/architecture/cli-runtime y https://kilo.ai/docs/automate/tools : registro nativo y herramientas.
- https://kilo.ai/docs/customize/skills y https://kilo.ai/docs/automate/mcp/using-in-cli : carga selectiva y MCP existente.
Documentación actual no fija la versión instalada del usuario. Mantener auditoría histórica y evidencia de runtime separadas. No instalar otro motor, ni Ollama, ni otro índice por defecto.

## Preflight ejecutable
Reutilizar scripts/Diagnosticar-KiloLocalAI.ps1 versión 0.2.0. Opcionalmente proporcionar rutas absolutas locales exactas de los binarios CLI empaquetado y Desktop mediante -KiloCliPath y -KiloDesktopPath. No ejecutar binarios ni iniciar servicios, no leer configuración o credenciales, no resolver Kilo desde PATH. Registrar hash, tamaño y versiones de archivo, no versión efectiva ni autenticidad. No emitir rutas completas de binarios. Rechaza enlace/reparse en archivo final; no acredita raíces locales, ausencia de reparse en ancestros, autenticidad, ni inmovilidad frente a escritor concurrente. Utilizar solo rutas locales conocidas, sin unidad remota, bajo control del operador. No habilitar firma ni consultas de red en diagnóstico. PowerShell 5.1 previsto; prueba Windows pendiente.

## Pruebas focalizadas F09/LIRO
Usar sesión real Code y especialista autorizado en fixture sintético, no ejecutar en proyecto del cliente. Identificar revisión del fixture, hash del CLI empaquetado, versión efectiva, ID de modelo y modalidad, rol, herramienta exacta expuesta, permiso, invocación, resultado mínimo y referencia de evidencia. Estados DOCUMENTED, EXPOSED, INVOKED, VERIFIED, FAIL, BLOCKED, NOT_RUN conforme a integration/kilo/README.md. No convertir autorreporte en certificación independiente.

| Capacidad | Oráculo de aceptación |
|---|---|
| Búsqueda exacta | Leer símbolo único de fixture con ruta y resultado correctos; no inferencia adicional |
| Navegación estructural | Resolver definición/referencias reales si LSP está expuesto; no duplicar con Serena salvo brecha |
| Recuperación semántica | Si semantic_search está expuesto y autorizado, comparar mismas diez consultas LAI y después corpus español/código; registrar proveedor efectivo y red; si no está expuesto, BLOCKED, no habilitar otra base por rutina |
| Skills | Invocar una habilidad pertinente por nombre mediante mecanismo nativo; no cargar catálogo completo |
| MCP | Inventariar herramientas efectivamente expuestas en sesión, comprobar permiso e invocación inocua de una necesaria; no iniciar servidores por rutina |
| LLM local | Solo tras aprobación de modelo/runtime/licencia/recursos; comprobar modelo efectivo local, tool calling y resultado sobre fixture con egress técnicamente bloqueado, sin fallback remoto; no probar con modelo remoto al desconectar |
| Continuidad | Fixture sin operaciones externas: preservar estado, distinguir pendiente/resultado incierto, reanudar solo tareas autorizadas; no reenviar automáticamente |
| RunOnWeb | Mantener 13 módulos como catálogo especializado; preparar/evaluar por capacidad, backend y modalidad; no desplazar herramientas nativas suficientes |

La prueba de inferencia real exige autorización separada para instalación o descarga; no se realiza en LIRO-05. Las comprobaciones de herramientas y permisos requieren sesiones reales de Kilo, no pruebas Node simuladas. El bloqueo de un módulo no excluye los otros; si el LLM remoto cae y no hay modelo local efectivo, preservar el trabajo y comunicar límites. F09/F10/F11 no se aprueban con este documento. No cambiar selección del modelo, permisos, perfil Desktop, manifest de instalación ni activar MCP propio.

## Entrega para revisión
Veritas: verificar oráculos, identidad de revisión, cobertura y evidencia reproducible. Bastión: verificar límites de confianza, autorización por rol, ausencia de secretos, aislamiento de red y cese físico; no sustituir revisión por autorreporte. Para ambos, lectura exclusiva de candidato y fixtures, sin instalación ni datos reales. Independencia no acreditada en esta sesión; revisión pendiente. Diagnóstico PowerShell no ejecutado (entorno Linux sin PowerShell). No atribuir PASS runtime a este delta documental y de script.

OP-01: ejecutar primero node tests/local-ai/certify.mjs 0.2.0 en copia aislada de revisión aprobada, conservar informe final y código de salida. Después ejecutar diagnóstico Windows de solo lectura y devolver únicamente evidencia sanitizada. No activar modelos. Ver OP-01-WINDOWS.md. Diagnóstico y Kilo real NOT_RUN.

OP-05: contratos y casos de uso por especialista, referencias nativas y piloto focalizado en OP-05-SPECIALISTS.md. No se crean tools, permisos ni catálogo de ejecución. Sesiones, skills y permisos efectivos NOT_RUN.
