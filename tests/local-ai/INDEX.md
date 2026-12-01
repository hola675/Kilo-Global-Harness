# LAI-06 — almacenamiento de índices
Versión: 0.1.0 | Fecha: 2026-12-01

PoC SQLite en memoria mediante node:sqlite, sin dependencia npm, sin archivos ni acceso a proyectos reales. No es todavía persistencia en disco ni base vectorial de producción. Clave compuesta proyecto, huella de modelo/configuración y documento; hash de contenido para invalidación, hash de representación vectorial para detectar corrupción accidental (no autenticidad). Consultas parametrizadas; separación lógica no constituye autorización. El caller debe proporcionar identidad y hashes verificados, corpus autorizado y límites. No almacenar textos, secretos ni pesos. No hay búsqueda vectorial SQL ni conexión a recuperación híbrida todavía.

Ejecutar node --test tests/local-ai/index-store.test.mjs en Node compatible con node:sqlite. Siete casos diseñados. Estado NOT_RUN hasta ejecución. Evaluar necesidad frente a recuperación nativa antes de persistir; si procede, definir directorio privado, ACL, límites de disco, transacciones, migraciones, borrado, recuperación tras interrupción y verificación de aislamiento. No activar en Kilo ni modificar configuración. 
