# F09.1 — Inventario y priorización de capacidades
Versión del archivo: 0.5.1 | Última modificación: 2026-12-05

Estado: F09_2_HOST_EXPOSURE_REPORTED_LIMITED / F09_3_A_PASS_REPORTED_LIMITED / F09_3_B_PLAYWRIGHT_LOCAL_PASS_REPORTED_LIMITED. Dependencias F02 y F05 cerradas en alcance limitado; preparación en paralelo con F08 sin modificar su candidato fijo, 45 skills, perfiles, permisos ni expansionHold. No es inventario de herramientas instaladas, autorización de conexión, instalación o promoción. F09 conserva pruebas reales pendientes. Base del Harness: 61b5682a6078106a7f77ff2817eac97115da982c.

## 1. Necesidad y orden
La propuesta [local-development-testing](../../docs/proposals/local-development-testing/EVALUATION.md) aporta el ciclo de vida DEV/TEST. F09 acredita herramientas que permiten ejecutarlo; no implementa bases de datos del producto ni sustituye runners, configuración de proyecto, skill de descubrimiento o pruebas. F10 solo decide MCP propio tras F07/F09/F11. Separar capacidad semántica, herramienta, conexión, exposición, autorización e invocación con efecto. Reutilizar primero nativo suficiente y capacidades ya comprobadas; no instalar por popularidad.

Base de fuente, no equivalencia de runtime: Desktop 1.0.0, [docs/agent-tools.md fijado](https://github.com/Kilo-Org/kilo-desktop/blob/0e86bc8c350b5ee2009bbb8d4722c955355bbe10/docs/agent-tools.md); CLI 7.8.27, [registro de herramientas fijado](https://github.com/Kilo-Org/kilocode/blob/03a6f07d053cd7e6aa88fa1e258e93510335259f/packages/opencode/src/tool/registry.ts). Reusar [auditoría previa](../../docs/AUDITORIA-CODIGO-KILO-DESKTOP.md) y [contrato Kilo](../kilo/README.md). La guía pública actual [MCP en Kilo](https://kilo.ai/docs/automate/mcp/using-in-kilo-code), [CLI](https://kilo.ai/docs/automate/mcp/using-in-cli) y [tools](https://kilo.ai/docs/automate/tools) describe transportes local/remoto, permisos por herramienta y capacidades de navegador en algunos clientes; no trasplantar configuración de otra versión/cliente al Desktop auditado. Se revisó extracto de las guías, no toda su implementación. El gateway Desktop usa nombres desktop_* y contexto de chat; no reutilizar autenticación interna, acceder a endpoints privados o sustituir mecanismo soportado. Plugins Desktop y del motor no son intercambiables.

## 2. Matriz de entrada (propuesta, no instalación)

| ID | Capacidad | Primera opción | Candidato solo por brecha | Riesgo / evidencia requerida |
|---|---|---|---|---|
| C01 | Lectura, búsqueda, edición, shell, pruebas rápidas | Nativas y scripts de proyecto | Ninguno por defecto | Objeto real, rol, permisos, código de salida, archivos afectados |
| C02 | Task, coordinación, continuidad | Code, Task/board y registros existentes | F10 condicional | No duplicar motor/estado; observar invocación y retorno |
| C03 | Terminal y procesos visibles de Desktop | Capacidad desktop_* realmente expuesta o shell autorizado | Ninguno por defecto | Identidad de sesión, proceso propio, salida y cese |
| C04 | Navegación UI, interacción, E2E | Navegador/runner existente, capacidad nativa si expuesta | Playwright MCP | Origen TEST loopback, perfil independiente, acción y efecto DOM/DB |
| C05 | Consola, red, trazas, rendimiento | DevTools y runner existente | Chrome DevTools MCP | Brecha distinta de C04, perfil TEST, coste, privacidad |
| C06 | Datos persistentes, migraciones y diagnóstico | Motor/driver y herramientas locales del proyecto | DB MCP específico si falta capacidad | Identidad efectiva DEV/TEST, esquema, transacción, permisos y restauración |
| C07 | Git, estado remoto, PR, issues | Git local para cambios locales, integración existente | GitHub MCP oficial | Credencial mínima, repositorio/objeto exacto, lectura vs mutación |
| C08 | Documentación, SDK, API | Fuentes primarias y búsqueda autorizada | Servidor de documentación si aporta precisión/contexto | Versión real, procedencia, licencia, sin secretos |
| C09 | Android, emuladores, TPV y dispositivos | SDK/ADB/herramientas nativas | Adaptador específico si brecha | Identidad dispositivo, app y datos sintéticos, no tocar dispositivo ajeno |
| C10 | Simulación industrial y comunicaciones | Simuladores locales de protocolo | Adaptador específico si brecha | No enviar comandos a equipos reales; desconexión de producción |
| C11 | Diseño/componentes, análisis de código y LSP | Skills y capacidades existentes | MCP especializado si brecha concreta | No duplicar editores, validar compatibilidad, licencias y alcance |
| C12 | Recuperación, logs y evidencia | Herramientas de motor, archivos/registros existentes | MCP solo si demuestra necesidad | Restauración aislada, salida sanitizada, no volcar secretos |

Estados iniciales: C01/C02 cuentan con pruebas históricas de alcance limitado del Harness y reportes del operador durante F08; no transferirlos a permisos actuales ni a otros roles. C03–C12 NOT_VERIFIED en sesión objetivo; todos los candidatos externos NOT_RUN. Cada prueba futura fija identidad, versión, destino, rol y autorización. No tratar lista como requerimiento de doce servidores.

## 3. Contraste focalizado de candidatos externos
Consultas a repositorios oficiales en revisión observada el 2026-12-03; commit de documentación, no versión instalada ni tag de release. No se copiaron scripts ni prompts; licencias, dependencias, paquete y versión ejecutable requieren evaluación antes de instalar. No usar latest flotante en un perfil aceptado.

- [Playwright MCP, README fijado](https://github.com/microsoft/playwright-mcp/blob/1c3292069e5e04b6f206734eaa64464c6fc10cea/README.md): describe perfil persistente, contexto aislado y perfil específico; compartir perfil persistente entre instancias puede causar conflicto. Prioridad de piloto para UI solo si C04 no queda cubierta. TEST nuevo e independiente; conservar DEV según contrato del proyecto. No asumir que exportar cookies/localStorage respalda IndexedDB. El propio README advierte que las listas de orígenes y el servidor no son una frontera de seguridad. No conectar navegador personal ni importar autenticación real.
- [Chrome DevTools MCP, uso avanzado fijado](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/dff6128a7aca57ad2b8655285adeacd00a1b4d5f/docs/advanced-usage.md): describe perfiles temporales e independientes, y directorio no predeterminado para depuración remota. Prioridad secundaria para diagnóstico/trazas no cubiertas por el runner principal. No conectar a sesión personal, publicar puerto de depuración ni habilitar telemetría/datos externos sin revisión y autorización. Comparar beneficio con herramientas de navegador existentes.
- [GitHub MCP, configuración fijada](https://github.com/github/github-mcp-server/blob/ded51aa89719d1b33ff6055516adc8d4ae5ab910/docs/server-configuration.md): describe subconjuntos de herramientas, exclusiones y modo lectura. Comenzar por repositorio de prueba y lectura con credenciales mínimas; modo de lectura del servidor no limita por sí mismo el alcance de la credencial ni otros canales de acceso. Mutación separada, objeto y autorización específicos. No registrar tokens.

DB, dispositivos, documentación y diseño se mantienen como categorías, no productos elegidos. Evaluar stack y necesidad específica; para SQLite/IndexedDB empezar por driver o navegador real y no exponer una DB de desarrollo a un servidor remoto por comodidad.

## 4. F09.2 — Observación no mutante en el host
Recuperar evidencias de versión y catálogo ya vigentes, no repetir F02 por rutina. En una sesión nueva del laboratorio autorizado, observar herramientas efectivamente expuestas a Code; usar interfaz soportada de estado/configuración sin mostrar secretos. Registrar nombres de capacidades pertinentes y estado de conexión solamente si observable, no volcar catálogo de argumentos ni valores privados. Comparar padre e hijo solo para capacidad material del encargo; no delegar nueve tareas si solo interesa navegador/DB. Si una capacidad no aparece, NOT_VERIFIED o UNSUPPORTED únicamente con evidencia suficiente. No activar servidores, reiniciar por rutina, leer perfil administrado ni probar acceso fuera del alcance. La conexión del ChatGPT que edita este repositorio no acredita el MCP de Kilo Desktop del operador.

Registro mínimo por capacidad y rol: ID, fuente, versión real, mecanismo/transport, exposición, permiso/techo, destino, invocación, efecto observado, error, datos compartidos, coste observable, alternativa, evidencia y limitación. Estados independientes; una lista o conexión no prueba efecto.

Resultado F09.2 (2026-12-04): [exposición observada y prioridades](F09-HOST-OBSERVATION.md) 0.3.0. Informe del operador sin invocaciones: background_process y terminales Desktop expuestos, apertura web sin control DOM observado, notebooks/Conda, sin MCP identificable. Conexión, permisos efectivos y ejecución NOT_VERIFIED/NOT_RUN. C01–C12 reconciliados sin ampliar catálogo; G02 parcialmente cubierto. Primer piloto F09.3-A nativo de lifecycle, antes de decidir MCP de navegador.

## 5. F09.3 — Pilotos y controles antes de aceptar
Autorizar individualmente servidor, versión fija, procedencia/licencia, dependencias, ámbito, datos y perfil. Usar TEST sintético, sin credenciales reales, red innecesaria ni producción. No usar MCP para eludir una denegación de terminal o editar con un revisor. Seleccionar solo una capacidad por brecha y repetir con alternativa nativa cuando aporte contraste. F09.4 consolida perfiles opt-in, procedimiento de retirada, fallback y criterios de aceptación; no activar globalmente. F12 mide integración/rendimiento, F10 sigue condicional.

| Prueba | Garantía propuesta (ver estado posterior) |
|---|---|
| M01 | Catálogo, permiso y llamada real se distinguen; herramienta conocida resuelve control barato sin instalación |
| M02 | Navegador de prueba abre origen local autorizado, observa interacción y cambio persistido verificable; sesión personal no usada |
| M03 | Dos perfiles o contextos de prueba conservan separación; no confundir perfil con aislamiento de backend |
| M04 | Herramienta denegada/no expuesta no se ejecuta por otro canal; prueba negativa inocua, dentro de destino |
| M05 | Lectura DB de prueba usa identidad y permiso verificables; no conexión a producción; si escritura se necesita, prueba y autorización separadas |
| M06 | GitHub lectura sobre fixture autorizado; ningún efecto remoto inesperado; escritura solo en piloto específico y reversible |
| M07 | Caída/desconexión/timeout conserva error e identidad de efecto incierto; no reenvío ciego, fallback o bloqueo parcial |
| M08 | Herramienta redundante no se añade si alternativa cumple; medir tiempos y consumo solo si observable |
| M09 | Retirada/fin de sesión no elimina datos DEV ni afecta procesos ajenos; comprobar estado final |
| M10 | Separación Code/constructor/revisor, permiso efectivo y evidencia independiente por criterio |

No sustituir criterios F08 ni casos M históricos de otras fases; estos son identificadores locales de esta propuesta F09.3 (no canónicos de F08). F09 no se cierra con inventario documental o instalación: exige procedencia, versiones, exposición/invocación real, controles negativos y decisión de no duplicar.

Resultado F09.3-A: PASS_REPORTED_LIMITED para start/ready/status/logs/stop/status stopped de una instancia Node sintética propia. M01/M09 reciben indicios parciales, no PASS integral; restantes M02–M08/M10 NOT_RUN en F09.3. Ver [resultado y contraste C04](F09-HOST-OBSERVATION.md#4-f093-a--resultado-de-ejecución-reportado-2026-12-04). Sin necesidad demostrada de MCP de procesos para ese ciclo básico; F09.3-B brecha de interacción reportada; [preflight Playwright](F09-PLAYWRIGHT-PILOT.md) 0.2.0 reportado; adquisición local pendiente, sin instalación ni conexión externa.

## 6. Relación con Estancia
R6.1-C/R6.2-C: corrección sintáctica externa y smoke 8/8, regresión 8/8 y controles visuales 4/4 reportados por operador en Chrome 157. No acreditan automatización de navegador desde Code, targets 61/120 ni aplicación del CSS al laboratorio activo. El piloto propuesto usa HTTP loopback, origen temporal TEST, datos ficticios e IndexedDB real, sin dependencias externas ni cambios del producto; no presume equivalencia con file://, Chromium 61/120, concurrencia real o recuperación ante todos los fallos. Si el runner nativo satisface el criterio, C04 no exige MCP; si faltan interacción avanzada, diagnóstico o recuperación, evaluar brecha concreta. Conservar evidencia de cada prueba; Crystal World R6.2 requiere render y criterios originales. No publicar datos de entorno o transcripciones del operador. Preparación y piloto de la nueva skill siguen fuera del catálogo F08.

## 7. Aprovechamiento por especialidad
[Mapa de capacidades por rol](F09-ROLE-CAPABILITIES.md) 0.1.0: mismo laboratorio, recursos compartidos sin duplicar dependencias, contextos TEST propios, permisos mínimos por herramienta y rol, sin cambios al catálogo/perfiles. B1 metadatos npm y runtime reportados; B2 adquisición condicionada a autorización, B3 configuración/activación y pilotos separados. No convertir la disponibilidad general en autorización general.

## 8. Avance operativo F09.3-B/F09.4 (2026-12-05)

[Playwright](F09-PLAYWRIGHT-PILOT.md) 0.2.8 y [roles](F09-ROLE-CAPABILITIES.md) 0.2.1: C04 cubierto en TEST sintético local por MCP para Lumen/Veritas, M01/M02/M04/M10 evidencia limitada, persistencia/M03/M07/M09 y egreso externo pendientes. No duplicar Playwright con DevTools sin C05 distinto; snapshots no acreditan captura visual ni consola/red. C07 siguiente prioridad por uso transversal en proyectos: detectar integración Git/GitHub real disponible, contrastar una operación de lectura necesaria en repo autorizado; si suficiente, no instalar; si falta, seleccionar GitHub MCP oficial con versión fija, mecanismo soportado y autorización/credencial mínima, sin registrar secretos. Actualizar modos existentes solo para herramientas concretas necesarias y comprobar uso; no agregar acceso general. C06 motor/driver nativo primero. F09 sigue IN_PROGRESS, manifiesto fijo sin promoción.
