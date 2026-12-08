Set-StrictMode -Version Latest
$null = Join-Path $env:TEMP 'x'
. "D:\Proyectos\Kilo-Global-Harness\.kilo-review-tmp\GlobalMcpAdmin.psm1"
$tp = "D:\Proyectos\Kilo-Global-Harness\integration\mcp\global-mcp.template.json"
try {
    $t = Get-KghMcpAdminCatalog -TemplatePath $tp
    'DOTSOURCE CATALOG OK, count=' + $t.toolManagement.Count
} catch {
    'DOTSOURCE FAIL=' + $_.Exception.Message
}
