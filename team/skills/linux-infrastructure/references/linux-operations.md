# Operación Linux — capas de diagnóstico y cambio
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de linux-infrastructure. No script ni autorización. Herramientas dependen de distro, versión y permisos; consultar documentación primaria correspondiente.
| Situación | Evidencia y decisión |
|---|---|
| Servicio no inicia | Estado/unidad efectiva, logs acotados, usuario, config y dependencias; validar antes de reiniciar |
| Servicio activo pero no funciona | Salud funcional, socket y protocolo, dependencia, permisos, recurso y error |
| Red | Namespace/interfaz, ruta, DNS, transporte, proxy, TLS y aplicación; no cambiar controles por descarte |
| Almacenamiento | Montaje, espacio/inodos, propiedad, I/O y estado de datos; no borrar logs/datos a ciegas |
| Memoria/CPU | Límites host/cgroup, presión, saturación y carga; no matar proceso sin autorización |
| Permiso denegado | Usuario/UID, ACL, política MAC, sandbox, mount y ruta; no usar 777 ni desactivar SELinux/AppArmor |
| Contenedor | Imagen y digest, usuario, volúmenes, red, límites y salud; no asumir que equivale al host |
| Infraestructura industrial | Identificar dependencias y operación local; no intervenir equipos físicos ni interlocks sin alcance |

Si systemd existe, distinguir unidades, drop-ins y configuración efectiva; journalctl permite consultar registros, no demuestra causa por sí solo. No usar herramientas de administración en otro init por analogía. Antes de cambiar, fijar precondiciones, propietario, copia y recuperación; validar sintaxis y efecto, reload/restart solo según capacidad/autorización. Bash y POSIX sh no son equivalentes; comprobar exit status explícito en condiciones/pipelines. Nunca ejecutar scripts ajenos por lectura de esta referencia. Si faltan pruebas autorizadas, registrar NOT_RUN/BLOCKED y propuesta.
