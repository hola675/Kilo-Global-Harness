# F09.2 — Exposición observada y prioridades de piloto
Versión del archivo: 0.1.0 | Última modificación: 2026-12-04

Estado: HOST_EXPOSURE_REPORTED_LIMITED / INVOCATION_NOT_RUN. Entrada de repositorio bd0c920ac97fcd612edc1c989f25c4144534b9cb. Informe de Code aportado por operador, sin invocar herramientas, delegar, consultar procesos, conectar servicios ni modificar archivos durante esta observación. Runtime/versión/raíz de esa sesión no incluidos en el informe; recuperar identidad efectiva cuando material, no transferir automáticamente versiones históricas. No publicar transcripción o configuración privada. No se acredita conexión, disponibilidad operativa, permiso efectivo, efecto ni ausencia global de un servidor por falta de exposición. G02 queda parcialmente cubierto por exposición; P3/P4 siguen abiertos.

## 1. Matriz reconciliada C01–C12

| ID | Exposición reportada | Disposición de ingeniería |
|---|---|---|
| C01 | read, glob, grep, apply_patch, write, bash (PowerShell 7+) | NATIVO_PRIMERO; ejecución histórica focal R6, permisos actuales y efectos nuevos NOT_VERIFIED. |
| C02 | task, board_post, board_read; skill visible | NATIVO_PRIMERO; no reemplazar coordinación con MCP. |
| C03 | background_process (start, monitor, list, status, logs, stop, restart); desktop_terminal_list/open/read | PILOTO_NATIVO_PRIORITARIO; diferenciar proceso gestionado por motor de terminal Desktop, comprobar identidad y cese. |
| C04 | desktop_browser_open abre URL sin devolver contenido; webfetch/websearch expuestas | Apertura no equivale a interacción DOM/E2E; candidato Playwright MCP si runner autorizado no cubre brecha. |
| C05 | notebooks_diagnose y desktop_terminal_read, no se observa captura ni consola del navegador | Diagnóstico de notebook/terminal no acredita navegador; Chrome DevTools MCP condicional a brecha residual. |
| C06 | No herramienta DB dedicada visible; bash expuesta | Driver/motor local primero; R6.3 SQLite 18/18 reportado en fixture, no acreditar DB MCP ni sesión actual. |
| C07 | desktop_git_changes_open; bash; ninguna herramienta Git/GitHub dedicada visible | Abrir cambios no equivale a Git remoto. Git local y alternativa existente primero; GitHub MCP condicional. |
| C08 | webfetch, websearch expuestas | Fuentes primarias primero; invocación/conexión NOT_VERIFIED; no duplicar servidor documental por rutina. |
| C09 | No se reporta herramienta dedicada a Android/dispositivo | SDK/ADB existente si autorizado; NO_VERIFICADO, no declarar inexistencia. |
| C10 | No se reporta adaptador industrial | Simulador local autorizado, sin actuación física; NO_VERIFICADO. |
| C11 | No se observa LSP/análisis estático dedicado; edición y skills visibles | Usar compilador/parser/runner existente; evaluar brecha concreta de símbolos/diagnóstico antes de MCP. |
| C12 | background_process logs/status, desktop_terminal_read, notebooks_diagnose | Recuperación/logs nativos candidatos; preservar errores y estado, no confundir logs con prueba de efecto persistido. |

## 2. Capacidades complementarias transversales

- Notebooks: desktop_notebook_list_open, desktop_notebook_open, desktop_notebook_open_file, notebooks_read, notebooks_create_cell, notebooks_edit_cells, notebooks_execute, notebooks_run_cell, notebooks_kernel, notebooks_dependencies, notebooks_save, notebooks_diagnose. Exposición Desktop reportada; kernel, ejecución y dependencias NOT_VERIFIED. Reutilizar para análisis reproducible, datos sintéticos y prototipos cuando aporte ventaja, no sustituir scripts canónicos ni instalar kernels por rutina.
- Entornos: desktop_environments_conda_channels_list/add/remove, desktop_environments_conda_envs_list/create/clone/delete, desktop_environments_conda_packages_list/install/remove/update, desktop_environments_conda_repodata_find, desktop_environments_conda_setup_open. Los grupos abreviados conservan el prefijo reportado; ningún comando/efecto verificado. Preferir entorno existente; cambios de canales, paquetes, creación y borrado requieren autorización específica, no ejecutar durante inventario.
- desktop_files_open y desktop_local_inference_settings_open: apertura de archivos y ajustes según catálogo; no implican inferencia local efectiva, modelo descargado, conectividad o instalación.
- MCP: ninguno identificable en superficie observada; no inferir ausencia de servidores, estado de conexión o permiso fuera de sesión. Plugins: no se observó administración general; skill y APIs de entornos no equivalen a gestor de plugins. No utilizar autenticación interna ni endpoints privados.

No ampliar C01–C12 ni los 197 IDs F08 por estas capacidades transversales. No convertir notebooks o Conda en requisitos universales; la candidata LDT permanece fuera de catálogo.

## 3. F09.3-A — Primer piloto nativo (NOT_RUN)

Antes de instalar cualquier servidor, comprobar una única brecha de lifecycle de proceso en el laboratorio autorizado. Usar schema realmente expuesto de background_process. Sin red, archivos de producto, bases, instalación, configuración, privilegios ni servicios externos. Autorizar solo proceso sintético propio y registros gestionados por la herramienta si son necesarios y conocidos; si su alcance de escritura no puede determinarse, registrar BLOCKED. Comprobar runtime local disponible con medio permitido, no instalar. No asumir compatibilidad de flags ni mecanismo shell. Usar un pequeño proceso Node sintético que emita F09_NATIVE_READY, permanezca activo durante una ventana acotada y salga por sí mismo como respaldo; sin acceso a archivos ni red. Si no puede iniciar ese proceso de forma segura con el schema real, detener la prueba sin buscar bypass.

Oráculos del piloto, fijados previamente: (a) start retorna identidad propia observable; (b) status/logs de esa identidad confirman marcador exacto, no por PID/nombre aislado; (c) stop exclusivo del proceso propio y comprobación posterior de estado terminal; si ya terminó, observar salida y no repetir stop; (d) no se alteran fuentes/DEV ni otros procesos dentro del alcance observado. Una consulta de estado por transición material, no polling reiterado; si no hay cese demostrable, conservar incertidumbre y no iniciar otro escritor. Capturar errores reales; no reclamar prueba de restart, recuperación de datos, aislamiento general o ejecución de navegador. M01/M09 reciben solo evidencia parcial correspondiente; M04/M07/M10 siguen pendientes si no se ejercitan criterios. No detener procesos ajenos. Si la herramienta requiere autorización, usar mecanismo nativo. No usar terminal Desktop para eludir denegación de background_process. No delegar por rutina.

Siguiente piloto: C04 sobre Estancia TEST existente, sin tocar DEV. Evaluar primero capacidad nativa/runner disponible; apertura de página y confirmación humana no sustituyen interacción automatizada ni evidencia DOM/DB. Si brecha subsiste, preparar versión fija, licencia, dependencias, transporte, permisos y perfil aislado de Playwright MCP; conexión e instalación requieren autorización separada. C05 y C07 después y solo por necesidad. C06 no requiere DB MCP por defecto. Notebooks/Conda e inferencia local quedan opt-in por caso real.

Estado de salida: exposición F09.2 registrada; F09.3-A preparado, NOT_RUN; F09.4, revisión/permiso negativo, conexión y pilotos externos pendientes. F08 conserva catálogo 45, expansionHold, candidato fijo, manifiesto y puertas.
