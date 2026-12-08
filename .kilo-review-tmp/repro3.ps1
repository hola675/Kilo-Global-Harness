Set-StrictMode -Version Latest
$t = Get-Content -LiteralPath "D:\Proyectos\Kilo-Global-Harness\.kilo-review-tmp\global-mcp.template.json" -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
'toolManagement via property=' + ($null -ne $t.toolManagement)
'nativeMcpEntries via property=' + ($null -ne $t.nativeMcpEntries)
'roleToolCandidatesUnverifiedCatalog via property=' + ($null -ne $t.roleToolCandidatesUnverifiedCatalog)
schemaVersion = $t.schemaVersion
'not toolManagement=' + (-not $t.toolManagement)
'ALL OK'
