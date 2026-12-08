# Version: 0.3.0 | Fecha: 2026-12-08
# Pruebas sintéticas del ciclo de vida MCP, sin tocar configuración global.
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 7) { throw 'PowerShell 7 is required.' }

$manager = Join-Path $PSScriptRoot 'Administrar-KiloTeam-Piloto.ps1'
$repoRoot = Split-Path -Path $PSScriptRoot -Parent
$templatePath = Join-Path $repoRoot 'integration\mcp\global-mcp.template.json'
$pwsh = (Get-Command pwsh -ErrorAction Stop).Source
$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('kgh-mcp-manager-' + [Guid]::NewGuid().ToString('N'))
$installRoot = Join-Path $testRoot 'install'
$stateRoot = Join-Path $testRoot 'state'
$configRoot = Join-Path $testRoot 'config'

function Invoke-McpAction {
    param(
        [string]$Action,
        [string]$Server = '',
        [string]$Template = $templatePath,
        [string]$Locks = (Join-Path $repoRoot 'integration\mcp\locks'),
        [string]$Install = $installRoot,
        [string]$State = $stateRoot,
        [string]$Config = $configRoot,
        [string]$Evidence = '',
        [switch]$Confirm
    )
    $arguments = @('-NoLogo', '-NoProfile', '-File', $manager, '-Dominio', 'Mcp', '-Accion', $Action,
        '-TestOnly', '-McpInstallRoot', $Install, '-McpStateRoot', $State, '-NativeConfigRoot', $Config)
    if ($Template -ine $templatePath) { $arguments += @('-McpTemplatePath', $Template) }
    if ($Locks -ine (Join-Path $repoRoot 'integration\mcp\locks')) { $arguments += @('-McpLockRoot', $Locks) }
    if ($Server) { $arguments += @('-Servidor', $Server) }
    if ($Evidence) { $arguments += @('-CatalogEvidencePath', $Evidence) }
    if ($Confirm) { $arguments += '-Confirmar' }
    $output = @(& $pwsh @arguments 2>&1)
    [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
}

function Assert-Result {
    param($Result, [int]$Expected, [string]$Name)
    if ($Result.ExitCode -ne $Expected) {
        $Result.Output | ForEach-Object { Write-Error $_ }
        throw "FAIL: $Name expected exit $Expected, got $($Result.ExitCode)"
    }
}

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

try {
    $diagnostic = Invoke-McpAction -Action 'Diagnostico'
    Assert-Result $diagnostic 0 'read-only MCP diagnosis'
    $statuses = $diagnostic.Output -join "`n" | ConvertFrom-Json
    if ($statuses.Count -ne 6 -or @($statuses | Where-Object defaultEnabled).Count) {
        throw 'FAIL: expected six optional tools, all disabled by default'
    }
    if (@($statuses | Where-Object { $_.id -eq 'kgh-playwright' -and $_.lockAvailable }).Count) {
        throw 'FAIL: Playwright without a portable lock was reported available'
    }
    if (Test-Path -LiteralPath $testRoot) { throw 'FAIL: diagnosis created state or configuration' }
    Write-Output 'PASS: read-only diagnosis; six optional tools default disabled'

    $remoteAcquisition = Invoke-McpAction -Action 'Adquirir' -Server 'kgh-microsoft-learn' -Confirm
    Assert-Result $remoteAcquisition 0 'remote service does not require local acquisition'
    if (($remoteAcquisition.Output -join '') -notmatch 'REMOTE_PACKAGE_NOT_REQUIRED') {
        throw 'FAIL: remote service was treated as an installable local package'
    }
    if (Test-Path -LiteralPath $testRoot) { throw 'FAIL: remote source check mutated local roots' }
    Write-Output 'PASS: remote Learn source requires no local package'

    $blockedAcquire = Invoke-McpAction -Action 'Adquirir' -Server 'kgh-context7' -Confirm
    Assert-Result $blockedAcquire 5 'supply-chain gate'
    if (($blockedAcquire.Output -join ' ') -notmatch 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED') {
        throw 'FAIL: acquisition did not report the pending review gate'
    }
    if (Test-Path -LiteralPath $testRoot) { throw 'FAIL: blocked acquisition mutated a root' }
    Write-Output 'PASS: local package acquisition blocked before any root mutation'

    $syntheticTemplate = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $syntheticTemplate.toolManagement['kgh-microsoft-learn'].runtimeReady = $true
    $templateCopy = Join-Path $testRoot 'global-mcp.template.json'
    [IO.Directory]::CreateDirectory($testRoot) | Out-Null
    [IO.File]::WriteAllText($templateCopy, (ConvertTo-Json -InputObject $syntheticTemplate -Depth 30), [Text.UTF8Encoding]::new($false))
    Set-PrivateTestAcl -Path $stateRoot
    [IO.Directory]::CreateDirectory($configRoot) | Out-Null
    $evidencePath = Join-Path $stateRoot 'learn-tools.json'
    $evidence = @{
        schemaVersion = 1
        source = 'kilo-native-tools-list'
        permissionStatus = 'OBSERVED_EFFECTIVE'
        serverId = 'kgh-microsoft-learn'
        capturedAt = [DateTimeOffset]::UtcNow.ToString('o')
        toolNames = @('kgh-microsoft-learn_microsoft_docs_search', 'kgh-microsoft-learn_microsoft_docs_fetch')
        rolePermissions = @{
            'team-research' = @('kgh-microsoft-learn_microsoft_docs_search', 'kgh-microsoft-learn_microsoft_docs_fetch')
            'team-architect' = @('kgh-microsoft-learn_microsoft_docs_search', 'kgh-microsoft-learn_microsoft_docs_fetch')
        }
    }
    [IO.File]::WriteAllText($evidencePath, (ConvertTo-Json -InputObject $evidence -Depth 10), [Text.UTF8Encoding]::new($false))

    $observed = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $observed 0 'catalog evidence parsing'
    if (($observed.Output -join '') -notmatch 'CATALOG_OBSERVED') { throw 'FAIL: catalog evidence was not recorded' }
    Write-Output 'PASS: synthetic native-catalog and role-permission evidence parsed'

    $enabled = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $enabled 0 'owned global overlay activation'
    $overlay = Get-Content -LiteralPath (Join-Path $configRoot 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (-not $overlay.mcp.'kgh-microsoft-learn'.enabled) { throw 'FAIL: MCP server did not become enabled in its owned overlay' }
    $learnPermissions = $overlay.agent.'team-research'.permission
    $backendPermissions = $overlay.agent.'team-backend'.permission
    if ($learnPermissions['kgh-microsoft-learn_microsoft_docs_search'] -ne 'allow' -or
        $learnPermissions['kgh-microsoft-learn_microsoft_docs_fetch'] -ne 'allow' -or
        $backendPermissions['kgh-microsoft-learn_microsoft_docs_search'] -ne 'deny') { throw 'FAIL: per-specialist MCP permissions were not minimized' }
    Write-Output 'PASS: owned overlay applied only exact team permissions'

    $overlayDiagnostic = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $overlayDiagnostic 0 'owned overlay integrity diagnosis'
    if (($overlayDiagnostic.Output -join '' | ConvertFrom-Json).overlay -ne 'CONSISTENT') {
        throw 'FAIL: manager did not report the hash-owned overlay as consistent'
    }

    $oldInstall = Join-Path $installRoot 'packages\kgh-microsoft-learn\remote-old'
    [IO.Directory]::CreateDirectory($oldInstall) | Out-Null
    $statePath = Join-Path $stateRoot 'mcp-tools.json'
    $state = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $current = $state.servers['kgh-microsoft-learn']
    $oldConfig = $syntheticTemplate.nativeMcpEntries['kgh-microsoft-learn'].Clone()
    $oldConfig.enabled = $true
    $current.previous = @{
        version = 'remote-service-previous'
        installedPath = $oldInstall
        active = $true
        activeVersion = 'remote-service-previous'
        nativeConfig = $oldConfig
        softwareStatus = 'NOT_APPLICABLE'
        catalogStatus = 'OBSERVED_FROM_EVIDENCE'
        permissionStatus = 'OBSERVED_EFFECTIVE'
        rolePermissions = $current.rolePermissions
        toolNames = $current.toolNames
    }
    [IO.File]::WriteAllText($statePath, (ConvertTo-Json -InputObject $state -Depth 30), [Text.UTF8Encoding]::new($false))
    $restored = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $restored 0 'selective previous-version restoration'
    $restoredState = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($restoredState.servers['kgh-microsoft-learn'].version -ne 'remote-service-previous' -or
        -not $restoredState.servers['kgh-microsoft-learn'].active) { throw 'FAIL: selective restore did not restore previous server state' }
    Write-Output 'PASS: selective restoration reinstated the previous tool state'

    $disabled = Invoke-McpAction -Action 'Desactivar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $disabled 0 'selective MCP deactivation'
    if (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json')) { throw 'FAIL: empty owned overlay was not removed' }
    Write-Output 'PASS: selective deactivation removed the now-empty owned overlay'

    $userConfig = Join-Path $configRoot 'kilo.json'
    [IO.File]::WriteAllText($userConfig, '{"mcp":{"operator-owned":{"type":"remote","url":"https://example.invalid","enabled":false}}}', [Text.UTF8Encoding]::new($false))
    $collision = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $collision 5 'preserve pre-existing user configuration'
    if ((Get-Content -LiteralPath $userConfig -Raw -Encoding UTF8) -notmatch 'operator-owned') {
        throw 'FAIL: existing user configuration was changed'
    }
    Write-Output 'PASS: pre-existing user config collision preserved'

    $driftInstall = Join-Path $testRoot 'drift-install'
    $driftState = Join-Path $testRoot 'drift-state'
    $driftConfig = Join-Path $testRoot 'drift-config'
    Set-PrivateTestAcl -Path $driftState
    [IO.Directory]::CreateDirectory($driftConfig) | Out-Null
    $driftEvidence = Join-Path $driftState 'learn-tools.json'
    [IO.File]::WriteAllText($driftEvidence, (ConvertTo-Json -InputObject $evidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $driftVerified = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Install $driftInstall -State $driftState -Config $driftConfig -Evidence $driftEvidence
    Assert-Result $driftVerified 0 'drift fixture verification'
    $driftActivated = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Install $driftInstall -State $driftState -Config $driftConfig -Confirm
    Assert-Result $driftActivated 0 'drift fixture activation'
    $driftOverlayPath = Join-Path $driftConfig 'kilo.json'
    $driftOverlay = Get-Content -LiteralPath $driftOverlayPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $driftOverlay.operatorEdit = 'preserve'
    [IO.File]::WriteAllText($driftOverlayPath, (ConvertTo-Json -InputObject $driftOverlay -Depth 30), [Text.UTF8Encoding]::new($false))
    $driftResult = Invoke-McpAction -Action 'Desactivar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Install $driftInstall -State $driftState -Config $driftConfig -Confirm
    Assert-Result $driftResult 5 'reject configuration drift'
    if (($driftResult.Output -join ' ') -notmatch 'KGH_MCP_NATIVE_CONFIG_DRIFT' -or
        (Get-Content -LiteralPath $driftOverlayPath -Raw -Encoding UTF8) -notmatch 'operatorEdit') {
        throw 'FAIL: external overlay drift was not rejected and preserved'
    }
    Write-Output 'PASS: drifted owned overlay rejected without overwriting the external edit'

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
    $portableConfigData = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $portableConfigData.toolManagement['kgh-codebase-memory'].artifactSha256 = $artifactHash
    $portableConfigData.toolManagement['kgh-codebase-memory'].supplyChainStatus = 'PASS'
    $portableConfigData.toolManagement['kgh-codebase-memory'].installScriptsReviewed = $true
    [IO.File]::WriteAllText($portableTemplate, (ConvertTo-Json -InputObject $portableConfigData -Depth 30), [Text.UTF8Encoding]::new($false))
    $portableAcquire = Invoke-McpAction -Action 'Adquirir' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableAcquire 0 'synthetic portable acquisition'
    $portableInstallResult = Invoke-McpAction -Action 'Instalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableInstallResult 0 'synthetic portable promotion'
    $portableVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks
    Assert-Result $portableVerify 0 'synthetic portable integrity verification'
    if (($portableVerify.Output -join '') -notmatch 'SOFTWARE_VERIFIED') { throw 'FAIL: portable package was not verified' }
    $installedPortable = @(Get-ChildItem -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory') -Filter 'CodebaseMemory.exe' -File -Recurse)
    if ($installedPortable.Count -ne 1 -or (Get-FileHash -LiteralPath $installedPortable[0].FullName -Algorithm SHA256).Hash.ToLowerInvariant() -ne $artifactHash) {
        throw 'FAIL: portable artifact content changed during acquisition and promotion'
    }
    $upToDate = Invoke-McpAction -Action 'Actualizar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $upToDate 0 'idempotent update on unchanged lock'
    if (($upToDate.Output -join '') -notmatch 'UP_TO_DATE') { throw 'FAIL: unchanged tool lock was reacquired' }
    $artifactDescriptor.version = '0.12.2'
    $artifactDescriptor.sourceUrl = 'https://github.com/DeusData/codebase-memory-mcp/releases/download/v0.12.2/CodebaseMemory.exe'
    [IO.File]::WriteAllText((Join-Path $portableLock 'artifact.json'), (ConvertTo-Json -InputObject $artifactDescriptor -Depth 5), [Text.UTF8Encoding]::new($false))
    $portableConfigData.toolManagement['kgh-codebase-memory'].version = '0.12.2'
    [IO.File]::WriteAllText($portableTemplate, (ConvertTo-Json -InputObject $portableConfigData -Depth 30), [Text.UTF8Encoding]::new($false))
    $portableUpdate = Invoke-McpAction -Action 'Actualizar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableUpdate 0 'synthetic selective update'
    $portableUpdatedVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks
    Assert-Result $portableUpdatedVerify 0 'synthetic updated package verification'
    $portableRestore = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableRestore 0 'synthetic previous-version restore'
    $portableStateData = Get-Content -LiteralPath (Join-Path $portableState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($portableStateData.servers['kgh-codebase-memory'].version -ne '0.12.1') { throw 'FAIL: portable restore did not select the previous installed version' }
    Write-Output 'PASS: portable acquisition, isolated install, exact hash, update and previous-version restore on synthetic artifact'
    Write-Output 'PASS: all GlobalMcpAdmin synthetic cases'

} finally {
    if (Test-Path -LiteralPath $testRoot) { Remove-Item -LiteralPath $testRoot -Recurse -Force }
}
