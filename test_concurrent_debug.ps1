$repoRoot = "D:\Proyectos\Kilo-Global-Harness-manager-clean"
$templatePath = Join-Path $repoRoot 'integration\mcp\global-mcp.template.json'

$testRoot = Join-Path $env:TEMP ('kgh-test-' + [Guid]::NewGuid().ToString('N'))
$concurrentRoot = Join-Path $testRoot 'concurrent'
$concurrentInstall = Join-Path $concurrentRoot 'install'
$concurrentState = Join-Path $concurrentRoot 'state'
$concurrentConfig = Join-Path $concurrentRoot 'config'
$concurrentLocks = Join-Path $concurrentRoot 'locks'
$concurrentLock = Join-Path $concurrentLocks 'codebase-memory'
$concurrentTemplate = Join-Path $concurrentRoot 'template.json'

[IO.Directory]::CreateDirectory($concurrentLock) | Out-Null
[IO.Directory]::CreateDirectory($concurrentConfig) | Out-Null

$syntheticArtifact = Join-Path $concurrentLock 'CodebaseMemory.exe'
[IO.File]::WriteAllText($syntheticArtifact, 'synthetic, never executed', [Text.UTF8Encoding]::new($false))
[IO.File]::WriteAllText((Join-Path $concurrentLock 'LICENSE'), 'synthetic license fixture', [Text.UTF8Encoding]::new($false))
$artifactHash = (Get-FileHash -LiteralPath $syntheticArtifact -Algorithm SHA256).Hash.ToLowerInvariant()

$artifactDescriptor = @{
    schemaVersion = 1
    serverId = 'kgh-codebase-memory'
    package = 'Codebase Memory'
    version = '0.12.1'
    artifactFile = 'CodebaseMemory.exe'
    sha256 = $artifactHash
    sourceUrl = 'https://github.com/DeusData/codebase-memory-mcp/releases/download/v0.12.1/CodebaseMemory.exe'
    licenseFiles = @('LICENSE')
}
[IO.File]::WriteAllText((Join-Path $concurrentLock 'artifact.json'), (ConvertTo-Json -InputObject $artifactDescriptor -Depth 5), [Text.UTF8Encoding]::new($false))

$concurrentConfigData = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
$concurrentConfigData.toolManagement['kgh-codebase-memory'].artifactSha256 = $artifactHash
$concurrentConfigData.toolManagement['kgh-codebase-memory'].supplyChainStatus = 'PASS'
$concurrentConfigData.toolManagement['kgh-codebase-memory'].installScriptsReviewed = $true
$concurrentConfigData.toolManagement['kgh-codebase-memory'].runtimeReady = $true
[IO.File]::WriteAllText($concurrentTemplate, (ConvertTo-Json -InputObject $concurrentConfigData -Depth 30), [Text.UTF8Encoding]::new($false))

# Now test the module directly
Import-Module "D:\Proyectos\Kilo-Global-Harness-manager-clean\scripts\GlobalMcpAdmin.psm1" -Force

[IO.Directory]::CreateDirectory($concurrentState) | Out-Null
$sid = [Security.Principal.WindowsIdentity]::GetCurrent().User
$acl = [Security.AccessControl.DirectorySecurity]::new()
$acl.SetOwner($sid)
$acl.SetAccessRuleProtection($true, $false)
foreach ($identity in @($sid, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))) {
    $rule = [Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')
    $acl.AddAccessRule($rule)
}
Set-Acl -LiteralPath $concurrentState -AclObject $acl

try {
    $result = Invoke-KghMcpAdmin -Accion 'Adquirir' -ServerId 'kgh-codebase-memory' -TemplatePath $concurrentTemplate `
        -LockRoot $concurrentLocks -InstallRoot $concurrentInstall -StateRoot $concurrentState -GlobalConfigRoot $concurrentConfig `
        -Confirmar -TestOnly
    Write-Host "Result: $($result | ConvertTo-Json -Depth 10)"
} catch {
    Write-Error "Error: $($_.Exception.Message)"
    Write-Error "Stack: $($_.ScriptStackTrace)"
}