---
name: technology-adaptation
description: "Adapta decisiones e implementación a versiones, APIs, variantes y compatibilidad tecnológica verificadas. Usar cuando la tecnología efectiva, disponibilidad de API o compatibilidad entre componentes sea materialmente incierta. No cargar para operaciones conocidas ni auditoría de seguridad de dependencias."
metadata:
  version: "0.2.1"
  last_modified: "2026-12-01"
---

# Adaptación tecnológica verificable

## Responsabilidad
Code conserva alcance y autorización; especialistas aplican su conocimiento técnico al stack confirmado. Faro contrasta documentación externa cuando autorizado, Forja verifica toolchains y targets, Bastión evalúa cadena de suministro. Project-intelligence establece contexto general; dependency-audit evalúa riesgo; architecture-decisions gobierna cambios estructurales. No sustituir skills de dominio ni conceder permisos.

## 1. Identidad tecnológica mínima
Identificar componente, ecosistema, versión solicitada, resuelta, instalada y efectiva cuando sean pertinentes y distinguibles. Consultar manifiestos, lockfiles, configuración, imports, wrappers, toolchain y artefactos existentes dentro del alcance. Distinguir host de target, build de runtime, versiones por módulo, features, flags, plugins y variantes. No inferir instalación o ejecución por presencia en lockfile. No ejecutar instalación, actualización o resolución mutable por reconocimiento.
- Formular la pregunta de compatibilidad que cambia el encargo y reutilizar identidad, versiones y restricciones ya verificadas. Distinguir origen/paquete, versión o revisión, distribución y variante: forks, backports, parches locales, dependencias de workspace y prereleases pueden diferir aun con igual etiqueta. Si no se conoce versión efectiva, acotar lo que sí demuestra cada fuente; no elegir latest como sustituto.
- Identificar únicamente la cadena material: componente consumidor, contrato/API/ABI, proveedor, resolución y destino. Considerar arquitectura de CPU, sistema operativo, SDK, motor web, compilador y versiones mínimas solo si afectan el resultado. Environment-intelligence determina condiciones efectivas de ejecución; esta habilidad interpreta su compatibilidad sin repetir inventarios.

## 2. Contrastar conocimiento aplicable
Preferir fuentes primarias versionadas: firma/tipos/exportaciones para API, configuración para activación, matriz oficial para soporte declarado, artefacto o prueba autorizada para comportamiento efectivo; complementar con notas de cambios y ejemplos pertinentes. Verificar identidad, revisión, versión servida, canal y plataforma de cada fuente, incluso local o en caché. Un buscador o proveedor documental aporta indicios; documentación actual no acredita una versión antigua ni una API homónima el mismo paquete. Ante discrepancia conservar evidencias y buscar la fuente exacta autorizada, sin inventar precedencia ni extender garantías a otro target. Sin red, usar fuentes locales autorizadas y declarar incertidumbre. No enviar código, inventarios privados o secretos a servicios externos sin autorización.

## 3. Comprobar compatibilidad
Relacionar API y firma con versión, feature, configuración, target, runtime, compilador y dependencias materiales. Distinguir soporte declarado, compatibilidad inferida y comportamiento observado. SemVer, resolución satisfactoria y compilación aislada no garantizan funcionamiento integrado. Examinar cambios incompatibles, deprecaciones, restricciones transitivas y adaptadores existentes solo cuando afecten el encargo. No inventar APIs, flags, versiones ni soporte.
- Evaluar las fronteras afectadas de forma selectiva: resolución de dependencias y restricciones transitivas/peer, compilación y enlace, disponibilidad de API/ABI, ejecución en target, formatos/protocolos y coexistencia entre versiones cuando corresponda. Para APIs condicionales comprobar feature, plugin o permiso requerido; presencia de un símbolo no demuestra habilitación. Distinguir compatible dentro del alcance demostrado, compatible con condiciones, incompatible y desconocido, indicando evidencia y nivel (documental, estático, observado); ausencia de fallo no demuestra soporte.

## 4. Adaptar sin migrar por defecto
Preferir mecanismo compatible ya disponible y convenciones del proyecto. Si no existe, comparar alternativa compatible, adaptador acotado o actualización propuesta con impacto y autorización. No cambiar stack, lockfiles, toolchain, flags de seguridad o requisitos de plataforma sin alcance aprobado. No degradar TLS, integridad o permisos para resolver incompatibilidad. Si falta evidencia material, entregar opción condicionada o elevar bloqueo a Code.
- Conservar contratos, datos y garantías en la adaptación local. Comparar primero uso de mecanismo existente y ajuste reversible; si hace falta adaptador, acotar superficie, compatibilidad y retirada. No introducir capas permanentes, polyfills, duplicación de stacks ni cambios de resolución sin necesidad demostrada. Si el cambio implica migración, ruptura pública o nueva dependencia material, transferir requisitos y evidencia a Code para decisión arquitectónica y revisión de riesgo según alcance; no sustituir architecture-decisions ni dependency-audit.
- Si falta acceso a documentación o runtime, avanzar únicamente en partes independientes con evidencia local suficiente y dejar condicionada la comprobación pendiente; no promover una variante provisional a soporte confirmado ni relajar seguridad para desbloquearla.

## 5. Entregar y mantener vigencia
Entregar en contrato vigente componente, identidad/versiones, origen y fuente exacta, frontera, condición, discrepancias, alternativa y comprobación mínima autorizada. Reutilizar hallazgos y revalidar únicamente el delta de revisión, resolución, versión, configuración/flags, artefacto o target. Distinguir contraste documental, estático y runtime; preservar NOT_RUN. Detener al fundamentar la compatibilidad necesaria, sin exigir proveedor documental, matriz global ni informe separado. No prescribir prueba ni migración fuera del encargo; los constructores y revisores conservan sus responsabilidades.

Ejemplo: en Tauri con frontend y Rust, verificar versiones de CLI, crate, plugin, feature y target antes de recomendar una API IPC; no asumir que una API de otra versión o una compilación desktop funciona en Android. En una aplicación web heredada, que un tipo exista en el SDK actual no acredita que el motor web objetivo implemente esa API: confirmar la versión pertinente y elegir mecanismo compatible antes de proponer actualización.
