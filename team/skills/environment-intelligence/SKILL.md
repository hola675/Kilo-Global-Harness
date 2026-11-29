---
name: environment-intelligence
description: "Determina condiciones efectivas de ejecución y adapta el trabajo ante fronteras de entorno, conectividad, permisos o recursos materialmente inciertos. No cargar para operaciones conocidas en entorno estable ni diagnóstico causal especializado."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-29"
---

# Inteligencia del entorno efectivo

## Responsabilidad
Code conserva autorización y reparto; Forja contrasta entorno asignado. Tool-mcp-discovery selecciona herramientas; technology-adaptation verifica compatibilidad tecnológica; resource-optimization optimiza esfuerzo; las skills de plataforma diagnostican y modifican dentro de su alcance. Esta skill determina condiciones de ejecución, no concede permisos ni sustituye esas responsabilidades.

## 1. Identificar frontera
Confirmar dónde se ejecuta cada operación: host, sesión, shell, usuario efectivo, contenedor, remoto, CI o dispositivo target, raíz y mounts pertinentes. Distinguir entorno del agente del producto y de otros especialistas. No inferir acceso al host por acceso al contenedor ni identidad por nombre de ruta. No asumir que configuración declarada está aplicada o que hooks de inicialización terminaron.

## 2. Comprobar condiciones materiales
Consultar evidencia existente y efectuar únicamente comprobaciones autorizadas, proporcionales y de bajo impacto. Distinguir herramienta instalada, resoluble, operativa y autorizada; comprobar ejecutable y shell efectivos si importan. Identificar límites efectivos de CPU, memoria, disco, tiempo y concurrencia frente a capacidad nominal. No inventariar todo el sistema, volcar variables de entorno, secretos o datos de terceros. No ejecutar hooks, instalar, elevar privilegios ni modificar configuración para descubrir capacidades.

## 3. Conectividad situada
Si es requisito, distinguir DNS, ruta, proxy efectivo por proceso, transporte, TLS y respuesta de aplicación para destino autorizado. Una conexión local o una respuesta de otro proceso no acredita acceso del gestor de paquetes. Diferenciar caché disponible de acceso remoto y red restringida de ausencia total de red. No escanear redes, extraer credenciales, cambiar proxy, desactivar TLS o eludir controles. Remitir diagnóstico causal a especialista competente.

## 4. Adaptar el encargo
Separar trabajo viable ahora, trabajo condicionado y bloqueo material. Preferir alternativas locales autorizadas, lectura estática, caché verificada y tareas independientes; no sustituir una prueba obligatoria por revisión documental. Ajustar propuesta de concurrencia a límites efectivos mediante Code. Ante interrupción, preservar estado y evidencia mediante contrato vigente; no repetir operaciones de efecto incierto. No iniciar contenedores, trasladar datos, cambiar entorno o adquirir recursos sin autorización.

## 5. Vigencia y entrega
Comunicar frontera, condiciones relevantes, evidencia, restricciones, incógnitas y alternativa viable. Revalidar solo condiciones afectadas por cambio de sesión, usuario, red, configuración, carga o destino. No transferir permisos ni resultados entre entornos sin comprobar equivalencia material. Detener reconocimiento al disponer de condiciones suficientes; declarar NOT_RUN o BLOCKED según corresponda, sin inventar PASS.

Ejemplo: un gestor de paquetes sin acceso TLS puede coexistir con navegador conectado; continuar revisión estática autorizada y registrar compilación bloqueada, sin alterar certificados ni proxy.
