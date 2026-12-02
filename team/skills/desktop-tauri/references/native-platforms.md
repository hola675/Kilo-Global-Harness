# Forja Platform Intelligence — plataformas Tauri y puentes nativos
Versión del archivo: 0.3.1 | Última modificación: 2026-12-01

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

## A. Native Desktop Engineering — integración nativa verificable 0.1.0

### Matriz de plataforma y capacidad
Registrar versión efectiva de Tauri/CLI/Rust, target triple o ABI, SO/API, WebView real, toolchain, linker, SDK/NDK/JDK cuando corresponda, dependencias nativas y límites de memoria/almacenamiento. Windows: distinguir arquitectura del ejecutable, WebView2 y canal de distribución. Linux: verificar WebKitGTK, libc y dependencias de la distro objetivo. Android: distinguir minSdk, targetSdk y compileSdk, ABI, WebView instalado, permisos y restricciones de ciclo de vida. No inferir compatibilidad por versión del SO ni por build de otro target. Para hardware limitado, acordar presupuesto de recursos y características con Lumen; medir en dispositivo representativo, sin inventar umbrales.

### Fronteras nativas e IPC
Mantener DTO y errores versionados según contrato, validar tamaño, tipo, identidad y ámbito en Rust; comprobar permisos efectivos por ventana/webview y origen, scopes de plugins y autorización de negocio por operación. No exponer ejecución arbitraria, rutas libres ni secretos al frontend. Resolver rutas con APIs soportadas y comprobar frontera real, enlaces y carreras cuando sean materiales. Evitar bloqueo del hilo UI, trabajo ilimitado y eventos sin propietario; definir cancelación, timeout y limpieza de listeners. Cancelar espera, cerrar ventana o recrear proceso móvil no demuestra cancelar efecto: conservar identidad y reconciliar con Nexo/Prisma. No habilitar reenvío hasta acreditar ausencia sin ejecutor previo capaz de producirlo o deduplicación efectiva de la misma identidad/intención vigente, con autorización actual. No ampliar capacidades para corregir un error de acceso.

### Ciclo de vida y adaptadores
Distinguir inicio frío, suspensión/reanudación, cierre, recreación de ventana y muerte de proceso móvil. Persistir estado necesario con Prisma; no depender de memoria o evento de cierre para durabilidad. Para impresoras/escáneres/TPV verificar modelo, protocolo, SDK, permiso y disponibilidad; encapsular diferencias en adaptador con estados no disponible, rechazado, confirmado e incierto según contrato. Mock solo acredita contrato simulado; no emitir acciones físicas sin autorización. Mantener fallback explícito, sin éxito falso ni degradación silenciosa de garantías.

### Construcción, distribución y oráculos
Separar resolución y descarga, frontend, Rust, enlace, paquete, firma, instalación, arranque y prueba funcional. Conservar identidad, rutas de datos, permisos y compatibilidad de actualización; acordar migración y retorno con Prisma. Probar IPC válido y denegado, payload inválido, capacidad ausente, reinicio durante operación, WebView objetivo y consumo representativo según impacto. Registrar revisión, target, dispositivo, versiones, hashes de artefactos si existen y resultado por capa. No declarar soporte de Android antiguo, Windows o Linux sin evidencia correspondiente. NOT_RUN/BLOCKED si falta dispositivo, toolchain o autorización; no cambiar lockfiles, desactivar TLS, instalar SDK ni publicar por consultar esta referencia.

## B. Release & Distribution Engineering — paquetes nativos 0.1.0

### Matriz de formatos y prerrequisitos
Comprobar versión efectiva de Tauri y CLI, configuración de bundle, target, SO/ABI y herramientas disponibles; no inferir formatos soportados por analogía. Windows: comparar MSI, instalador NSIS/EXE o portable solo si el contrato lo admite; distinguir binario EXE de instalador EXE, alcance usuario/equipo, elevación y WebView2 existente o prerrequisito distribuido conforme licencia y soporte. Linux: elegir formatos admitidos (p. ej. deb, rpm, AppImage) según distro, ABI, WebKitGTK y bibliotecas; no prometer portabilidad universal. Android: distinguir APK instalable y AAB para canal compatible, ABI, API, identidad del paquete, versionCode/versionName y continuidad de firma; no tratar AAB como APK directamente instalable. Si otros targets están aprobados, consultar requisitos reales de firma, permisos y notarización cuando aplique. Un paquete generado no prueba instalación ni soporte del dispositivo.

### Actualización y propiedad
Conservar identificador de aplicación, rutas de datos y alcance de instalación. Verificar compatibilidad del actualizador/plugin, formato, canal, manifiesto y firma según versión efectiva; distinguir firma del actualizador de firma de plataforma. No exponer claves ni incorporar secretos a bundle; no regenerar identidad de firma sin plan explícito. Para Android, verificar compatibilidad de firma y política de versión del canal; no desinstalar versión existente para ocultar error de actualización. Para cualquier target, comprobar identidad, canal, versión y procedencia del paquete final, rechazar actualizaciones no autorizadas y evitar downgrade que reintroduzca vulnerabilidad o esquema incompatible; retorno solo por vía soportada y autorizada con datos compatibles. Para escritorio, definir comportamiento ante proceso activo, bloqueo de archivo, espacio insuficiente y reinicio; no asumir actualización atómica. Para portable, declarar dónde quedan datos/configuración y propiedad real; no prometer cero escritura sin evidencia. Coordinar Prisma para migración y retorno; no borrar datos por defecto. Distribución offline requiere prerrequisitos comprobados y prueba sin red en entorno autorizado.

### Oráculos nativos
Probar instalación limpia y actualización desde versión soportada, firma/paquete inválido, ABI incorrecta, dependencia faltante, interrupción y retirada preservando datos según contrato. Verificar identidad del paquete final, hash, versión efectiva, arranque y objetivo funcional en dispositivo autorizado; no deducir compatibilidad Android de Windows ni instalación de compilación. Entregar matriz por target y canal, artefactos y estado, requisitos, evidencias, recuperación y NOT_RUN/BLOCKED. No instalar SDK, firmar, publicar, actualizar ni retirar software real por leer esta referencia.
