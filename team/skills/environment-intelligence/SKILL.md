---
name: environment-intelligence
description: "Determina condiciones efectivas de ejecución y adapta el trabajo ante fronteras de entorno, conectividad, permisos o recursos materialmente inciertos. No cargar para operaciones conocidas en entorno estable ni diagnóstico causal especializado."
metadata:
  version: "0.2.1"
  last_modified: "2026-12-01"
---

# Inteligencia del entorno efectivo

## Responsabilidad
Code conserva autorización y reparto; Forja contrasta entorno asignado. Tool-mcp-discovery selecciona herramientas; technology-adaptation verifica compatibilidad tecnológica; resource-optimization optimiza esfuerzo; las skills de plataforma diagnostican y modifican dentro de su alcance. Esta skill determina condiciones de ejecución, no concede permisos ni sustituye esas responsabilidades.

## 1. Identificar frontera
Partir de la operación y condiciones necesarias; reutilizar identidad del proyecto y observaciones vigentes. Confirmar origen del proceso, destino, identidad efectiva, shell, sesión, raíz/mounts y frontera host, contenedor, remoto, CI o dispositivo target pertinentes. Distinguir entorno del agente, producto y otros especialistas. Ruta homónima, usuario nominal, sesión conectada, permiso o configuración declarados no acreditan equivalencia, acceso al host ni hooks completados. Resolver frontera incierta antes de una acción con efectos; preservar trabajo independiente.

## 2. Comprobar condiciones materiales
Consultar evidencia existente y efectuar únicamente comprobaciones autorizadas, proporcionales y de bajo impacto. Distinguir herramienta instalada, resoluble, operativa y autorizada; comprobar ejecutable y shell efectivos si importan. Identificar límites efectivos de CPU, memoria, disco, tiempo y concurrencia frente a capacidad nominal. No inventariar todo el sistema, volcar variables de entorno, secretos o datos de terceros. No ejecutar hooks, instalar, elevar privilegios ni modificar configuración para descubrir capacidades.
- Diferenciar recursos físicos, asignados, disponibles y límites efectivos por proceso, sesión o contenedor. Considerar presión de memoria, almacenamiento y cuotas, duración disponible, alimentación, suspensión y estabilidad de conexión únicamente si afectan el encargo. No inventar telemetría ni extrapolar una observación puntual a capacidad sostenida. Usar restricciones comunicadas por el operador como tales, no como mediciones verificadas.
- Comprobar solo precondiciones materiales de la operación: lectura/escritura autorizada, shell y directorio efectivos, acceso al destino, disponibilidad de herramienta y recursos. Distinguir permiso del motor, autorización del operador, permisos del sistema y del proveedor; un rechazo no autoriza cambiar identidad, ruta, herramienta o entorno para eludirlo. Tool-mcp-discovery resuelve alternativas de capacidad; technology-adaptation interpreta compatibilidad de versiones y targets.

## 3. Conectividad situada
Si es requisito, distinguir DNS, ruta, proxy efectivo por proceso, transporte, TLS y respuesta de aplicación para destino autorizado. Una conexión local o una respuesta de otro proceso no acredita acceso del gestor de paquetes. Diferenciar caché disponible de acceso remoto y red restringida de ausencia total de red. No escanear redes, extraer credenciales, cambiar proxy, desactivar TLS o eludir controles. Remitir diagnóstico causal a especialista competente.
- Identificar la combinación proceso/destino/ruta de acceso y momento de observación; distinguir configuración de proxy del sistema, del proceso, de la herramienta y túnel efectivo cuando sean pertinentes, sin exponer credenciales. Una respuesta HTTP, éxito de DNS o conexión a puerto no acredita descarga, autenticación ni operación completa. Ante acceso intermitente, separar último éxito confirmado de disponibilidad actual. Usar comprobaciones mínimas autorizadas al destino necesario, sin sondas masivas ni reintentos indiscriminados.

## 4. Adaptar el encargo
Clasificar cada parte como ejecutable en condiciones observadas, condicionada a una precondición concreta o bloqueada. Preferir alternativas locales autorizadas, lectura estática, caché verificada y tareas independientes; no sustituir prueba obligatoria por revisión documental. No iniciar contenedores, trasladar datos, cambiar entorno o adquirir recursos sin autorización.
- Para red limitada, distinguir artefactos locales de identidad/integridad verificadas, documentación en caché y dependencias ausentes; no confundir caché con instalación reproducible ni modo offline con garantía de integridad. No introducir sincronización, descargas o infraestructura nueva por rutina. Con tiempo o alimentación limitados, priorizar unidades completas y verificables y comunicar a Code dependencias y oportunidades de trabajo independiente; resource-optimization decide mejoras de esfuerzo y team-coordination conserva ejecución y concurrencia.
- Ante suspensión, cambio de sesión o corte probable, preservar referencias, última operación confirmada y efectos inciertos en el contrato vigente; team-context-recovery gestiona continuidad cuando sea necesaria. No declarar checkpoint persistido sin evidencia, ni repetir publicación, escritura, instalación o transacción hasta conciliar su resultado. No imponer un registro nuevo ni prometer ejecución en ausencia de capacidad.

## 5. Vigencia y entrega
Entregar en contrato vigente frontera, condición requerida, ámbito/proceso/destino, evidencia y vigencia, restricciones, incógnitas y siguiente acción viable. Revalidar solo condiciones afectadas por cambios de sesión, usuario, red, configuración, carga o destino; no transferir permisos ni resultados entre entornos sin equivalencia material. Distinguir observación directa, declaración del operador, inferencia y desconocido; sanitizar rutas, identificadores y datos sensibles cuando no sean necesarios. No repetir inventario ni pruebas válidas. Si una comprobación obligatoria no pudo ejecutarse por una condición material, reportar la causa observada y el estado de la comprobación sin atribuir éxito. Detener reconocimiento al disponer de condiciones suficientes; declarar NOT_RUN o BLOCKED según corresponda, sin inventar PASS.

Ejemplo: un gestor de paquetes sin acceso TLS puede coexistir con navegador conectado; continuar revisión estática autorizada y registrar compilación bloqueada, sin alterar certificados ni proxy. Si un operador anuncia una ventana breve de alimentación, priorizar lectura, cambios pequeños y verificación autorizada que pueda completarse; si se interrumpe una publicación, confirmar primero su estado real antes de repetirla.
