# KILO LOCAL AI ENGINE
# Version: 0.2.0 | Fecha: 2026-12-01
# Diagnostico local de solo lectura; Windows PowerShell 5.1+
[CmdletBinding()]
param(
    [string]$KiloCliPath,
    [string]$KiloDesktopPath
)
$ErrorActionPreference = 'Stop'
function Get-KiloBinaryEvidence {
    param([string]$LiteralExe)
    if ([string]::IsNullOrWhiteSpace($LiteralExe)) {
        return [ordered]@{ Status = 'NOT_REQUESTED'; Execution = 'NOT_RUN' }
    }
    # No resolver desde PATH ni recorrer instalaciones. Solo ruta indicada.
    if ($LiteralExe -notmatch '^[A-Za-z]:[\\/]') {
        return [ordered]@{ Status = 'INVALID_LOCAL_PATH'; Execution = 'NOT_RUN' }
    }
    try {
        $item = Get-Item -LiteralPath $LiteralExe -Force -ErrorAction Stop
        if ($item.PSIsContainer -or $item.Extension -ine '.exe' -or
            ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            return [ordered]@{ Status = 'INVALID_BINARY'; Execution = 'NOT_RUN' }
        }
        $length = $item.Length
        $modified = $item.LastWriteTimeUtc
        $fileVersion = $item.VersionInfo.FileVersion
        $productVersion = $item.VersionInfo.ProductVersion
        $hash = (Get-FileHash -LiteralPath $item.FullName -Algorithm SHA256).Hash
        $after = Get-Item -LiteralPath $item.FullName -Force -ErrorAction Stop
        if ($after.Length -ne $length -or $after.LastWriteTimeUtc -ne $modified -or
            ($after.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            return [ordered]@{ Status = 'CHANGED_DURING_READ'; Execution = 'NOT_RUN' }
        }
        return [ordered]@{
            Status = 'FILE_HASH_OBSERVED'
            Name = $item.Name
            FileVersion = $fileVersion
            ProductVersion = $productVersion
            Bytes = $length
            SHA256 = $hash
            Execution = 'NOT_RUN'
            Signature = 'NOT_VERIFIED'
        }
    } catch {
        return [ordered]@{ Status = 'UNREADABLE_OR_ABSENT'; Execution = 'NOT_RUN' }
    }
}
$os = Get-CimInstance Win32_OperatingSystem
$cpu = @(Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors)
$gpu = @(Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion)
$disk = @(Get-PSDrive -PSProvider FileSystem | Where-Object { $null -ne $_.Free } | Select-Object Name, @{N='FreeGiB';E={[math]::Round($_.Free / 1GB,2)}})
$runtime = @{}
foreach ($name in @('node.exe','npm.cmd')) {
    $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    $runtime[$name] = [bool]$cmd
}
[ordered]@{
    SchemaVersion = '0.2.0'
    OS = $os.Caption
    RAMTotalGiB = [math]::Round($os.TotalVisibleMemorySize / 1MB,2)
    RAMFreeGiB = [math]::Round($os.FreePhysicalMemory / 1MB,2)
    CPU = $cpu
    GPU = $gpu
    Disk = $disk
    RuntimePresent = $runtime
    Kilo = [ordered]@{
        CLI = Get-KiloBinaryEvidence -LiteralExe $KiloCliPath
        Desktop = Get-KiloBinaryEvidence -LiteralExe $KiloDesktopPath
        LocalModelServer = 'NOT_VERIFIED'
        CodingTools = 'NOT_VERIFIED'
        SemanticSearch = 'NOT_VERIFIED'
        RolePermissions = 'NOT_VERIFIED'
    }
    WebGPU = 'NOT_VERIFIED'
    VRAM = 'NOT_VERIFIED'
    Inference = 'NOT_RUN'
} | ConvertTo-Json -Depth 5
