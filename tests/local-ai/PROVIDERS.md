# Contrato de embeddings — LAI-03 revisado
Versión: 0.2.1 | Fecha: 2026-12-01

Candidato experimental, no servicio MCP. Contrato embed(input) -> vectores normalizados, lote máximo 32, longitud máxima 4096 caracteres, dimensión máxima 8192. Ranking coseno determinista. RunOnWeb único adaptador de inferencia especializada; Ollama retirado del árbol candidato por duplicidad, historial conservado. Sin ruta alternativa ni servidor propio. La composición requiere fábrica de TextEmbedder inyectada por caller confiable, no importa el SDK aún; pruebas con fixtures exclusivamente. WASM/WebGPU son backends internos del mismo SDK; selección explícita, no fallback automático a otro motor. Huella de modelo/configuración debe proceder de artefactos verificados. No usar datos de clientes.

Pruebas del contrato: node --test tests/local-ai/embedding-provider.test.mjs. Tres pruebas de contrato preservadas; seis pruebas específicas del adaptador retirado eliminadas. Inferencia real, licencia, hashes de pesos, aislamiento, Windows y revisión independiente pendientes. Fuente: https://github.com/midudev/runonweb.ai .

LIRO-06: validación densa de lotes y vectores; se rechazan huecos en arrays, sin cambiar contrato de dimensiones ni ranking. Pruebas de contrato vigentes: cuatro casos. Ver CERTIFICATION.md.
