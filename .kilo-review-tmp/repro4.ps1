Set-StrictMode -Version Latest
function Test-Catalog {
    param([string]$TemplatePath)
    $template = Get-Content -LiteralPath $TemplatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    'type=' + $template.GetType().FullName
    if ($template.schemaVersion -ne 1 -or -not $template.nativeMcpEntries -or -not $template.toolManagement -or
        -not $template.roleToolCandidatesUnverifiedCatalog) { throw 'X' }
    'OK'
}
Test-Catalog -TemplatePath "D:\Proyectos\Kilo-Global-Harness\.kilo-review-tmp\global-mcp.template.json"
