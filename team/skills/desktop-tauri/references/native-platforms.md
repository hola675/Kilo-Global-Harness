# Forja Platform Intelligence — plataformas Tauri y puentes nativos
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia bajo demanda de desktop-tauri; no instala ni autoriza. Elegir por proyecto, target, versión y hardware comprobados, no por moda.

| ID | Contexto | Decisión y límite |
|---|---|---|
| FP01 | Windows escritorio | WebView2 real, arquitectura, toolchain/linker, permisos y empaquetado; no inferir presencia por PATH |
| FP02 | Linux escritorio | Distro, WebKitGTK y dependencias de sistema compatibles; no aplicar comandos de otra distro |
| FP03 | Android | API/ABI, WebView, SDK/NDK/JDK y ciclo de vida; probar dispositivo real si autorizado |
| FP04 | Periférico/TPV | Adaptador específico confirmado, protocolo y errores; no prometer impresión o lectura por mock |
| FP05 | IPC y plugins | Registro de comandos, tipos, scopes y autorización nativa; capacidad mínima por origen/ventana |
| FP06 | WebView limitado | Alternativa compatible, misma semántica, sin imponer actualización; identificar motor real |
| FP07 | Red irregular | Resolver por capa y proceso, dependencias fijadas/caché aprobada; offline no descarga faltantes |
| FP08 | Distribución | Identidad, firma, arquitectura, instalación y recuperación; no publicar por build verde |

## Evidencias discriminantes
Tauri 2: comprobar la configuración efectiva y permisos combinados; revisar exposición de comandos propios además de plugins y scopes. Comandos registrados, autorización por operación y validación de ruta en Rust; permisos UI o CSP no garantizan autoridad. Verificar contenido remoto y origen real, no habilitar comodines para solucionar fallos. Para WebView antiguo documentar características y fallback con Lumen; probar la versión real si se pretende certificar. En Android comprobar API mínima y máxima necesaria, ABI, permisos y compatibilidad de SDK/plugin, sin deducir éxito de compilación Windows.
Cargo: lockfiles y versión efectiva; distinguir resolución, descarga, compilación y enlace. Registrar endpoint y error sanitizado; proxy por proceso, DNS, CA y TLS sin exponer credenciales ni desactivar verificación. Modo locked no implica offline; offline requiere caché suficiente y puede fallar. No borrar caché ni cambiar lockfile para ocultar fallo. Preparación/instalación solo por permiso explícito.
Entrega: matriz target/versión/capacidad/estado, pruebas separadas por capa, archivo/hashes cuando existan, fallbacks y bloqueos. No declarar compatible una plataforma no ejecutada.
