$repoRoot = "D:\Proyectos\Kilo-Global-Harness-manager-clean"
$templatePath = Join-Path $repoRoot 'integration\mcp\global-mcp.template.json'
$template = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
$mgmt = $template.toolManagement['kgh-codebase-memory']
$mgmt | Format-List