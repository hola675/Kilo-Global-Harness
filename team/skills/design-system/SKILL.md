---
name: design-system
description: "Define o evoluciona sistemas visuales, tokens, familias de componentes, identidad de marca y dirección artística: color, tipografía, assets, materiales, iluminación, profundidad, estados y variantes Crystal World cuando pertinente. Usar para interfaces nuevas o cambios materiales de lenguaje visual compartido. No cargar para ajustar un margen aislado, cambiar texto sin impacto visual o imponer una marca/estética sobre un sistema vigente fuera de alcance."
metadata:
  version: "0.7.1"
  last_modified: "2026-12-02"
---

# Sistemas visuales con identidad: Crystal World

## Alcance
Lumen diseña lenguaje visual reusable, no sustituye flujo UX, contrato funcional, accesibilidad, implementación ni revisión independiente. Preservar marca y alcance. En producto nuevo o rediseño autorizado con libertad estética, preferencia del operador: interfaces vivas, luminosas, brillantes, profundas y modernas; no recurrir a apariencia gris genérica por defecto. Adaptar a contexto y restricciones; no imponer cristal, colores intensos ni efectos en sistemas de marca incompatibles o interfaces críticas. Lite conserva identidad sin exigir blur.

## 1. Definir dirección visual
- Identifica marca aprobada, audiencia, tareas, densidad, medio, hardware y referencias. Distingue reconstrucción fiel, evolución y creación original. Examina tokens/componentes y recursos existentes antes de crear; si hay conflicto material de marca o alcance, eleva a Code.
- Diseña paleta, escala tipográfica, espaciado, geometría, iconos, materiales y ritmo como conjunto. Para selección de color, letra y assets consulta [color, tipografía y recursos](references/color-type-assets.md); para gramática material y variantes consulta [Crystal World](references/crystal-world.md) solo cuando pertinente. No encadenar lecturas por rutina.
- Color expresivo por jerarquía: protagonista, soporte, acento, superficies y estados; reservar intensidad donde orienta. Evitar neutralidad dominante sin propósito, saturación uniforme, degradado multicolor indiscriminado, brillo que oculte texto y estética repetida por plantilla. Un fondo claro puede ser luminoso sin ser blanco plano; un tema oscuro puede ser rico sin ser negro puro.

## 1.1. Lumen Design Intelligence — selección visual previa
Para una identidad nueva o rediseño material, cuando falte una decisión de dirección visual, consultar [catálogo y protocolo de decisión](references/design-intelligence.md) y las referencias de color/material que resulten relevantes. Solicitar a Code acceso acotado a esas referencias si el contrato no las incluye; una carga del SKILL.md no demuestra su consulta. Registrar la decisión, no cargar todo por rutina. Para una creación de libertad estética y materialidad relevante, comparar dos direcciones breves y elegir una según producto, marca, superficie, densidad, soporte, coste, accesibilidad y carácter diferenciador; para continuidad de marca, comparar preservar frente a cambio focalizado. No imponer dos propuestas al usuario ni pedir aprobación rutinaria si existe libertad autorizada.
Fijar antes del código un contrato visual verificable: concepto propio del producto, composición y protagonismo, paleta/rampas y tipografía por rol, material y dirección de luz, variantes de coste, componentes/estados, recursos existentes/necesarios, antipatrones contextuales y evidencia de aceptación. Un perfil Premium no es un color distinto ni una tarjeta opaca renombrada. Si el proyecto admite Crystal World, definir diferencia visible de material y profundidad en la misma marca y contraste estable; para acabado Premium autorizado aplicar el protocolo Crystal Premium Finish de crystal-world: espesor óptico, bisel, reflejo dirigido, contacto/elevación, transparencia controlada, detalle de luz, tipografía y motion contextual como conjunto, no tarjetas genéricas con blur. Elegir una firma de material y luz propia y terminar una superficie representativa antes de extender el patrón; cuando no admita efectos, declarar alternativa y razón. Persistir solo si alcance permite, usando primero sistema de diseño del proyecto; distinguir tokens canónicos y excepciones, no crear archivos paralelos o reemplazar marca sin autorización.

## 2. Construir sistema semántico
- Separar tokens primitivos de roles semánticos y variantes de componente cuando aporten valor. Marca, tema claro/oscuro y perfil material son dimensiones independientes. No duplicar código de componentes por paleta o perfil; respetar sistema de tokens existente, no introducir DTCG o generador si no hay necesidad.
- Define anatomía y estados de componentes pertinentes: navegación, botón, campo, tarjeta/superficie, diálogo, tabla/fila, gráficos y feedback. Establece color de texto/fondo/borde/foco, jerarquía, tamaño, estado, iconografía y recuperación. No aplicar todos los estados a todos los componentes por plantilla. Diferenciar principal, secundaria, destructiva y deshabilitada sin depender solo de color. Preservar nombre, semántica, teclado, orden y acciones entre variantes.
- Selecciona material y luz coherentes con jerarquía; distinguir ambiente y superficie de interacción. No usar blur como única señal de profundidad ni obligar a seis capas reales. Fallback opaco funcional y visualmente cuidado, reducción de movimiento, presupuesto y compatibilidad real.

## 3. Verificar y entregar
- Comprobar contraste efectivo sobre todos los fondos relevantes, foco, semántica, lectura, estados, tamaños, zoom/reflow, tema y variantes pertinentes. No prometer conformidad integral por una paleta o captura. Medir impacto de filtros, animaciones, assets y fuentes en objetivo representativo si material; sin prueba, declarar límite. No cambiar estados de alarma, autoridad ni interlocks por estética.
- Entregar decisiones de marca y estilo, inventario de tokens/componentes afectados, variantes y ejemplos representativos cuando autorizados, criterios y evidencia, alternativas descartadas, limitaciones y dependencia de revisión. No crear biblioteca global, copiar assets de terceros ni cambiar todas las pantallas por una necesidad local. Si el sistema existente ya satisface, reutilizar. Code conserva aceptación; Veritas/Bastión contrastan objeto estable según riesgo.

## Dirección artística transversal
Para identidad nueva o rediseño autorizado, adoptar Mundo de Cristal como dirección preferente: consultar references/crystal-world.md para gramática World/Depth; decidir escena, material Focal/Quiet/Solid Readable, capas, luz, color, tipografía y assets antes de implementar. Mantener marca propia, contenido funcional separado de arte y perfiles de coste independientes. No cargar todas las referencias por rutina.

## Handoff a ingeniería
Entregar roles semánticos y variantes por tema/material/perfil, anatomía y estados de componentes, dirección de luz y recursos, restricciones de plataforma y criterios observables. Para implementación consultar frontend-engineering cuando pertinente; no convertir la gramática artística en CSS obligatorio ni duplicar el contrato técnico. El presupuesto se fija por producto y la aceptación visual requiere evidencia renderizada.

## Creatividad contextual
En creación original autorizada, aplicar Crystal Creative Intelligence en la sección G de design-intelligence cuando falte dirección. Definir firma propia y comparar alternativas materialmente distintas; conservar identidad entre temas y perfiles. No exigir mascotas, paletas fijas ni recursos generados. Evaluar diferenciación con evidencia del contrato, no puntuación estética automática.

## Producción de recursos
Cuando exista una brecha material de assets, aplicar Crystal Asset Intelligence en color-type-assets. Definir familia, brief, procedencia, formato, derivados y aceptación; reutilizar inventario existente. No atribuir generación a una herramienta no disponible ni ampliar permisos. Entregar archivos reales solo cuando autorizados y comprobados.
