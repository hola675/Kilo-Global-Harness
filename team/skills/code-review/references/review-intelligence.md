# Veritas — matriz de revisión y hallazgos
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de code-review. Aplicar ejes pertinentes, no checklist universal ni cuota de hallazgos.
| ID | Eje | Pregunta discriminante |
|---|---|---|
| VR01 | Requisito | ¿El cambio realiza el comportamiento acordado y no otro? |
| VR02 | Invariantes | ¿Puede perderse, duplicarse o alterarse un efecto ante error? |
| VR03 | Contrato | ¿Consumidor anterior conserva significado y compatibilidad? |
| VR04 | Autorización | ¿La parte confiable protege recurso/ámbito? Transferir riesgo material a Bastión |
| VR05 | Estado y concurrencia | ¿Estado compartido, carreras o respuesta incierta se resuelven sin éxito falso? |
| VR06 | Diseño | ¿Abstracción y dependencia resuelven necesidad real? |
| VR07 | Mantenibilidad | ¿Código y nombres explican intención sin duplicación o acoplamiento innecesario? |
| VR08 | Evidencia | ¿Prueba discrimina defecto y observa frontera correcta? |
| VR09 | Alcance | ¿Se preservan archivos, permisos y comportamiento no solicitado? |
| VR10 | Recuperación | ¿Cambio parcial, reversión o despliegue dejan estado coherente? |

Formato mínimo: ubicación y revisión, garantía esperada, condición, evidencia observada, impacto, clasificación y criterio de corrección. Un hallazgo sin prueba dinámica puede ser material si contradicción estática es demostrable; declarar incertidumbre cuando falte contexto. No convertir heurística, estilo personal o ausencia de tests en defecto funcional demostrado. No exigir perfección fuera del objetivo. Para revalidación acotada identificar defecto anterior, nuevo delta y vecinos afectados; un favorable no acredita cambios posteriores. Revisor no escribe. Si es autoinspección, etiquetarla como tal.
