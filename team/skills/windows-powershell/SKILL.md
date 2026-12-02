---
name: windows-powershell
description: "Diseña, revisa y diagnostica automatización y conectividad Windows, CMD y PowerShell: versiones 5.1/7, rutas, procesos, errores, códigos nativos, permisos, instalación, inventario, simulación y recuperación selectiva. Usar para scripts o diagnóstico Windows con impacto operativo. No cargar para lógica de aplicación, CI genérico, Linux, ni cambios de red o sistema no autorizados."
metadata:
  version: "0.3.1"
  last_modified: "2026-12-01"
---

# Windows y automatización PowerShell verificable

## Alcance
Forja posee scripts y entorno asignados; Code autoriza y acepta. No conceder elevación, cambios de red, firewall, servicios, registro, instalación global o retirada. Shell permitido no equivale a autorización para mutar. No ejecutar código descargado por leer una referencia.

## 1. Fijar entorno y efecto
Identificar Windows, arquitectura, usuario, privilegios, shell efectivo, versión, ejecutables, módulo, rutas y configuración pertinente; distinguir Windows PowerShell 5.1 de pwsh 7+, CMD de PowerShell y host interactivo de tarea programada. Si se exige script autocontenido ejecutable desde CMD y PS 5.1, conservar ese contrato sin depender de PS7 ni módulos extra. Consultar [automatización Windows](references/windows-automation.md) para compatibilidad, mutaciones sensibles o diagnóstico por capas dentro de alcance autorizado. No inventar PATH o privilegios.

## 2. Construir interfaz segura
Entradas validadas y rutas absolutas/literales donde proceda, quoting por shell, Unicode, espacios y codificación explícita compatible. No usar evaluación de texto no confiable como comando; invocar ejecutable identificado con argumentos separados y comprobar su código de salida inmediatamente según contrato (no todo no-cero es fallo universal). Tratar errores terminantes/no terminantes, salida y exit code por separado; ErrorActionPreference no sustituye control de procesos nativos en 5.1. No usar sintaxis o API exclusiva de 7 si se requiere 5.1. Mantener mensajes y estados veraces; no imprimir secretos.

## 3. Diseñar cambios controlados
Separar diagnóstico, simulación, aplicación y verificación; retirada/restauración solo si hay propiedad y recuperación claras. ShouldProcess/WhatIf o simulación explícita deben abarcar todas las mutaciones, incluidas llamadas externas, no asumir propagación. Inventariar estado anterior, propietario, rutas, hashes y efectos; guardar respaldo verificado cuando material y controlar colisiones y cambios concurrentes. Antes de tocar archivos validar rutas y reparse points/enlaces; no seguirlos fuera del alcance ni borrar por patrón amplio. No sobrescribir cambios ajenos ni retirar componentes no acreditados como propios. Reejecución idempotente o recuperación explícita; ante interrupción comprobar estado real, identidad, propiedad y cese del ejecutor anterior o garantía efectiva de repetición segura con identidad estable. Si no se puede acreditar, bloquear el recurso afectado; no repetir ni limpiar por incertidumbre. Detener ante discrepancia, sin auto-limpieza destructiva.

## 4. Diagnosticar por capas
Para red separar proceso, interfaz/ruta, DNS, puerto, proxy (sistema, aplicación, variables, reglas), TLS/CA y protocolo. Considerar VPN, túneles, adaptadores y proxy por proceso cuando presentes; no cambiar rutas, proxy, ICS, firewall, DNS, certificados o servicios por ensayo indiscriminado. No deshabilitar controles ni exponer credenciales. Para proceso/servicio distinguir estado, binario efectivo, permisos, dependencia y prueba funcional. Preferir inspección de bajo impacto y corrección mínima autorizada; rollback y postcondiciones antes de aplicar.

## 5. Verificar y entregar
Validar parser en versión objetivo, ejecución autorizada, entradas inválidas, código de salida, simulación sin efectos, reejecución y fallo parcial/recuperación según riesgo. No declarar compatibilidad 5.1 por parser 7, ni efecto por Write-Host. Informar archivos, versión, acciones, pre/post evidencias y límites; no ejecutar producción o elevación sin permiso específico. Code acepta, revisión independiente posterior.

## 6. Windows Automation Intelligence
Consultar sección A de windows-automation para scripts de mantenimiento, instalación y recuperación con efectos materiales. Fijar contrato de shell, preflight, inventario de propiedad, plan determinista, journal de efectos y postcondiciones. Distinguir recuperación compensatoria de atomicidad real; no prometer rollback de efectos irreversibles. Validar compatibilidad en el host objetivo y conservar modo diagnóstico sin mutaciones. No ampliar permisos ni instalar dependencias por defecto.

## 7. Network & Connectivity Intelligence
Consultar sección B de windows-automation para conectividad Windows, proxy por proceso, VPN/TUN, ICS y clientes compartidos. Identificar ruta y resolución efectivas, distinguir WinHTTP, configuración de usuario y reglas de aplicaciones; comprobar transporte, TLS y objetivo funcional. No asumir que proxy del host se propaga al cliente. No cambiar red, seguridad, certificados ni servicios sin autorización específica y retorno verificable.
