---
name: desktop-tauri
description: "Diseña, implementa y diagnostica la integración nativa, compilación y distribución de aplicaciones Tauri confirmadas: Rust, WebView, IPC, permisos, plugins, recursos, escritorio y targets móviles. Usar ante cambios materiales de puente nativo, capacidades, entorno o empaquetado Tauri. No cargar para sitios web, aplicaciones no Tauri, diseño visual aislado, reglas de dominio ni automatización CI genérica."
metadata:
  version: "0.3.0"
  last_modified: "2026-11-30"
---

# Tauri: integración nativa y compatibilidad real

## Alcance
Forja posee plataforma, configuración y empaquetado asignados; Nexo posee casos de uso y contratos, Lumen interfaz y comportamiento accesible, Prisma persistencia, Atlas decisiones transversales. Code asigna y acepta. Tauri solo si proyecto/operador lo ha seleccionado. No migrar Electron/web u otro stack por preferencia. No conceder acceso a dispositivo, instalación, red, firma, publicación ni permisos.

## 1. Identificar proyecto y targets
Inspeccionar versiones efectivas de Tauri, CLI, Rust, Cargo, frontend, plugins, lockfiles, configuración y targets; identificar arquitectura, SO, WebView, toolchain, SDK/NDK/JDK según destino y recursos disponibles. No inferir target Android por compilar escritorio ni compatibilidad histórica por WebView actual. Leer documentación primaria correspondiente a la versión real. Consultar [perfiles nativos](references/native-platforms.md) ante cambio material de plataforma, IPC, plugin o distribución, si lectura autorizada; si no, declarar límite. Preservar stack y configuración aprobados.

## 2. Integración y autoridad
Mantener la interfaz web desacoplada de I/O y de privilegios mediante contratos tipados; coordinar reglas y efectos con Nexo. Usar comandos registrados y errores serializables conforme API real; validar entradas, rutas, tamaños y autorización del lado nativo. No considerar origen WebView, nombre de comando o ocultación de botón como autorización. Revisar exposición efectiva de comandos propios y plugins, scopes y capacidades combinadas de ventanas/webviews, orígenes locales/remotos y CSP; capacidades no sustituyen controles de negocio. No habilitar shell arbitrario, acceso general a filesystem, contenido remoto privilegiado o permisos amplios para resolver un error. Mantener tareas costosas fuera del hilo UI según runtime; tratar cancelación, estado y errores sin confirmar efectos inciertos.

## 3. Construir para plataforma real
Seleccionar plugin o adaptador solo por necesidad y soporte de versión/target; evaluar licencia, mantenimiento, permisos y alternativa nativa existente. Separar Windows/Linux/Android cuando difieren rutas, APIs, ABI, ciclo de vida, acceso a archivos o capacidades. Para hardware (impresora, escáner, periférico), identificar fabricante/protocolo/SDK, versión y permiso antes de declarar integración; no inventar API ni probar acciones físicas sin autorización. Mantener fallback explícito para capacidad ausente; no simular éxito en producción.
Diagnosticar por etapa: resolución de paquetes, TLS/proxy, compilación frontend, Cargo, linker/SDK, generación nativa, empaquetado e instalación. Separar lockfile y caché; no desactivar TLS, actualizar dependencias, limpiar cachés o reinstalar toolchain por rutina. Offline solo con dependencias requeridas disponibles y verificación real. No modificar configuración global sin autorización específica.

## 4. Distribución y recuperación
Mantener identidad de aplicación, versión, rutas de datos y compatibilidad con instalación previa. Elegir artefacto por target y canal, revisar firmas, permisos, actualización, migración de datos y reversión con Prisma. Proteger claves y no generarlas, firmar, instalar o publicar sin autorización pertinente. Build correcto no acredita instalación ni dispositivo. No borrar estado de usuario o desinstalar versiones ajenas para probar.

## 5. Verificar y entregar
Separar validación de configuración, frontend, Rust, IPC permitido/denegado, build del target, instalación/arranque y comportamiento nativo. Probar con dispositivos/entorno autorizados, registrar motor real, target, revisión y evidencia; no inferir Android antiguo de navegador moderno, ni prueba física de mock. Informar comandos realmente ejecutados, artefactos/hashes, límites, riesgos y recuperación a Code. Mantener NOT_RUN/BLOCKED cuando falte capacidad. No auto-certificar.

## 6. Native Desktop Engineering — integración y ciclo de vida
Consultar sección A de native-platforms ante cambios materiales de integración nativa. Definir matriz por target y capacidad, contrato IPC y autorización efectiva, ciclo de vida, recursos, errores y recuperación. Separar adaptadores por plataforma solo cuando exista diferencia material; preservar contrato de dominio. Verificar compatibilidad de WebView, ABI y periféricos reales; coordinar Lumen, Nexo y Prisma mediante Code. No instalar, firmar, publicar ni ejecutar acciones físicas sin autorización específica.

## 7. Release & Distribution Engineering — empaquetado nativo Tauri
Consultar sección B de native-platforms para paquete, instalador y actualización material de un producto Tauri confirmado. Definir target y formato soportado por versión/toolchain, identidad estable, prerrequisitos, firma, rutas de datos, actualización y retirada. Coordinar devops-ci para identidad de release y promoción; no cargarla por un problema puramente nativo si no existe decisión de entrega transversal. Verificar instalación y actualización por target; conservar datos con Prisma y exigir autorización específica antes de firmar, instalar o publicar.
