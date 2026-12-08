$mgr = "D:\Proyectos\Kilo-Global-Harness\.kilo-review-tmp\Administrar-KiloTeam-Piloto.ps1"
$testRoot = Join-Path $env:TEMP ('kgh-repro-' + [Guid]::NewGuid().ToString('N'))
$installRoot = Join-Path $testRoot 'install'
$stateRoot = Join-Path $testRoot 'state'
$configRoot = Join-Path $testRoot 'config'
try {
    & pwsh -NoLogo -NoProfile -File $mgr -Dominio Mcp -Accion Diagnostico -TestOnly -McpInstallRoot $installRoot -McpStateRoot $stateRoot -NativeConfigRoot $configRoot 2>&1
} catch {
    'EXCEPTION=' + $_.Exception.Message
    $_.ScriptStackTrace
}
if (Test-Path $testRoot) { Remove-Item $testRoot -Recurse -Force }
