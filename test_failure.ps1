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

& pwsh -NoLogo -NoProfile -File "$repoRoot\scripts\Administrar-KiloTeam-Piloto.ps1" `
    -Dominio Mcp `
    -Accion Activar `
    -Servidor kgh-microsoft-learn `
    -TestOnly `
    -McpTestFailurePoint AfterOverlayWrite `
    -Confirmar `
    -McpInstallRoot $installRoot `
    -McpStateRoot $stateRoot `
    -NativeConfigRoot $configRoot `
    -McpTemplatePath $templatePath `
    -McpLockRoot $lockRoot 2>&1