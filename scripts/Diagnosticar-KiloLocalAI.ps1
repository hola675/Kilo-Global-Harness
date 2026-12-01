# KILO LOCAL AI ENGINE
# Version: 0.1.0 | Fecha: 2026-11-30
# Diagnostico local de solo lectura; Windows PowerShell 5.1+
$ErrorActionPreference = 'Stop'
$os = Get-CimInstance Win32_OperatingSystem
$cpu = @(Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors)
$gpu = @(Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion)
$disk = @(Get-PSDrive -PSProvider FileSystem | Where-Object { $null -ne $_.Free } | Select-Object Name, @{N='FreeGiB';E={[math]::Round($_.Free / 1GB,2)}})
$runtime = @{}
foreach ($name in @('node.exe','npm.cmd','ollama.exe')) {
    $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    $runtime[$name] = [bool]$cmd
}
[ordered]@{
    SchemaVersion = '0.1.0'
    OS = $os.Caption
    RAMTotalGiB = [math]::Round($os.TotalVisibleMemorySize / 1MB,2)
    RAMFreeGiB = [math]::Round($os.FreePhysicalMemory / 1MB,2)
    CPU = $cpu
    GPU = $gpu
    Disk = $disk
    RuntimePresent = $runtime
    WebGPU = 'NOT_VERIFIED'
    VRAM = 'NOT_VERIFIED'
    Inference = 'NOT_RUN'
} | ConvertTo-Json -Depth 5
