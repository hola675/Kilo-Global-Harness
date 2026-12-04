# Estrategia MCP y plugins
Versión del archivo: 0.7.0 | Última modificación: 2026-12-04

F09.1: [inventario y priorización](F09-CAPABILITIES.md) 0.5.0. F09.2: [exposición reportada del host](F09-HOST-OBSERVATION.md) 0.3.0; inventario sin invocaciones. F09.3-A lifecycle nativo PASS_REPORTED_LIMITED; F09.3-B brecha reportada y [preflight Playwright](F09-PLAYWRIGHT-PILOT.md) reportado, adquisición pendiente; pilotos externos y F09.4 perfiles/retirada pendientes. No instalar ni modificar permisos desde este documento.

F09: primero inventariar herramientas nativas, gateway interno desktop_* (sin tocar autenticación), MCP estándar existentes y plugins de motor. Separar plugins Desktop (kernel/main/web, contribución kilo.core/tool) de plugins CLI (hooks/config). Marketplace usa API del CLI; preferir integración soportada y verificar herramientas por chat/agente. Para cada servidor: nombre, origen oficial, versión fijada, transport, capacidades, ámbito, dependencias, permiso, estado de conexión, llamada inocua y agentes autorizados. No registrar secretos. No instalar catálogo entero ni confiar solo en marketplace o tool annotations.
Candidatos sujetos a revisión: GitHub oficial (repositorios), Playwright (navegador/pruebas), Chrome DevTools (diagnóstico), shadcn (componentes), documentación técnica (fuentes oficiales), diseño/imagen según herramientas ya instaladas y autorizadas, análisis de código/LSP y DB solo si requeridos. Reutilizar MCP ya presentes. Elegir un navegador principal por tarea; no duplicar Playwright/DevTools si no hay beneficio.
F10: después de F07, F09 y F11, MCP propios solo para carencias demostradas. Estado nativo y archivos simples de aprendizaje primero; no duplicar gateway Desktop ni usar tokens internos, ASAR o endpoints privados como interfaz del Harness. Candidatos:
| Candidato | Brecha a demostrar | Herramientas propuestas |
|---|---|---|
| team-state | no existe persistencia/consulta nativa de contrato | status, checkpoint, list_ready (alcance local) |
| team-learning-store | archivos simples insuficientes para consolidación segura | add_observation, list_relevant, stage_proposal |
| team-capabilities | inventario nativo insuficiente o no consultable | list_verified, explain_unavailable |
No desarrollar tres servidores por obligación. Consolidar si comparten seguridad/estado; preferir cero MCP propios si nativo cubre. No duplicar Task/Swarm/Git, no ejecutar shell arbitrario por MCP ni exponer secretos.
## Desarrollo si se justifica
Especificación de herramientas y esquema JSON, errores estructurados, idempotencia, validación de rutas/inputs, aislamiento por proyecto, cuotas y cancelación. SDK oficial compatible con host, versiones y lockfile fijados, transporte stdio local por defecto para servicios locales; HTTP solo con necesidad, auth y revisión. Herramientas de lectura separadas de mutación; autorización real en servidor además de permisos cliente. Las anotaciones son informativas, no controles. Pruebas unitarias, contrato, handshake/tools/list/call, permisos negativos, inyección, límites, errores, desconexión y prueba con Code/subagente real. No enviar datos a terceros sin autorización.
Fuentes: https://kilo.ai/docs/automate/mcp/using-in-kilo-code ; https://modelcontextprotocol.io ; https://ts.sdk.modelcontextprotocol.io/ ; https://github.com/anthropics/skills/tree/main/skills/mcp-builder ; https://github.com/microsoft/playwright-mcp ; https://github.com/ChromeDevTools/chrome-devtools-mcp ; https://github.com/github/github-mcp-server . Validar versiones concretas en fase.

[Matriz de capacidades por rol](F09-ROLE-CAPABILITIES.md) 0.1.0: un laboratorio común, herramientas reutilizables y permisos por especialidad; propuesta no aplicada. No activar MCP general para todos los perfiles.
