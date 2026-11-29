---
name: technology-adaptation
description: "Adapta decisiones e implementación a versiones, APIs, variantes y compatibilidad tecnológica verificadas. Usar cuando la tecnología efectiva, disponibilidad de API o compatibilidad entre componentes sea materialmente incierta. No cargar para operaciones conocidas ni auditoría de seguridad de dependencias."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Adaptación tecnológica verificable

## Responsabilidad
Code conserva alcance y autorización; especialistas aplican su conocimiento técnico al stack confirmado. Faro contrasta documentación externa cuando autorizado, Forja verifica toolchains y targets, Bastión evalúa cadena de suministro. Project-intelligence establece contexto general; dependency-audit evalúa riesgo; architecture-decisions gobierna cambios estructurales. No sustituir skills de dominio ni conceder permisos.

## 1. Identidad tecnológica mínima
Identificar componente, ecosistema, versión solicitada, resuelta, instalada y efectiva cuando sean pertinentes y distinguibles. Consultar manifiestos, lockfiles, configuración, imports, wrappers, toolchain y artefactos existentes dentro del alcance. Distinguir host de target, build de runtime, versiones por módulo, features, flags, plugins y variantes. No inferir instalación o ejecución por presencia en lockfile. No ejecutar instalación, actualización o resolución mutable por reconocimiento.

## 2. Contrastar conocimiento aplicable
Preferir documentación primaria versionada, tipos y código de la versión efectiva, notas de cambios y ejemplos pertinentes. Verificar identidad de biblioteca, versión realmente servida, canal y plataforma; si proveedor devuelve otra versión, marcar discrepancia y buscar evidencia exacta autorizada. No asumir que documentación actual aplica a versión antigua ni que API homónima pertenece al mismo paquete. Si no hay acceso externo, utilizar fuentes locales autorizadas y declarar incertidumbre. No enviar código, inventarios privados o secretos a servicios externos sin autorización.

## 3. Comprobar compatibilidad
Relacionar API y firma con versión, feature, configuración, target, runtime, compilador y dependencias materiales. Distinguir soporte declarado, compatibilidad inferida y comportamiento observado. SemVer, resolución satisfactoria y compilación aislada no garantizan funcionamiento integrado. Examinar cambios incompatibles, deprecaciones, restricciones transitivas y adaptadores existentes solo cuando afecten el encargo. No inventar APIs, flags, versiones ni soporte.

## 4. Adaptar sin migrar por defecto
Preferir mecanismo compatible ya disponible y convenciones del proyecto. Si no existe, comparar alternativa compatible, adaptador acotado o actualización propuesta con impacto y autorización. No cambiar stack, lockfiles, toolchain, flags de seguridad o requisitos de plataforma sin alcance aprobado. No degradar TLS, integridad o permisos para resolver incompatibilidad. Si falta evidencia material, entregar opción condicionada o elevar bloqueo a Code.

## 5. Entregar y mantener vigencia
Registrar identidad y versiones relevantes, fuente exacta, condiciones, discrepancias y comprobación mínima autorizada en contrato vigente. Revalidar solo hechos afectados por cambios de versión, configuración, target o revisión. Distinguir contraste documental, comprobación estática y runtime; preservar NOT_RUN. Detener investigación cuando la compatibilidad necesaria esté suficientemente fundamentada. No exigir proveedor documental, matriz global ni informe separado.

Ejemplo: en Tauri con frontend y Rust, verificar versiones de CLI, crate, plugin, feature y target antes de recomendar una API IPC; no asumir que una API de otra versión o una compilación desktop funciona en Android.
