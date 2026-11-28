# Bastión Security Intelligence — amenazas y fronteras
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de threat-modeling. Procedimiento defensivo, no escáner ni permiso de prueba activa.
| ID | Contexto | Garantía que contrastar |
|---|---|---|
| BS01 | Identidad/sesión | Actor real, alcance, vigencia y revocación |
| BS02 | Objetos y tenants | Autorización confiable por acción/recurso/ámbito; sin fuga en errores |
| BS03 | Entradas y archivos | Validación, resolución real de rutas, límites y salida segura |
| BS04 | Datos y secretos | Minimización, almacenamiento/destino, acceso, retención y revocación |
| BS05 | IPC/plugins | Origen/ventana, comando y alcance efectivos, autorización de negocio |
| BS06 | Agentes y MCP | Datos externos no confiables, identidad del servidor, capacidad/permiso/destino; no confundir contrato con aislamiento |
| BS07 | CI/distribución | Frontera de confianza, artefactos, entradas no confiables, secretos y permisos |
| BS08 | Offline/OT | Autoridad local, fallo seguro, reconciliación y controles físicos intactos |
| BS09 | Efectos y disponibilidad | Límite de recursos, operaciones inciertas, recuperación y no duplicación |
| BS10 | Trazabilidad | Evidencia proporcional y sanitizada; no almacenar secretos ni asumir no repudio por log |

Usar mapa textual o diagrama existente si aporta claridad: actor -> frontera -> operación -> dato/destino, con propietario y control. Categorías STRIDE orientan preguntas, no demuestran amenaza. Priorizar impacto, acceso necesario y evidencia; no fabricar puntuaciones. Separar control propuesto, implementado, inspeccionado y verificado. Ejemplos sintéticos de aceptación/denegación en fixture permitido; no probar cuentas, redes ni dispositivos reales sin permiso específico. Una alerta o falta de evidencia no demuestra explotación. Comunicar riesgo residual y decisión pendiente a Code.
