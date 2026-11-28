# Bastión — inteligencia de dependencias y cadena de suministro
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de dependency-audit; no instala ni autoriza escaneo externo.
| ID | Situación | Evidencia y decisión |
|---|---|---|
| BD01 | Inventario | Ecosistema, componente, versión resuelta, origen, target y uso; manifiesto solo parcial |
| BD02 | Aviso conocido | Identificador, fuente, rango y versión; alias/backport y fecha comprobados |
| BD03 | Dependencia transitiva | Camino y presencia real; distinguir build/dev/runtime y exposición |
| BD04 | Alcanzabilidad incierta | Condiciones de uso y controles; no declarar no afectado por ausencia de prueba |
| BD05 | Procedencia | Origen, revisión, firma/hash con referencia confiable y permisos; no confundir integridad con inocuidad |
| BD06 | Scripts/acciones | Código no confiable, permisos y secretos; inspección sin ejecución automática |
| BD07 | Licencia | Texto/versión/uso y restricciones, escalamiento si incierto; no afirmar permiso por etiqueta |
| BD08 | Scanner | Cobertura y frescura, versión, efectos/red/datos; no instalar ni exportar por defecto |
| BD09 | Remediación | Fix compatible o mitigación, regresiones y recuperación; no actualizar indiscriminadamente |
| BD10 | Excepción | Riesgo residual, autoridad, alcance y revisión/vencimiento; no silenciar hallazgo |

OSV describe identidad de paquete y rangos según ecosistema; usar semántica real, no comparación lexicográfica de versiones. Corroborar avisos del proveedor y casos de backport. Una SBOM es inventario con cobertura determinada, no prueba de ejecución ni ausencia de riesgo. Si hay declaración VEX u otra evidencia de no afectación, contrastar identidad, justificación, alcance y vigencia; no copiar afirmación sin verificar. No divulgar nombres privados, rutas, credenciales ni datos de proyecto a scanner remoto. En ausencia de conectividad, registrar fecha de fuente y cobertura, no afirmar actualidad. Preparación/actualización solo por operador o escritor autorizado, nunca por revisor. 
