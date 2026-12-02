---
name: devops-ci
description: "Diseña, implementa y revisa compilación reproducible, pipelines CI/CD, artefactos, distribución y despliegue: dependencias fijadas, permisos, procedencia, gates, entornos, recuperación y cadena de suministro. Usar ante cambios o fallos materiales de build, dependencias, workflow, empaquetado transversal o entrega. No cargar para diagnóstico local ajeno a build/dependencias, lógica de negocio, instalación no autorizada ni elegir infraestructura por moda."
metadata:
  version: "0.5.1"
  last_modified: "2026-12-01"
---

# Entrega reproducible y segura

## Alcance
Forja posee build, pipeline y distribución asignados; Code acepta y autoriza publicación/despliegue, Bastión revisa cadena de suministro, Veritas evidencia, Atlas topología, Prisma migración y recuperación de datos. No conceder secretos, permisos, publicación, push, despliegue, instalación o cambios de infraestructura. Un PR o build verde no es autorización de release.

## 1. Fijar contrato de entrega
Identificar revisión, plataforma, runner/imagen, runtime y toolchain, gestores y lockfiles, targets y entornos, triggers, consumidor de artefacto, gates, firma/procedencia y recuperación. Inspeccionar workflow/config existente; no imponer Docker, Kubernetes, cloud, servicio CI o estrategia de rollout. Consultar [inteligencia de entrega](references/delivery-intelligence.md) ante cambio material de pipeline, permisos o distribución si lectura autorizada; si no, declarar límite. Definir mínimo suficiente y conservar convenciones.

## 2. Construir y comprobar
Fijar versiones y resolución según ecosistema, usar lockfiles sin regenerarlos para ocultar fallo, separar caché de evidencia y artefacto. Comprobar origen/integridad de dependencias y herramientas según riesgo; no inventar licencia ni reproducibilidad byte a byte. Aislar etapas necesarias (validación, build, prueba, empaquetado), códigos de salida y condiciones; no marcar pruebas omitidas como PASS. No ocultar fallos mediante continue-on-error salvo tolerancia expresa y resultado diferenciado. Vincular artefacto a revisión, target, entorno y hash; diferenciar build, instalación, firma y ejecución. Para red limitada usar cachés y artefactos autorizados verificables; no desactivar TLS ni descargar fuera de contrato.

## 3. Confianza y permisos
Separar entradas no confiables de jobs privilegiados y secretos. En GitHub Actions fijar acciones de terceros a SHA completo de procedencia comprobada, mínimo permiso por job, y revisar triggers (incluidos pull_request_target/workflow_run) para no ejecutar código de PR no confiable con credenciales, artefactos o cachés privilegiados. Tratar título/branch/input como datos, no interpolarlos directamente en script. No imprimir secretos ni confiar solo en masking. Revisar runners persistentes, contaminación entre jobs, permisos OIDC y entorno de despliegue si aplica. No exponer claves a pruebas ni generar credenciales.
Separar construcción de publicación/despliegue; promover artefacto exacto verificado, con origen confiable, revisión, target, digest y aprobación vigentes; si firma o empaquetado modifica bytes, tratar salida final como objeto distinto, comprobar procedencia desde entrada aceptada, identidad, firma y verificaciones afectadas antes de promover. No reconstruir silenciosamente ni trasladar PASS a otro objeto. Exigir autorización específica vigente para activar publicación, firma con claves, despliegue o migración productiva; no crear trigger que los ejecute implícitamente sin aprobación.

## 4. Transición y recuperación
Elegir entrega simple, staged, rolling o canary solo por requisito operativo y soporte, no universal. Definir compatibilidad de datos, precondiciones, salud funcional, condición de parada y recuperación, con Prisma/Nexo; verificar identidad, estado real y exclusión del escritor previo tras interrupción, o repetición segura efectiva con identidad estable, antes de reintentar una publicación, migración o despliegue; mantener bloqueado el alcance incierto. Tras restauración aplicar barrera de retorno de datos antes de habilitar consumidores; revertir binario no revierte efectos de datos. Proteger versiones previas autorizadas y no borrar artefactos ajenos. Separar plan, simulación, ejecución y resultados observados; no prometer downtime cero, SLO o rollback sin prueba representativa.

## 5. Verificar y entregar
Validar YAML/expresiones/semántica y permisos con medios existentes autorizados; no instalar linter por defecto. Contrastar eventos, rama/revisión, versiones, exit codes, escenarios de PR no confiable, ausencia de secretos y gates. Verificar artefactos y pruebas por target si ejecutados; no declarar release por análisis estático. Entregar archivos, identidad de build, resultados/omisiones, riesgos y recuperación a Code. No auto-certificar.

## 6. Build & Dependency Engineering
Consultar sección A de delivery-intelligence para construcción local o CI y resolución de dependencias materiales. Identificar gestor, toolchain, target, entradas, lockfile y fuentes efectivas; separar resolución, descarga, preparación, compilación, enlace y empaquetado. Comparar caché fría/caliente solo en condiciones controladas, no borrar caché compartida por defecto. Verificar reproducibilidad según alcance, sin confundir resolución fija con binarios idénticos. Cargar desktop-tauri solo si hay integración nativa Tauri material y habilidades de host si el fallo es operativo. No instalar CI para resolver build local ni alterar lockfile sin justificación y autorización de alcance.

## 7. DevOps & CI/CD Intelligence
Consultar sección B de delivery-intelligence para diseño y diagnóstico material de pipelines. Definir grafo de jobs y estados de gates por revisión/target, dependencias, concurrencia, presupuesto de runners y confianza. Paralelizar solo trabajos independientes; no cancelar publicaciones o mutaciones en curso sin protocolo seguro. Conservar evidencia de fallos, omisiones y cancelaciones; un job omitido no acredita aceptación. Separar CI sin privilegios de promoción autorizada y revisar procedencia de artefactos/cachés. Coordinar con Code, Bastión y Veritas; no añadir proveedor, contenedores ni disparadores productivos por defecto.

## 8. Release & Distribution Engineering
Consultar sección C de delivery-intelligence ante preparación, promoción, distribución offline, actualización o retirada material. Definir identidad de release, versión, revisión, target, manifiesto, dependencias, procedencia, hashes y evidencias de compatibilidad; separar artefacto final firmado de entradas sin firma. Promover únicamente artefactos autorizados y verificables. No reutilizar versiones para contenido distinto ni sobrescribir releases ajenas. Coordinar esquema de datos y retorno con Prisma; usar desktop-tauri para detalles nativos Tauri y windows-powershell para automatización Windows pertinente. No publicar ni firmar por lectura de esta referencia.

## 9. Operational Resilience Engineering — transición y recuperación de entrega
Consultar sección D de delivery-intelligence para despliegue, mantenimiento, recuperación de cambios o continuidad de pipeline material. Fijar precondiciones, estado previo, artefactos autorizados, checkpoints, señales de parada, reconciliación y retorno; preservar compatibilidad y datos con Prisma/Nexo. No confundir retorno del binario con recuperación funcional. Usar habilidades de host o Tauri solo cuando su ámbito sea material. No ejecutar incidentes, publicar ni desplegar sin autorización específica.
