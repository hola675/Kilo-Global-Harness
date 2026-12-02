---
name: linux-infrastructure
description: "Diseña y diagnostica operaciones Linux: distribución, servicios, permisos, almacenamiento, redes, logs, dependencias, configuración y recuperación. Usar para scripts, configuración y fallos operativos en Linux/hosts/contenedores autorizados. No cargar para Windows, lógica de aplicación, pipelines CI genéricos, modelado de datos ni cambios de infraestructura sin alcance."
metadata:
  version: "0.5.1"
  last_modified: "2026-12-01"
---

# Linux e infraestructura con cambios mínimos

## Alcance
Forja posee operación y configuración asignadas; Atlas límites, Prisma consistencia de datos/respaldo, Nexo y Lumen aplicación, Bastión/Veritas revisión, Code autorización y aceptación. No asumir sudo, SSH, systemd, contenedor, internet o producción; no conceder permisos ni instalar por defecto.

## 1. Identificar entorno
Fijar host/distro/versión, arquitectura, kernel, shell, init, usuario, permisos, namespace/contenedor, volúmenes, recursos y versión efectiva del servicio. Distinguir entorno local, CI, staging y producción. Recuperar configuración efectiva, propietario y dependencias solo con lectura autorizada; evitar secretos/logs sensibles. Consultar [operación Linux](references/linux-operations.md) para diagnóstico de servicios, almacenamiento, red o configuración material según alcance. No tratar herramientas ausentes como evidencia de fallo.

## 2. Diagnóstico causal
Recoger síntoma, intervalo, proceso/unidad, registros pertinentes sanitizados, recursos, dependencias, último cambio y prueba funcional. Separar activo de saludable; en red comprobar alcance, DNS, ruta, transporte, proxy, TLS y aplicación. Diferenciar permisos UNIX, ACL, identidad efectiva, políticas de seguridad, sandbox y mounts; no solucionar con chmod amplio, root o desactivar controles. Identificar saturación de disco/inodos, memoria, I/O, límites de cgroup, bloqueos y dependencias según evidencia; no reiniciar o limpiar por rutina. Elegir hipótesis y prueba de menor impacto, registrar límites.

## 3. Automatizar y aplicar
Usar shell real (POSIX sh o Bash), quoting, arrays solo donde soportados, estados de salida/pipelines y errores explícitos; no confiar únicamente en set -e. Validar entradas, destino, propiedad y enlaces; no interpolar texto no confiable en shell, ni seguir enlaces fuera de alcance. Plan/simulación sin mutaciones ocultas, cambio pequeño y recuperación; validar configuración con herramienta nativa existente cuando disponible. No editar archivo generado si fuente canónica es otra. Preservar permisos, propietario y estado anterior; controlar cambios concurrentes. Cambios de paquetes, reinicios, red, firewall, privilegios, mounts y producción requieren autorización específica; no inferir de acceso shell.

## 4. Operación y recuperación
Para servicio definir dependencia, usuario, configuración, salud, límites, reinicio y efectos sobre solicitudes en curso; diferenciar reload de restart conforme soporte efectivo. Validar nueva configuración antes de activarla cuando posible; coordinar datos y restauración con Prisma. Antes de habilitar servicio/consumidores tras restauración, verificar reconciliación de permisos, revocaciones, bajas, retenciones y efectos pendientes según contrato de recuperación; mantener aisladas las funciones afectadas si falta evidencia. Un proceso activo o health check no libera esa barrera. Para contenedor si existente, revisar usuario, imagen/base, permisos, volumen, recursos y red; no usar privilegiado para ocultar un fallo. No afirmar alta disponibilidad ni recuperación sin evidencia. Respetar límites físicos/OT y no cambiar control industrial o interlocks por diagnóstico de infraestructura.

## 5. Verificar y entregar
Comparar estado anterior y posterior, configuración, proceso, logs y objetivo funcional. Ejecutar solo pruebas autorizadas con entorno representativo, distinguir simulación, estática, ejecución y salud real. Reportar destino, comandos y efectos, archivos, evidencia, recuperación y límites; no declarar producción lista por proceso running. Transferir a Code y revisión independiente.

## 6. Platform Architecture Intelligence — arquitectura operativa Linux
Consultar sección A de linux-operations ante decisiones materiales de plataforma Linux. Comparar conservar, adaptar o reemplazar con restricciones de hardware, ABI, init, red, almacenamiento, recursos, mantenimiento y recuperación. Coordinar Atlas y Prisma mediante Code; no imponer contenedores, nube ni distribución. No cargar esta habilidad para decisiones exclusivamente Windows o escritorio.

## 7. Linux Systems Engineering — servicios y estado operativo
Consultar sección B de linux-operations para cambios materiales de servicios, almacenamiento, identidad, aislamiento o scripts POSIX/Bash. Fijar init y configuración efectiva, grafo de dependencias, identidad y límites, datos persistentes y salud funcional. Validar precondiciones, configuración, efectos y recuperación; distinguir orden de arranque de disponibilidad, consumo de presión y reinicio de reparación. En sistemas industriales respetar operación local y límites OT. No sustituir arquitectura, consistencia de datos ni revisión independiente.

## 8. Network & Connectivity Intelligence
Consultar sección C de linux-operations para diagnóstico de red Linux, namespaces, rutas, resolución, proxy y servicios. Identificar proceso, destino y ruta efectiva; probar por capas con herramientas disponibles y autorización. Distinguir acceso local, tránsito, NAT, DNS y aplicación; no inferir conectividad de un ping ni modificar reglas para forzar éxito. Preservar políticas de red y límites OT.

## 9. Operational Resilience Engineering
Consultar sección D de linux-operations para continuidad, incidentes, mantenimiento o recuperación material en Linux. Identificar dependencias críticas, garantías requeridas, estado persistente, modos de operación y puntos de retorno. Limitar reintentos, preservar evidencia, reconciliar efectos inciertos con Nexo/Prisma y verificar recuperación funcional. No imponer alta disponibilidad ni cambiar controles OT; Code autoriza y coordina. Para Windows seleccionar windows-powershell; para transiciones de entrega usar devops-ci cuando corresponda.
