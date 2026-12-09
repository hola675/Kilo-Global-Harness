$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('kgh-mcp-manager-test-' + [Guid]::NewGuid().ToString('N'))
$installRoot = Join-Path $testRoot 'install'
$stateRoot = Join-Path $testRoot 'state'
$configRoot = Join-Path $testRoot 'config'
$lockRoot = Join-Path $testRoot 'locks'
[IO.Directory]::CreateDirectory($installRoot)
[IO.Directory]::CreateDirectory($stateRoot)
[IO.Directory]::CreateDirectory($configRoot)
[IO.Directory]::CreateDirectory($lockRoot)

function Set-PrivateTestAcl {
    param([string]$Path)
    [IO.Directory]::CreateDirectory($Path) | Out-Null
    $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User
    $acl = [Security.AccessControl.DirectorySecurity]::new()
    $acl.SetOwner($sid)
    $acl.SetAccessRuleProtection($true, $false)
    foreach ($identity in @($sid, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))) {
        $acl.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow'))
    }
    Set-Acl -LiteralPath $Path -AclObject $acl
}

Set-PrivateTestAcl $installRoot
Set-PrivateTestAcl $stateRoot
Set-PrivateTestAcl $configRoot
Set-PrivateTestAcl $lockRoot

$repoRoot = (Get-Location).Path
$templatePath = Join-Path $testRoot 'global-mcp.template.json'

# Copy template and lock files to test directories
Copy-Item -Path (Join-Path $repoRoot 'integration\mcp\global-mcp.template.json') -Destination $templatePath -Force
$sourceLocks = Join-Path $repoRoot 'integration\mcp\locks'
if (Test-Path $sourceLocks) {
    Copy-Item -Path (Join-Path $sourceLocks '*') -Destination $lockRoot -Recurse -Force
}

$manager = Join-Path $repoRoot 'scripts\Administrar-KiloTeam-Piloto.ps1'
$pwsh = (Get-Command pwsh -ErrorAction Stop).Source

function Invoke-McpAction {
    param(
        [string]$Action,
        [string]$Server = '',
        [string]$Template = $templatePath,
        [string]$Locks = $lockRoot,
        [string]$Install = $installRoot,
        [string]$State = $stateRoot,
        [string]$Config = $configRoot,
        [string]$Evidence = '',
        [string]$FailurePoint = 'None',
        [switch]$Confirm
    )
    $arguments = @('-NoLogo', '-NoProfile', '-File', $manager, '-Dominio', 'Mcp', '-Accion', $Action,
        '-TestOnly', '-McpInstallRoot', $Install, '-McpStateRoot', $State, '-NativeConfigRoot', $Config)
    if ($Template -ine $templatePath) { $arguments += @('-McpTemplatePath', $Template) }
    if ($Locks -ine $lockRoot) { $arguments += @('-McpLockRoot', $Locks) }
    if ($Server) { $arguments += @('-Servidor', $Server) }
    if ($Evidence) { $arguments += @('-CatalogEvidencePath', $Evidence) }
    if ($FailurePoint -ne 'None') { $arguments += @('-McpTestFailurePoint', $FailurePoint) }
    if ($Confirm) { $arguments += '-Confirmar' }
    $output = @(& $pwsh @arguments 2>&1)
    Write-Host "ExitCode: $LASTEXITCODE"
    Write-Host "Output:"
    $output | ForEach-Object { Write-Host "  $_" }
    [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
}

# First, run the journal failure point to set up state
Write-Host "=== Step 1: Activar with AfterOverlayJournal ==="
$journaledInactiveActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -FailurePoint 'AfterOverlayJournal' -Confirm

# Then rollback
Write-Host "=== Step 2: Verificar with AfterOverlayRollback ==="
$evidencePath = Join-Path $repoRoot 'test\evidence\kgh-microsoft-learn-evidence.json'
$rollbackInactiveAction = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Evidence $evidencePath -FailurePoint 'AfterOverlayRollback'

# Now test AfterOverlayWrite
Write-Host "=== Step 3: Activar with AfterOverlayWrite ==="
$interruptedActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -FailurePoint 'AfterOverlayWrite' -Confirm