---
name: dependency-audit
description: "Audita defensivamente dependencias, versiones resueltas, lockfiles, artefactos, procedencia, licencias, avisos de vulnerabilidad y cadena de suministro. Usar al introducir, actualizar o revisar componentes con riesgo material, alertas o distribución. No cargar para instalar o actualizar paquetes automáticamente, modelar amenazas sin componente afectado, revisar código general o escanear por rutina."
metadata:
  version: "0.2.2"
  last_modified: "2026-12-01"
---

# Auditoría de dependencias y procedencia

## Alcance
Bastión evalúa sin editar objeto, lockfiles ni pruebas; Forja/constructor autorizado implementa remediación, Faro contrasta fuentes/licencias cuando necesario, Code acepta y asigna. No conceder instalación, ejecución de scripts, red, acceso a secretos, publicación ni actualización. No enviar inventarios privados a servicios externos sin autorización. No sustituir revisión de seguridad integral ni asesoramiento jurídico.

## 1. Identificar inventario real
Recuperar revisión, entorno, ecosistema, gestor/versión, manifiestos, lockfiles, árbol resuelto cuando disponible, dependencias directas/transitivas, dev/build/runtime, targets, componentes nativos, imágenes/acciones y artefactos distribuidos. Distinguir versión solicitada, resuelta y realmente desplegada; no inferir árbol completo por manifiesto. Inspeccionar fuentes, integridad, firma/procedencia si aplica, scripts de instalación y permisos sin ejecutarlos. Consultar [inteligencia de cadena de suministro](references/supply-chain-intelligence.md) si riesgo material y lectura autorizada; declarar alcance incompleto.

## 2. Contrastar riesgo y avisos
Usar fuentes primarias verificables y avisos del ecosistema/fabricante, OSV u otros mecanismos pertinentes. Fijar ID, paquete/ecosistema, rango afectado, versión resuelta, fecha/frescura y fuente; verificar aliases, prerelease, backports, forks y condiciones del aviso cuando material. No confundir igualdad de nombre o versión textual con identidad. Separar coincidencia de versión, presencia en artefacto, exposición/alcanzabilidad y explotación demostrada; falta de evidencia de alcanzabilidad no equivale a no afectado. Priorizar por impacto, configuración, privilegios, uso y mitigación verificables, sin inventar CVSS. Revisar procedencia de acciones/paquetes, scripts, cambios de propietario, integridad y permisos cuando existan señales; hash acredita identidad relativa a referencia confiable, no seguridad.

## 3. Evaluar herramientas sin ampliación
Preferir inventario y herramientas existentes aprobadas. Antes de escanear verificar versión, cobertura (ecosistemas/lockfiles/targets), base de avisos y fecha, efectos, red, datos enviados y permiso. No descargar bases, instalar scanners, ejecutar instaladores ni subir SBOM sin autorización. Si escáner falta, usar inspección documental y marcar cobertura parcial; salida limpia no prueba ausencia de vulnerabilidades. Si hay licencia o procedencia dudosa, registrar texto/fuente y solicitar contraste, no inferir autorización legal. No ocultar alerta con exclusión genérica.

## 4. Proponer remediación proporcional
Comparar conservar con control verificable, actualizar versión compatible mínima, sustituir o retirar componente no necesario; evaluar dependientes, API/ABI, lockfile, targets, licencias, datos, rendimiento y recuperación. No actualizar todo a latest, forzar resolución o regenerar lockfile para silenciar aviso. Si no hay fix, indicar mitigación verificable o riesgo pendiente y condiciones de revisión; aceptación residual explícita por Code/operador autorizado, con alcance/fecha/criterio de vencimiento. No tratar aceptación como falso positivo. Remediación por escritor asignado y permiso específico cuando corresponda.

## 5. Verificar y entregar
Registrar componente y versión, origen/identidad, aviso y fuente, evidencia de afectación/exposición, severidad contextual, recomendación y compatibilidad, pruebas/escaneos reales y límites. En revalidación comprobar versión resuelta/artefacto y garantía afectada, no solo manifiesto; contrastar regresiones y dependencias relevantes según focused-testing. No certificar por scanner limpio, firma o actualización. Entregar a Code, archivos modificados ninguno como revisor; no publicar hallazgos sensibles ni activar release.

## 6. Selección contextual — Software Supply Chain Security
Consultar [supply-chain-intelligence](references/supply-chain-intelligence.md), sección A, solo por subsección pertinente; recuperar encabezados/rangos si la capacidad de lectura autorizada lo permite. No cargar todo por rutina; si falta acceso parcial, declarar límite. Distinguir carga nativa, consulta, decisión y evidencia. Selección canónica:

| Necesidad material | Subsección |
|---|---|
| Identidad, origen, licencia y admisión | A1 |
| Resolución, lockfiles, targets y reproducibilidad | A2 |
| Avisos, exposición, CVSS/EPSS/KEV y prioridad | A3 |
| SBOM/VEX, firma, SLSA y procedencia | A4 |
| CI/CD, distribución e instaladores/actualizaciones | A5 |
| Agentes, skills, plugins y MCP como componentes | A6 |
| Remediación, excepciones, escáneres y privacidad | A7 |
| Oráculos defensivos y fuentes contextuales | A8–A9 según necesidad |

No confundir firma, hash, lockfile, SBOM o build verde con inocuidad, reproducibilidad o conformidad SLSA. Si cambia frontera/autoridad además del componente, combinar con threat-modeling solo para garantía distinta y reutilizar evidencia. QS08/QS09; QS06/QS07 según impacto, sin crear casos. No ejecutar builds, instalaciones, scripts, escaneos externos, actualizaciones ni publicación por revisión. Code asigna escritor, Forja entrega, Faro contrasta fuentes y Veritas conserva el dictamen técnico de calidad; Code acepta dentro de autorización. No modificar objeto, pruebas, lockfiles, configuración, permisos o gates; no declarar certificación ni aceptar riesgo sin autoridad.
