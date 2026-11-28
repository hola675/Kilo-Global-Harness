# Windows: compatibilidad, diagnóstico y propiedad
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia, no instalador ni permiso. Seleccionar solo escenarios pertinentes.
| Contexto | Control |
|---|---|
| PS 5.1 y 7 | Separar versión efectiva, .NET y módulos; evitar operadores/APIs de 7 en 5.1, comprobar encoding, parser y ejecución en versión objetivo |
| CMD a PS | Quoting distinto, metacaracteres y códigos de salida; evitar interpolar entradas no confiables en código; probar ruta con espacios |
| Nativos | Resolver ejecutable real, argumentos y exit code inmediato; stderr puede ser diagnóstico sin fallo |
| Simulación | Inventario y plan sin mutar; comprobar herramientas hijas; no confiar en WhatIf para ejecutables externos |
| Instalación/retirada | Propiedad acreditada, hashes y versiones, copia y recuperación, no tocar ajenos ni seguir enlaces fuera de raíz |
| Red | Interfaz/ruta, DNS, transporte, proxy por proceso, TLS y protocolo; preservar controles y diagnosticar sin reset masivo |
| Servicio/registro | Estado previo, ámbito HKCU/HKLM y vista 32/64 bits si pertinente; confirmar efecto y reversión autorizada |
| Energía/conexión limitada | Evitar descargas y reinstalaciones repetidas; checkpoint y caché aprobada, nunca fingir completitud |

Preflight: objetivo/host, usuario y arquitectura, shell/ruta de herramientas, destino y permiso, estado previo, riesgos y recuperación. Si faltan capacidades, devolver diagnóstico o plan sin ejecutar. Para .cmd autocontenido preservar compatibilidad del shell y validar integridad del contenido; no incluir contraseñas ni requerir módulos si contrato exige cero dependencias. Revisión estática no acredita ejecución, simulación no acredita aplicación, hash no prueba funcionalidad. No relajar execution policy global ni controles de seguridad como paso por defecto.
