Import-Module "D:\Proyectos\Kilo-Global-Harness-manager-clean\scripts\GlobalMcpAdmin.psm1" -Force

$testRoot = Join-Path $env:TEMP ('kgh-test-' + [Guid]::NewGuid().ToString('N'))
$installRoot = Join-Path $testRoot 'install'
$stateRoot = Join-Path $testRoot 'state'
$configRoot = Join-Path $testRoot 'config'
$portableRoot = Join-Path $testRoot 'portable-fixture'
$portableLocks = Join-Path $portableRoot 'locks'
$portableLock = Join-Path $portableLocks 'codebase-memory'
$portableTemplate = Join-Path $portableRoot 'template.json'
$portableInstall = Join-Path $portableRoot 'install'
$portableState = Join-Path $portableRoot 'state'
$portableConfig = Join-Path $portableRoot 'config'

[IO.Directory]::CreateDirectory($portableLock) | Out-Null
[IO.Directory]::CreateDirectory($portableConfig) | Out-Null

$syntheticArtifact = Join-Path $portableLock 'CodebaseMemory.exe'
[IO.File]::WriteAllText($syntheticArtifact, 'synthetic, never executed', [Text.UTF8Encoding]::new($false))
[IO.File]::WriteAllText((Join-Path $portableLock 'LICENSE'), 'synthetic license fixture', [Text.UTF8Encoding]::new($false))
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
[IO.File]::WriteAllText((Join-Path $portableLock 'artifact.json'), (ConvertTo-Json -InputObject $artifactDescriptor -Depth 5), [Text.UTF8Encoding]::new($false))

$repoRoot = "D:\Proyectos\Kilo-Global-Harness-manager-clean"
$templatePath = Join-Path $repoRoot 'integration\mcp\global-mcp.template.json'
$portableConfigData = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
$portableConfigData.toolManagement['kgh-codebase-memory'].artifactSha256 = $artifactHash
$portableConfigData.toolManagement['kgh-codebase-memory'].supplyChainStatus = 'PASS'
$portableConfigData.toolManagement['kgh-codebase-memory'].installScriptsReviewed = $true
$portableConfigData.toolManagement['kgh-codebase-memory'].runtimeReady = $true
[IO.File]::WriteAllText($portableTemplate, (ConvertTo-Json -InputObject $portableConfigData -Depth 30), [Text.UTF8Encoding]::new($false))

[IO.Directory]::CreateDirectory($stateRoot) | Out-Null
$sid = [Security.Principal.WindowsIdentity]::GetCurrent().User
$acl = [Security.AccessControl.DirectorySecurity]::new()
$acl.SetOwner($sid)
$acl.SetAccessRuleProtection($true, $false)
foreach ($identity in @($sid, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))) {
    $rule = [Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')
    $acl.AddAccessRule($rule)
}
Set-Acl -LiteralPath $stateRoot -AclObject $acl

[IO.Directory]::CreateDirectory($portableConfig) | Out-Null

try {
    # Acquire
    $result = Invoke-KghMcpAdmin -Accion 'Adquirir' -ServerId 'kgh-codebase-memory' -TemplatePath $portableTemplate `
        -LockRoot $portableLocks -InstallRoot $portableInstall -StateRoot $portableState -GlobalConfigRoot $portableConfig `
        -Confirmar -TestOnly
    Write-Host "Acquire: $($result.status)"
    
    # Install
    $result = Invoke-KghMcpAdmin -Accion 'Instalar' -ServerId 'kgh-codebase-memory' -TemplatePath $portableTemplate `
        -LockRoot $portableLocks -InstallRoot $portableInstall -StateRoot $portableState -GlobalConfigRoot $portableConfig `
        -Confirmar -TestOnly
    Write-Host "Install: $($result.status)"
    
    # Check installed path
    $serverPackageRoot = Join-Path $portableInstall "packages\kgh-codebase-memory"
    Write-Host "Server package root exists: $(Test-Path $serverPackageRoot)"
    if (Test-Path $serverPackageRoot) {
        $children = Get-ChildItem -LiteralPath $serverPackageRoot -Force
        Write-Host "Children: $($children.Count)"
        foreach ($c in $children) { Write-Host "  $($c.Name) - $($c.FullName)" }
    }
    
    # Uninstall
    $result = Invoke-KghMcpAdmin -Accion 'Desinstalar' -ServerId 'kgh-codebase-memory' -TemplatePath $portableTemplate `
        -LockRoot $portableLocks -InstallRoot $portableInstall -StateRoot $portableState -GlobalConfigRoot $portableConfig `
        -Confirmar -TestOnly
    Write-Host "Uninstall: $($result.status)"
    Write-Host "Removed path: $($result.removedPath)"
    
    # Check after uninstall
    Write-Host "Server package root exists after: $(Test-Path $serverPackageRoot)"
    if (Test-Path $serverPackageRoot) {
        $children = Get-ChildItem -LiteralPath $serverPackageRoot -Force
        Write-Host "Children after: $($children.Count)"
        foreach ($c in $children) { Write-Host "  $($c.Name) - $($c.FullName)" }
    }
    
} catch {
    Write-Error "Error: $($_.Exception.Message)"
    Write-Error "Stack: $($_.ScriptStackTrace)"
}