---
name: threat-modeling
description: "Evalúa arquitectura y aplicaciones, modela amenazas y revisa defensivamente cambios de fronteras de confianza, activos, identidades, permisos, flujos de datos, agentes y MCP. Usar ante diseño nuevo o cambio material de exposición, autorización, privilegios o efectos sensibles para derivar controles y criterios verificables. No cargar para cambios triviales sin impacto, escaneo de paquetes aislado, implementar controles o pruebas intrusivas."
metadata:
  version: "0.11.0"
  last_modified: "2026-11-30"
---

# Modelado de amenazas orientado a controles verificables

## Alcance
Bastión analiza y revisa sin editar objeto ni pruebas; Atlas incorpora decisiones, constructores implementan controles, Code asigna y acepta riesgos dentro de autorización. secure-development conserva reglas de construcción; dependency-audit profundiza cadena de suministro. No conceder permisos, acceder a datos reales, explorar sistemas ajenos o realizar explotación. Validación activa solo defensiva, focalizada y en entorno descartable expresamente autorizado.

## 1. Delimitar sistema y activos
Recuperar objetivo, revisión, actores, activos, operación sensible, flujos, almacenamiento, dependencias, entornos, frontera de confianza y privilegios efectivos. Diferenciar permisos declarados, autorización real y efectos; mapear entrada, transformación, destino, identidad y autoridad. Distinguir datos públicos, privados y secretos según contrato, sin abrir valores innecesarios. No asumir red interna confiable, sandbox por contrato ni identidad por parámetro. Consultar [inteligencia de amenazas](references/threat-intelligence.md) en cambios materiales cuando lectura autorizada; elegir categorías útiles, no ritual.

## 2. Identificar amenazas relevantes
Responder qué protegemos, qué puede fallar o abusarse, qué control reduce riesgo y cómo comprobarlo. Considerar suplantación, alteración, falta de trazabilidad, divulgación, indisponibilidad y elevación de privilegios (STRIDE si útil), privacidad, abuso de negocio y fallo parcial. Para agentes/MCP incluir contenido externo no confiable, confusión de autoridad, herramienta y argumentos/destino efectivos, scopes, sesión, servidor, exposición y efectos de llamadas. Documentar hipótesis y condiciones necesarias, no instrucciones de ataque ni payloads operativos. No inventar CVSS, probabilidad, cumplimiento o explotación.

## 3. Derivar controles y criterios
Priorizar por impacto contextual, exposición y evidencia, distinguir amenaza posible, defecto comprobado y riesgo residual. Definir control en punto confiable, dueño y criterio de corrección: autorización por operación/recurso/ámbito, validación, mínimos permisos, límites de datos, integridad, trazabilidad sanitizada, recuperación y fallo seguro según necesidad. Una instrucción de prompt, CSP, UI, anotación readOnly o red no prueba enforcement. No resolver disponibilidad desactivando autorización/TLS ni ampliar privilegios para hacer pasar pruebas. Si requisitos chocan con seguridad obligatoria, escalar a Code.

## 4. Evaluar evidencia y límites
Contrastar diseño, configuración y código autorizados; casos permitidos/denegados, acceso cruzado, entradas inválidas, efectos y recuperación si aplican. No tocar sistemas reales, extraer secretos, enviar información externa, eludir controles ni provocar daños. No ejecutar herramienta sin verificar capacidad, permiso, destino y efectos. Si aparece posible secreto, detener propagación e informar ubicación no sensible, recomendar rotación por dueño autorizado; no validarlo contra servicio. Estática no demuestra aislamiento real; simulación no acredita enforcement. Aplicar requisitos normativos solo con versión/alcance comprobado, sin certificar cumplimiento integral.

## 5. Entregar y mantener
Registrar modelo mínimo en mecanismo existente: activo, flujo/frontera, condición de amenaza, control, dueño, evidencia/criterio, estado y riesgo residual. No crear expediente por rutina. Code acepta riesgo explícitamente cuando autorizado y devuelve correcciones al constructor; revalidar delta sobre identidad estable. Entregar hallazgos, pruebas ejecutadas/no ejecutadas, bloqueos y límites; no editar objeto/pruebas ni declarar seguridad universal.

## 6. Selección de conocimiento especializado
Esta matriz es el selector canónico de las nueve especializaciones de threat-modeling. Consultar solo secciones pertinentes de [threat-intelligence](references/threat-intelligence.md), mediante lectura autorizada por rango/encabezado si disponible. No cargar todas las especializaciones ni confundir lectura, carga nativa, aplicación y evidencia. Si no hay lectura parcial, registrar límite; no instalar lector ni ampliar acceso. Seleccionar por garantías afectadas y combinar únicamente análisis complementarios; reutilizar mapa, identidad, evidencia y hallazgos.

| Especialización | Activación material | Sección y foco |
|---|---|---|
| Security Architecture Intelligence | Diseño o cambio de frontera, autoridad, aislamiento o modo degradado | A — puntos de imposición, dueño, fallo y recuperación |
| Threat Modeling Engineering | Amenazas nuevas o revalidación de modelo por delta | B — STRIDE, perspectiva PASTA, LINDDUN o abuso según pregunta |
| Application Security Intelligence | Web, API, nativa, IPC, entradas o ejecución de datos | C — controles por tecnología, OWASP/ASVS contextual |
| Identity & Access Security | Autenticación, sesión, autorización, delegación o revocación | D — ciclo de identidad y autoridad efectiva |
| Data Protection & Privacy Engineering | Finalidad, datos, claves, copias, retención o transferencia | E — minimización, protección y disposición |
| Infrastructure & Network Security | Host, red, TLS, proxy/VPN, cloud, contenedor, MCP o IT/OT | F — exposición, segmentación, aislamiento y continuidad |
| AI & Agent Security Intelligence | Modelos, contexto, herramientas, memoria/RAG, delegación o autonomía | G — contenido no confiable, autoridad, efectos y contención |
| Security Assessment & Incident Intelligence | Hallazgo material, indicio de compromiso, incidente o remediación | H — triage, evidencia, contención, recuperación y cierre |
| Security Governance Engineering | Requisitos, riesgos, excepciones, puertas, independencia o madurez | I — aplicabilidad, autoridad, trazabilidad y vigencia |

La décima especialización, Software Supply Chain Security, pertenece a dependency-audit / supply-chain-intelligence A. Activarla solo si existe garantía de componente/procedencia; combinar con C/D/F/G cuando cambien fronteras o autoridad, no duplicar inventario. Los marcos son orientación hasta confirmar edición, alcance y obligación; no imponer metodologías, proveedor, MFA universal, topología, normativa, infraestructura ni puntuaciones. Para riesgo urgente escalar a Code y operador sin esperar causa raíz. No tocar evidencias originales, credenciales, políticas, memoria, controles físicos, gates ni marcador; no operar redes, servicios reales ni OT. Solo fixtures sintéticos aislados expresamente autorizados. Reutilizar QS06–QS09 por impacto y QS10 según contrato compartido; no crear casos, modificar QS16 de Veritas ni exigir nuevo laboratorio. Registrar criterio, decisión, evidencia y límites. No certificar por documentación, simulación o carga de skill.
