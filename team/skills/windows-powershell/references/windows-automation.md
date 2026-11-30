# Windows: compatibilidad, diagnóstico y propiedad
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

Referencia propia, no instalador ni permiso. Seleccionar solo escenarios pertinentes.
| Contexto | Control |
|---|---|
| PS 5.1 y 7 | Separar versión efectiva, .NET y módulos; evitar operadores/APIs de 7 en 5.1, comprobar encoding, parser y ejecución en versión objetivo |
| CMD a PS | Quoting distinto, metacaracteres y códigos de salida; evitar interpolar entradas no confiables en código; probar ruta con espacios |
| Nativos | Resolver ejecutable real, argumentos y exit code inmediato; stderr puede ser diagnóstico sin fallo |
| Simulación | Inventario y plan sin mutar; comprobar herramientas hijas; no confiar en WhatIf para ejecutables externos |
| Instalación/retirada | Propiedad acreditada, hashes y versiones, copia y recuperación, no tocar ajenos ni seguir enlaces fuera de raíz |
| Red | Interfaz/ruta, DNS, transporte, proxy por proceso, TLS y protocolo; preservar controles y diagnosticar sin reset masivo |
| Servicio/registro | Estado previo, ámbito HKCU/HKLM y vista 32/64 bits si pertinente; confirmar efecto y reversión autorizada |
| Energía/conexión limitada | Evitar descargas y reinstalaciones repetidas; checkpoint y caché aprobada, nunca fingir completitud |

Preflight: objetivo/host, usuario y arquitectura, shell/ruta de herramientas, destino y permiso, estado previo, riesgos y recuperación. Si faltan capacidades, devolver diagnóstico o plan sin ejecutar. Para .cmd autocontenido preservar compatibilidad del shell y validar integridad del contenido; no incluir contraseñas ni requerir módulos si contrato exige cero dependencias. Revisión estática no acredita ejecución, simulación no acredita aplicación, hash no prueba funcionalidad. No relajar execution policy global ni controles de seguridad como paso por defecto.

## A. Windows Automation Intelligence — automatización recuperable 0.1.0

### Contrato y compatibilidad
Fijar Windows, arquitectura de SO y proceso, identidad, elevación, shell y versión efectiva, .NET y módulos disponibles. Si se exige CMD autocontenido con Windows PowerShell 5.1, no requerir pwsh, módulos externos ni descargas implícitas. Separar bootstrap CMD de lógica PowerShell; tratar metacaracteres, expansión de variables y argumentos no confiables sin convertirlos en código. Validar encoding del payload y rutas Unicode/espacios en ambos shells; no asumir equivalencia de redirección, BOM o serialización entre 5.1 y 7. Preservar exit code del proceso hijo antes de cualquier otra llamada; definir códigos de salida documentados y distinguir fallo, cancelación y reinicio requerido. No usar bypass global de políticas ni elevar automáticamente.

### Inventario, plan y propiedad
Identificar ejecutables efectivos, rutas canónicas, enlaces/reparse points, ACL, propietario, procesos, servicios, registro HKCU/HKLM y vista 32/64 bits según alcance. Registrar presencia/ausencia, tipo y valor previo de configuración sin secretos. Comparar hashes SHA-256 cuando material; un hash sin procedencia confiable no acredita autenticidad. Verificar firma y origen cuando corresponda. Generar plan con destino, acción, precondición, efecto, reversibilidad y postcondición. Diagnóstico y simulación no mutan destino ni invocan herramientas hijas mutantes; declarar explícitamente cualquier salida de informe autorizada. Revalidar estado antes de aplicar para detectar drift y concurrencia; detener ante discrepancia.

### Aplicación y recuperación
Usar exclusión de concurrencia apropiada al recurso, staging y reemplazo atómico solo donde el sistema lo garantice. Registrar intención antes del efecto y resultado después, con identificador de operación y estado persistente cuando el riesgo lo requiera; no guardar secretos. Tras interrupción reconciliar estado real con journal antes de reintentar. Preservar respaldo verificable, ACL y metadatos pertinentes; restaurar solo cambios propios si no existe modificación posterior ajena. Para registro, servicios e instaladores usar interfaces soportadas y comprobar efectos; no asumir que copiar archivos revierte una instalación. Distinguir compensación de transacción atómica; si retorno no viable, bloquear hasta decisión explícita de Code/operador. Retirada limitada a propiedad acreditada, sin borrado amplio. Evitar reinicio automático; informar necesidad y autorización.

### Oráculos y entrega
Probar parser y ejecución en versión objetivo, CMD con espacios/Unicode/metacaracteres, usuario sin privilegios, entrada inválida, código nativo inesperado, simulación sin efectos, aplicación repetida, drift, enlace fuera de raíz, interrupción entre intención y efecto y restauración según alcance. Comparar estado real anterior/posterior, hashes y objetivo funcional; no acreditar ejecución por mensajes. Usar fixtures descartables autorizados; no tocar servicios, registro, red o instalación real sin permiso específico. Entregar versión, modos, códigos, archivos, evidencia, recuperación y NOT_RUN/BLOCKED cuando falte host o autorización.
