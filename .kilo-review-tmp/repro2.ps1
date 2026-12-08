Import-Module "D:\Proyectos\Kilo-Global-Harness\.kilo-review-tmp\GlobalMcpAdmin.psm1" -Force
$tp = "D:\Proyectos\Kilo-Global-Harness\integration\mcp\global-mcp.template.json"
$lr = Join-Path $env:TEMP ('kgh-lr-' + [Guid]::NewGuid().ToString('N'))
$ir = Join-Path $env:TEMP ('kgh-ir-' + [Guid]::NewGuid().ToString('N'))
$sr = Join-Path $env:TEMP ('kgh-sr-' + [Guid]::NewGuid().ToString('N'))
$cr = Join-Path $env:TEMP ('kgh-cr-' + [Guid]::NewGuid().ToString('N'))
try {
    $r = Invoke-KghMcpAdmin -Accion Diagnostico -TemplatePath $tp -LockRoot $lr -InstallRoot $ir -StateRoot $sr -GlobalConfigRoot $cr
    $r | ConvertTo-Json -Depth 10
} catch {
    'FAIL=' + $_.Exception.Message
    $_.ScriptStackTrace
}
