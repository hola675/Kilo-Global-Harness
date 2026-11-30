# Operación Linux — capas de diagnóstico y cambio
Versión del archivo: 0.4.0 | Última modificación: 2026-11-30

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

## A. Platform Architecture Intelligence — arquitectura operativa 0.1.0

### Inventario y restricciones
Registrar host objetivo, CPU/ABI, kernel y distribución, init, libc, runtime y dependencias nativas, almacenamiento, recursos, conectividad, proxy, energía, privilegios y ventanas de mantenimiento. Separar hechos observados, requisitos aprobados y supuestos; no deducir compatibilidad por nombre de distribución. Identificar propietario y frontera host/contenedor/VM, dependencias externas y estado persistente.

### Alternativas y decisión
Comparar conservar plataforma, adaptar configuración o reemplazar componente; evaluar ejecución nativa, aislamiento por proceso, contenedor o VM solo si pertinentes. Contrastar compatibilidad efectiva, aislamiento, recursos, soporte, actualizaciones, portabilidad, operación offline y recuperación. No asumir que contenedor resuelve incompatibilidad de kernel/arquitectura ni que aislamiento equivale a seguridad. Para red o energía intermitente, prever caché aprobada, reanudación y degradación explícita; no prometer continuidad sin prueba. Atlas conserva decisión transversal, Prisma garantías de persistencia, Bastión revisión de riesgo y Code aceptación.

### Evidencia y oráculos
Entregar matriz de alternativas con restricciones eliminatorias, supuestos, coste estimado separado de medidas, dependencia y plan de transición/retorno. Verificar en entorno autorizado identidad efectiva, arranque, objetivo funcional, persistencia tras reinicio y recuperación según impacto. Casos negativos: ABI incompatible, dependencia ausente, recursos insuficientes, red interrumpida y retorno no viable. Marcar NOT_RUN/BLOCKED cuando falte capacidad; no instalar, migrar, reiniciar ni modificar host por consultar esta referencia.

## B. Linux Systems Engineering — administración y estado operativo 0.1.0

### Identidad, procesos y servicios
Identificar PID 1/init, host y namespaces efectivos, versión, usuario/UID/GID, grupos, directorio de trabajo y configuración de proceso sin volcar secretos. Si systemd existe, distinguir unidades del sistema/usuario, fragmento, drop-ins y configuración cargada; inspeccionar estado, códigos de salida, dependencias, reinicios y registros acotados. After/Before expresan orden, no disponibilidad; Requires/Wants no prueban salud funcional. Elegir tipo de servicio y readiness conforme al contrato real; no asumir soporte de notificación o reload. Validar unidades/configuración antes de activar; daemon-reload, reload y restart tienen efectos distintos y requieren alcance explícito. Definir tiempos, límites y política de reinicio para evitar bucles, pérdida de solicitudes o efectos repetidos. En otro init usar mecanismos soportados, sin imponer systemd.

### Almacenamiento, permisos y aislamiento
Identificar dispositivo, filesystem, montaje y namespace, espacio/inodos, cuotas, I/O, volumen persistente y datos abiertos. Distinguir capacidad agotada, filesystem de solo lectura, permiso y fallo del dispositivo; no limpiar, desmontar, reparar ni redimensionar automáticamente. Revisar identidad efectiva, permisos de cada tramo, ACL, MAC, capacidades, sandbox y opciones de montaje; corregir mínimo privilegio sin chmod recursivo, root o desactivar controles. En contenedores comprobar UID mapeado, mounts, imagen, límites de cgroup efectivos y frontera host; no usar modo privilegiado como solución. Coordinar respaldo consistente y restauración con Prisma; una copia de archivos activos no garantiza consistencia. No afirmar durabilidad por rename: comprobar semántica del filesystem, sincronización y recuperación cuando corresponda.

### Automatización y diagnóstico causal
Fijar POSIX sh o Bash y versión; usar sintaxis soportada, argumentos separados, quoting, manejo explícito de exit status y limpieza de temporales propios. No asumir pipefail en POSIX ni que set -e cubre todas las ramas. Validar rutas, propiedad, enlaces, permisos y concurrencia antes de mutar; evitar eval de entradas y archivos temporales predecibles. Separar configuración canónica de salida generada, aplicar cambio mínimo con validación y recuperación. Distinguir carga, uso CPU, presión memoria/I/O y límites por cgroup cuando disponibles; correlacionar intervalos y cambios, no atribuir causa a una métrica aislada. Para equipos industriales mantener control local, watchdogs y recuperación solo según requisitos autorizados; no manipular lógica de seguridad, señales ni actuadores.

### Oráculos y entrega
Probar en fixture autorizado configuración inválida, dependencia no disponible, servicio activo sin readiness, identidad sin permiso, límite de recursos, espacio/inodos agotados simulados, reinicio durante operación y retorno de configuración según impacto. Verificar salud mediante objetivo funcional acotado y autorizado, estado persistente, logs sanitizados y ausencia de efectos duplicados. Registrar entorno, comandos, códigos, archivos/hashes, límites y recuperación; distinguir prueba estática, simulación y ejecución real. NOT_RUN/BLOCKED si falta acceso, fixture o permiso; no reiniciar servicios ni instalar paquetes por consultar esta referencia.

## C. Network & Connectivity Intelligence — red Linux 0.1.0

### Contrato y diagnóstico por capas
Fijar proceso/UID, namespace, destino autorizado, protocolo, familia IPv4/IPv6, intervalo, expectativa y restricciones. Identificar interfaz, enlace, direcciones, prefijo, gateway, ruta efectiva y reglas de selección; no deducir ruta de la tabla principal si hay routing por políticas. Separar asignación DHCP/estática de conectividad, ruta de retorno de salida y MTU de pérdida general. Inspección según herramientas presentes: ip link/address/route get/rule, ss, resolvectl o mecanismo de resolución efectivo; no asumir systemd-resolved, NetworkManager, privilegios o acceso a namespace. DNS: distinguir resolución por aplicación, sistema, proxy y túnel; comparar A/AAAA, split DNS y caché cuando pertinente, sin cambiar resolver por defecto. Transporte: distinguir timeout, rechazo y fallo de negociación; ICMP bloqueado no demuestra indisponibilidad TCP. TLS: validar nombre, reloj, cadena y CA efectiva; no desactivar verificación. Confirmar protocolo y respuesta esperada en el proceso afectado, no solo en curl de otro entorno.

### Proxy, túneles y redes compartidas
Inventariar configuración efectiva por proceso (variables, no_proxy, cliente, servicio), proxy HTTP CONNECT o SOCKS5, resolución local/remota según cliente, VPN/TUN, rutas superpuestas y DNS dividido. No mostrar credenciales, no convertir acceso directo en bypass de controles; pruebas directas o por proxy solo si ambas rutas están aprobadas. Para cliente compartido distinguir DHCP, gateway, DNS, forwarding, firewall, NAT y ruta de retorno; identificar backend efectivo nftables/iptables u otro sin asumir equivalencia. Diferenciar conectividad del host y del cliente. Capturas acotadas por interfaz/flujo solo con permiso específico y sanitización; evitar payloads, credenciales y tráfico ajeno. En OT, no escanear redes ni probar actuadores; usar destinos y pruebas pasivas o funcionales expresamente aprobados.

### Corrección y oráculos
Elegir hipótesis y prueba discriminante de menor impacto; comparar línea base y estado final. Registrar ruta, resolución, conexión, TLS y respuesta funcional por contexto; no confundir disponibilidad del proxy con acceso al servicio. Cambios de rutas, DNS, forwarding, NAT, firewall, certificados y VPN requieren plan, autorización, retorno y verificación de no regresión; preservar acceso administrativo y políticas. Casos: DNS válido sin ruta, puerto abierto sin aplicación, IPv6/IPv4 divergentes, proxy activo con destino inaccesible, cliente sin retorno, TLS rechazado y pérdida intermitente. Usar fixtures autorizados; no generar tráfico de carga ni manipular infraestructura por consultar esta referencia. NOT_RUN/BLOCKED cuando falte capacidad.
