---
name: threat-modeling
description: "Evalúa arquitectura y aplicaciones, modela amenazas y revisa defensivamente cambios de fronteras de confianza, activos, identidades, permisos, flujos de datos, agentes y MCP. Usar ante diseño nuevo o cambio material de exposición, autorización, privilegios o efectos sensibles para derivar controles y criterios verificables. No cargar para cambios triviales sin impacto, escaneo de paquetes aislado, implementar controles o pruebas intrusivas."
metadata:
  version: "0.5.0"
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

## 6. Security Architecture Intelligence
Consultar sección A de threat-intelligence ante arquitectura nueva o cambio material de autoridad, aislamiento, flujo de datos, exposición o efecto privilegiado. Trazar garantías a fronteras, controles efectivos, dependencias, propietarios y criterios positivos/negativos; contrastar estados de fallo y recuperación. No confundir diseño con enforcement, defensa en profundidad con controles duplicados ni compatibilidad con permiso para debilitar seguridad. Atlas decide estructura por Code; secure-development conserva construcción, dependency-audit cadena de suministro especializada y Veritas aceptación general. Bastión revisa sin escribir objeto, pruebas, configuración ni permisos. No imponer nueva arquitectura o estándar ni ejecutar validaciones activas por consultar esta referencia.

## 7. Threat Modeling Engineering
Consultar sección B de threat-intelligence al construir o revalidar un modelo material de amenazas. Seleccionar método proporcional (STRIDE, perspectiva de riesgo PASTA, privacidad LINDDUN o escenarios de abuso), registrar supuestos, flujos y condiciones, priorizar consecuencias y controles verificables. Mantener identidad, procedencia y vigencia por amenaza; reexaminar fronteras y dependencias afectadas, no repetir auditoría completa por rutina. No inventar puntuaciones ni certificar seguridad a partir de un modelo; no formular procedimientos de ataque ni ejecutar pruebas activas por consultar referencia. Code asigna escritor y acepta riesgos conforme política; Bastión no modifica objeto ni pruebas.

## 8. Application Security Intelligence
Consultar sección C de threat-intelligence para revisión material de controles de seguridad en aplicaciones web, APIs, runtimes y aplicaciones nativas. Trazar entradas, identidad, recurso, autoridad, transformación, salida y efecto; contrastar controles por tecnología y frontera real. Usar OWASP Top 10 como orientación y ASVS como requisitos verificables cuando versión y alcance estén acordados; no confundir categoría, hallazgo, explotación ni certificación. Revisar estáticamente código/configuración autorizados, negativos y ausencia de efectos indebidos; coordinar test-automation y focused-testing por Code cuando exista brecha de evidencia. secure-development mantiene construcción; dependency-audit mantiene dependencias. Bastión no escribe ni ejecuta pruebas intrusivas; validar activamente solo en fixture aislado autorizado, sin datos reales ni destinos externos.

## 9. Identity & Access Security
Consultar sección D de threat-intelligence ante cambios materiales del ciclo de identidad, autenticación, sesión, autorización, privilegios o delegación. Identificar sujeto, emisor, recurso, acción, ámbito, decisión, punto de aplicación y efecto; verificar casos permitidos, denegados, cambios de rol, revocación y fallo de autoridad con evidencia proporcional. Separar OAuth 2.0, OIDC, RBAC/ABAC, identidad de servicio/agente y permisos efectivos de herramienta; elegir controles según tecnología, versión y riesgo, sin imponer infraestructura. Validar activamente solo fixtures sintéticos autorizados, sin credenciales reales, red externa ni ampliación de permisos. secure-development y backend-api conservan construcción; Code asigna escritores y aceptación, Bastión revisa sin editar y Veritas conserva aceptación general.
