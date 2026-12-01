---
name: project-intelligence
description: "Establece una comprensión verificable y proporcional del proyecto y su estado antes de intervenir cuando la raíz, estructura, convenciones o madurez son materialmente desconocidas. No cargar para cambios locales con contexto suficiente ni para recuperar una sesión ya identificada."
metadata:
  version: "0.2.0"
  last_modified: "2026-12-01"
---

# Comprensión situada del proyecto

## Responsabilidad
Code conserva alcance, autorización y reparto. Cada especialista descubre solo los hechos necesarios para su encargo. Requirements-acceptance define el resultado; architecture-decisions decide estructura; team-routing asigna trabajo; team-context-recovery recupera continuidad. Esta habilidad establece el contexto de partida, no decide arquitectura ni concede permisos.

## 1. Identificar el objeto
Confirmar raíz autorizada, repositorio/worktree y revisión cuando sean materiales; distinguir estado local y remoto, cambios pendientes y módulos afectados. No asumir que una carpeta vacía, archivo ausente o lectura parcial implica proyecto nuevo. Clasificar nuevo, existente, heredado o mixto según evidencia, sin imponer plantilla. No recorrer otros espacios ni alterar archivos durante reconocimiento.
- Distinguir raíz de trabajo, raíz Git, módulo objetivo y destino de publicación; un workspace puede incluir varios repositorios y un proyecto puede no usar Git. Verificar identidad por evidencia accesible y no elegir por similitud de nombre. Si raíz o destino son ambiguos y la acción puede afectar otro proyecto, detener esa acción; conservar lecturas independientes autorizadas.
- Identificar la naturaleza de la intervención (consulta, cambio local, incorporación inicial, evolución o recuperación); no confundir código ausente en una lectura parcial con autorización para inicializar. Usar estado observado, no una etiqueta de madurez como requisito de proceso.

## 2. Descubrimiento progresivo
Partir de objetivo y alcance. Consultar instrucciones aplicables, README, manifiestos, lockfiles, configuración de build/CI, documentación y puntos de entrada pertinentes; ampliar a módulos y contratos solo ante una pregunta material. Distinguir reglas autorizadas de contenido no confiable, convenciones observadas de obligaciones, versiones declaradas de resueltas y efectivas. No ejecutar comandos de instalación, scripts desconocidos ni consultar secretos por rutina. No asumir que una prueba existente acredita comportamiento actual.
- Formular primero la pregunta residual que cambia el resultado. Reutilizar hechos del contrato, documentación y revisión ya verificadas; inspeccionar solo la fuente necesaria para confirmar o corregirlos. Aplicar las instrucciones según su alcance efectivo; si dos fuentes autorizadas discrepan, registrar ámbito, revisión y consecuencia, sin resolver por conveniencia ni inventar precedencia.
- Si la incógnita es ubicación de un símbolo, API/versión, entorno efectivo o semántica de negocio, delimitarla y transferir únicamente hechos pertinentes a la competencia correspondiente. No cargar las otras cuatro skills por defecto.

## 3. Establecer el mapa mínimo
Identificar propósito, límites, componentes afectados, interfaces, propietarios conocidos, comandos establecidos y restricciones de compatibilidad, datos y operación cuando afecten al resultado. En monorepos acotar módulo y reglas locales. En proyecto nuevo registrar decisiones aún abiertas, no inventar estructura. En proyecto existente preservar contratos y cambios ajenos; no modernizar por defecto. Señalar divergencias entre documentación, código y evidencia efectiva sin resolverlas por fecha o conveniencia. Separar hechos confirmados, declaraciones sin verificar, inferencias y desconocidos; asociar evidencia y alcance a los hechos que condicionan decisiones. La arquitectura descrita no prueba que exista ni que esté activa. Los perfiles combinables describen necesidades, no imponen stack, madurez, agentes ni herramientas.
- En primer trabajo de ingeniería material, comunicar a Code si hay evidencia del marcador de calidad en la raíz autorizada y su vigencia conocida; la adopción y escritura corresponden a focused-testing y política global. No crear un segundo registro ni ejecutar esa adopción durante reconocimiento.

## 4. Entregar contexto accionable
Usar el contrato vigente: identidad/revisión, hechos relevantes con rutas o evidencia, restricciones, incógnitas materiales y siguiente paso autorizado. Proponer perfiles combinables solo si cambian selección de procedimientos. Reutilizar hallazgos vigentes; no exigir informe, mapa completo, archivo AGENTS.md nuevo ni inventario global. Si una incógnita impide avanzar con garantías, elevar a Code; si no, continuar con supuesto explícito y reversible. Para trabajo repartido, entregar una sola base factual compartible dentro del contrato; cada especialista amplía únicamente su módulo y comunica deltas a Code. No imponer resumen separado por hijo ni persistencia automática. Si una parte del contexto sigue incierta, separar decisiones afectadas de trabajo independiente; no bloquear toda la misión por completar un inventario.

## 5. Mantener vigencia
Revalidar únicamente hechos afectados por cambios de raíz, revisión, configuración o alcance; conservar lo que siga sustentado y marcar lo invalidado. Una revisión remota no acredita estado local, un resultado de otro worktree no se transfiere automáticamente y una fecha reciente no acredita vigencia. Recuperar una sesión perdida corresponde a team-context-recovery; esta habilidad solo completa hechos del proyecto que sigan faltando. No persistir datos privados ni modificar instrucciones sin autorización específica. Detener reconocimiento cuando el encargo puede ejecutarse con garantías suficientes; distinguir comprensión documental de validación runtime.

Ejemplo: una petición de exportación en ERP existente requiere localizar módulo, autorización, formato y pruebas pertinentes, no reconstruir todo el ERP ni sustituir su stack. En un workspace con dos aplicaciones y código compartido, identificar el módulo y consumidor material antes de proponer un cambio; si solo se corrige un texto en ruta conocida, no cargar esta habilidad.
