# F09 — Aprovechamiento de capacidades por rol
Versión del archivo: 0.2.0 | Última modificación: 2026-12-05

Estado: OPERATIONAL_CANDIDATE / EFFECTIVE_PERMISSIONS_NOT_VERIFIED. Entrada 80df697d6ca0580255d549fdfbae5c8c14fb2af5. Decisión del operador: mantener un solo laboratorio existente y aprovechar herramientas por especialidad, no duplicar instalaciones. No equivale a autorización de herramientas, cambio de perfiles, instalación global ni certificación. Fuentes: nueve definiciones team/agents/team-*.md y team/policies/AGENTS.md en la revisión de entrada, [inventario F09](F09-CAPABILITIES.md) y [observación](F09-HOST-OBSERVATION.md). Los nueve perfiles tienen permiso general deny y excepciones explícitas; conservarlas hasta evaluación de un delta autorizado. Code único líder nativo. Los nombres de tools MCP efectivos se observarán tras conexión autorizada; no inventar reglas glob ni conceder mcp:*.

## Modelo compartido

Un workspace/laboratorio; recursos del producto y herramientas separados por función, identidad, escritor y ciclo de vida. Un paquete Playwright MCP instalado localmente en tests/F09-PLAYWRIGHT/tools (adquisición reportada; existencia efectiva sujeta al entorno), reutilizado por Code y roles elegibles. Un servidor lógico de proyecto para el piloto; el motor podría iniciar instancias por contexto/sesión, no prometer singleton. No compartir perfiles de navegador concurrentes ni datos TEST entre revisores y constructores; contextos propios, acciones serializadas cuando comparten efecto. DEV preservado, TEST sintético, PROD fuera. Sin nuevos workspaces, gestores de procesos, daemon, registros paralelos o duplicación de dependencias. Las rutas protegidas del candidato y product/* no son destinos de instalación. El proyecto no es por sí mismo una frontera de seguridad.

## Matriz semántica de selección

| Rol | Capacidades prioritarias por encargo | Restricciones y uso de navegador propuesto |
|---|---|---|
| Code | Task/board/skill, lectura/edición autorizada, shell, procesos, integración Git, navegador/DB/notebook si material | Autoriza y coordina recursos; integra y acepta, no transfiere permiso por delegar. |
| Atlas | Lectura, arquitectura, contratos, fuentes autorizadas, inspección de evidencia | Navegador local solo para evidencia de decisión estructural si aporta; no edición rutinaria de producto ni gestión de entorno. Bash/web ask. |
| Lumen | Código UI, DOM, interacción TEST, capturas, estados, teclado, accesibilidad, pruebas frontend | Primer constructor candidato a browser; edición de su alcance, shell ask, web deny; no navegación externa por MCP ni certificación propia. |
| Nexo | Servicios/API, shell autorizado, procesos y runner existentes, contratos/efectos | Navegador local solo cuando un flujo E2E aporte evidencia de contrato y efecto; no adueñarse de UI ni datos. |
| Prisma | Motor/driver local, migraciones, backup/restore, consultas, notebooks si útiles | Navegador solo para persistencia de fixture (IndexedDB/estado local) si realmente necesario; no conectar datos reales ni introducir DB MCP por rutina. |
| Forja | background_process, terminal Desktop, build, distribución, entornos, diagnóstico, Conda según stack | Dueño operativo del entorno asignado; instalación/arranque/parada con autorización específica; navegador para salud o diagnóstico material, no rediseño UI. |
| Faro | Lectura documental, fuentes primarias y código, webfetch/websearch ask, investigación de herramientas | Solo MCP documental/lectura realmente autorizado; no browser operativo, shell, edición, ejecución o administración de servicios. |
| Veritas | Lectura, runners, navegador TEST y evidencias, pruebas focales | Candidato independiente: interacción sintética autorizada y no edición de producto/pruebas; contexto distinto, archivos de evidencia solo si expresamente permitidos. Bash ask. |
| Bastión | Lectura, procedencia, dependencias, amenazas, revisión de permisos MCP, validación defensiva focal | Navegador TEST solo con autorización específica para control defensivo; no cambiar permisos, objeto ni oráculos. Bash/web ask, edit/task deny. |
| Ágora | Lectura, edición de contenido asignado, documentación y evidencia visual existente | Preferir DOM/capturas entregados para UX writing; lectura local específica solo si el permiso real permite y sin operar shell/web externo o modificar lógica. |

Notebooks y Conda no son requisitos generales. Permitir solo operaciones requeridas por stack y rol (listar/leer antes de crear/instalar/eliminar). La apertura de ajustes de inferencia no acredita disponibilidad de modelos ni autoriza configurarlos. GitHub MCP, DevTools y DB MCP siguen condicionados a una brecha distinta.

## Orden de evaluación y futura promoción

1. Code/operador: adquirir paquete exacto, validar árbol y configuración de proyecto, sin activar. Forja puede operar la unidad de plataforma explícitamente asignada; Bastión contrasta procedencia y riesgos, sin editar. No repetir comprobaciones vigentes.
2. Tras autorización de configuración/activación: Code observa conexión, tools/list, nombres y permisos efectivos, prueba M02 en TEST propio y M03 con contexto aislado. No conectar perfil personal ni destinos externos.
3. Contrastar Lumen como constructor y Veritas como revisor de un objeto estable, solo capacidades de browser imprescindibles; preservar independencia y negativos M04/M10. No delegar nueve tareas para probar una herramienta ni dar allow general. Si el deny general bloquea MCP, informar y preparar delta mínimo de permiso específico fuera del candidato fijo; no usar Code/shell para suplir un deny ni modificar los nueve perfiles activos para conseguir PASS.
4. Otros roles por misión real y garantías distintas; compartir evidencia y ampliar solo por necesidad. F09.4 decide perfiles opt-in, permisos por herramienta, retirada y fallback. F08.12 mantiene las puertas; cualquier nuevo candidato de perfiles debe tener identidad, revisión y revalidación de las garantías afectadas.

Todos los permisos MCP nuevos de esta propuesta son NOT_RUN/NOT_VERIFIED. No confundir matriz de responsabilidad, exposición de herramienta, autorización del operador, permiso efectivo, conexión e invocación. No declarar que todos los agentes han probado herramientas.

## Aplicación operativa F09.4 (2026-12-05)

Reutilizar Code y nueve modos actuales, no crear un modo Playwright ni duplicar instalación. Code/Forja realizan activación y operación de entorno; Lumen recibe navegación local, DOM/snapshot, interacción, teclado y captura necesarias; Veritas recibe observación y pruebas sintéticas de forma independiente; Bastión recibe revisión defensiva focal solo si la misión requiere browser. Atlas/Nexo/Prisma/Ágora por necesidad material de la misión, Faro conserva su ámbito documental. Tras conexión, obtener nombres exactos expuestos por Kilo (la documentación usa nombres con namespace servidor/herramienta), comprobar permiso efectivo y preparar/aplicar únicamente el delta autorizado de los modos locales del laboratorio, ask inicialmente, sin wildcard ni edición de fuente fija. No adivinar nombres ni usar Code o shell para eludir un deny. No habilitar todos los roles por defecto. Revisión compacta del uso real y retirada selectiva; trasladar a candidatos versionados para promoción posterior solo con evidencia. Estado de permisos y ejecución NOT_RUN hasta retorno local.
