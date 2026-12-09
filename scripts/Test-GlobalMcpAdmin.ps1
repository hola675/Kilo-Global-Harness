# Version: 0.6.5 | Fecha: 2026-12-08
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
        [string]$FailurePoint = 'None',
        [switch]$Confirm
    )
    $arguments = @('-NoLogo', '-NoProfile', '-File', $manager, '-Dominio', 'Mcp', '-Accion', $Action,
        '-TestOnly', '-McpInstallRoot', $Install, '-McpStateRoot', $State, '-NativeConfigRoot', $Config)
    if ($Template -ine $templatePath) { $arguments += @('-McpTemplatePath', $Template) }
    if ($Locks -ine (Join-Path $repoRoot 'integration\mcp\locks')) { $arguments += @('-McpLockRoot', $Locks) }
    if ($Server) { $arguments += @('-Servidor', $Server) }
    if ($Evidence) { $arguments += @('-CatalogEvidencePath', $Evidence) }
    if ($FailurePoint -ne 'None') { $arguments += @('-McpTestFailurePoint', $FailurePoint) }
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

    $wrongDomainArgs = @('-NoLogo', '-NoProfile', '-File', $manager, '-Dominio', 'Nucleo', '-Accion', 'Diagnostico', '-Servidor', 'kgh-context7')
    $wrongDomainOutput = @(& $pwsh @wrongDomainArgs 2>&1)
    if ($LASTEXITCODE -ne 5 -or ($wrongDomainOutput -join ' ') -notmatch 'KGH_MCP_OPTIONS_REQUIRE_DOMAIN') {
        throw 'FAIL: MCP-specific parameters were accepted by the core domain'
    }
    $wrongDomainFailureArgs = @('-NoLogo', '-NoProfile', '-File', $manager, '-Dominio', 'Nucleo', '-Accion', 'Diagnostico', '-McpTestFailurePoint', 'AfterOverlayWrite')
    $wrongDomainFailureOutput = @(& $pwsh @wrongDomainFailureArgs 2>&1)
    if ($LASTEXITCODE -ne 5 -or ($wrongDomainFailureOutput -join ' ') -notmatch 'KGH_MCP_OPTIONS_REQUIRE_DOMAIN') {
        throw 'FAIL: MCP test-only failure injection was accepted by the core domain'
    }
    Write-Output 'PASS: core domain rejects MCP-only parameters'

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
        }
    }
    [IO.File]::WriteAllText($evidencePath, (ConvertTo-Json -InputObject $evidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $invalidEvidence = $evidence.Clone()
    $invalidEvidence.rolePermissions = @{ 'team-backend' = @('kgh-microsoft-learn_microsoft_docs_search') }
    $invalidEvidencePath = Join-Path $stateRoot 'invalid-learn-tools.json'
    [IO.File]::WriteAllText($invalidEvidencePath, (ConvertTo-Json -InputObject $invalidEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $invalidRole = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $invalidEvidencePath
    Assert-Result $invalidRole 5 'reject role permissions outside the allowlist'
    if (($invalidRole.Output -join ' ') -notmatch 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE' -or
        (Test-Path -LiteralPath (Join-Path $stateRoot 'mcp-tools.json'))) {
        throw 'FAIL: unlisted specialist permission was accepted or persisted'
    }

    $observed = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $observed 0 'catalog evidence parsing'
    if (($observed.Output -join '') -notmatch 'CATALOG_OBSERVED') { throw 'FAIL: catalog evidence was not recorded' }
    $statePath = Join-Path $stateRoot 'mcp-tools.json'
    $currentState = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($currentState.schemaVersion -ne 2) { throw 'FAIL: new state did not use schema version 2' }
    $currentState.schemaVersion = 1
    [IO.File]::WriteAllText($statePath, (ConvertTo-Json -InputObject $currentState -Depth 30), [Text.UTF8Encoding]::new($false))
    $legacyRemoteDiagnostic = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $legacyRemoteDiagnostic 0 'read legacy schema version 1 state'
    if (($legacyRemoteDiagnostic.Output -join '') -notmatch 'kgh-microsoft-learn' -or
        (Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable).schemaVersion -ne 1) {
        throw 'FAIL: read-only legacy state migration changed persisted state or hid the server'
    }
    $legacyRoot = Join-Path $testRoot 'legacy-state'
    $legacyInstallRoot = Join-Path $legacyRoot 'install'
    $legacyConfigRoot = Join-Path $legacyRoot 'config'
    $legacyInstalledPath = Join-Path $legacyInstallRoot 'packages\kgh-context7\legacy'
    [IO.Directory]::CreateDirectory($legacyInstalledPath) | Out-Null
    [IO.Directory]::CreateDirectory($legacyConfigRoot) | Out-Null
    Set-PrivateTestAcl -Path $legacyInstallRoot
    $legacyRecord = @{
        version = '1.0.0'; lockHash = 'legacy-lock-hash'; installedPath = $legacyInstalledPath
        active = $false; activeVersion = $null; previous = $null; softwareStatus = 'PASS'
        catalogStatus = 'NOT_VERIFIED'; permissionStatus = 'NOT_VERIFIED'; toolNames = @(); rolePermissions = @{}
    }
    $legacyState = @{
        schemaVersion = 1; installRoot = [IO.Path]::GetFullPath($legacyInstallRoot)
        overlayPath = $null; overlayHash = $null; pendingOverlay = $null; runtimeFiles = @{}
        servers = @{ 'kgh-context7' = $legacyRecord }
    }
    $stateBeforeLegacyFixture = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8
    try {
        [IO.File]::WriteAllText($statePath, (ConvertTo-Json -InputObject $legacyState -Depth 30), [Text.UTF8Encoding]::new($false))
        $legacyVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-context7' -Template $templateCopy -Install $legacyInstallRoot -State $stateRoot -Config $legacyConfigRoot
        Assert-Result $legacyVerify 5 'fail closed on legacy npm state without tree integrity metadata'
        $legacyStatus = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-context7' -Template $templateCopy -Install $legacyInstallRoot -State $stateRoot -Config $legacyConfigRoot
        Assert-Result $legacyStatus 0 'diagnose legacy npm state requiring reinstall'
        $legacyStatusEntry = @($legacyStatus.Output -join '' | ConvertFrom-Json | Where-Object id -eq 'kgh-context7')[0]
        $legacyStateAfterVerify = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        if (($legacyVerify.Output -join ' ') -notmatch 'KGH_MCP_REINSTALL_REQUIRED' -or
            $legacyStatusEntry.softwareStatus -ne 'REINSTALL_REQUIRED' -or
            $legacyStateAfterVerify.schemaVersion -ne 1 -or
            -not $legacyStateAfterVerify.servers.ContainsKey('kgh-context7')) {
            throw 'FAIL: legacy npm state was not preserved and reported for safe reinstallation'
        }
    } finally {
        [IO.File]::WriteAllText($statePath, $stateBeforeLegacyFixture, [Text.UTF8Encoding]::new($false))
    }
    Write-Output 'PASS: schema v1 state reads safely; legacy package without tree hash requires reinstall'
    Write-Output 'PASS: synthetic native-catalog and role-permission evidence parsed'

    $unconfirmedActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $unconfirmedActivation 5 'require confirmation before MCP activation'
    if (($unconfirmedActivation.Output -join ' ') -notmatch 'KGH_MCP_MUTATION_REQUIRES_CONFIRM' -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: activation without explicit confirmation mutated configuration'
    }
    $unconfirmedUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $unconfirmedUninstall 5 'require confirmation before MCP uninstall'
    if (($unconfirmedUninstall.Output -join ' ') -notmatch 'KGH_MCP_MUTATION_REQUIRES_CONFIRM' -or
        -not (Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable).servers.ContainsKey('kgh-microsoft-learn')) {
        throw 'FAIL: uninstall without explicit confirmation mutated server state'
    }
    Write-Output 'PASS: activation without confirmation is rejected without side effects'

    $journaledInactiveActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -FailurePoint 'AfterOverlayJournal' -Confirm
    Assert-Result $journaledInactiveActivation 5 'rollback activation interrupted before overlay write'
    $rollbackInactiveAction = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath -FailurePoint 'AfterOverlayRollback'
    Assert-Result $rollbackInactiveAction 5 'recover activation journal to previous inactive state'
    $rollbackInactiveState = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($journaledInactiveActivation.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_OVERLAY_JOURNAL' -or
        ($rollbackInactiveAction.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_OVERLAY_ROLLBACK' -or
        $rollbackInactiveState.pendingOverlay -or
        $rollbackInactiveState.servers['kgh-microsoft-learn'].active -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: interrupted activation did not roll back to its prior inactive state'
    }

    $interruptedActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -FailurePoint 'AfterOverlayWrite' -Confirm
    Assert-Result $interruptedActivation 5 'recoverable overlay transaction interruption'
    if (($interruptedActivation.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_OVERLAY_WRITE') {
        throw 'FAIL: failure injection did not stop after overlay write'
    }
    $pendingDiagnostic = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $pendingDiagnostic 0 'pending overlay transaction diagnosis'
    $stateAfterSchemaUpgrade = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($pendingDiagnostic.Output -join '' | ConvertFrom-Json).overlay -ne 'PENDING_TRANSACTION' -or
        $stateAfterSchemaUpgrade.schemaVersion -ne 2) {
        throw 'FAIL: interrupted overlay transaction was not reported as pending'
    }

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

    $restrictedTemplateData = Get-Content -LiteralPath $templateCopy -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $restrictedTemplateData.roleToolCandidatesUnverifiedCatalog['team-research'] = @(
        $restrictedTemplateData.roleToolCandidatesUnverifiedCatalog['team-research'] | Where-Object { $_ -ne 'kgh-microsoft-learn_microsoft_docs_fetch' }
    )
    $restrictedTemplatePath = Join-Path $testRoot 'restricted-candidates-template.json'
    [IO.File]::WriteAllText($restrictedTemplatePath, (ConvertTo-Json -InputObject $restrictedTemplateData -Depth 30), [Text.UTF8Encoding]::new($false))
    $candidateDriftActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $restrictedTemplatePath -Confirm
    Assert-Result $candidateDriftActivation 5 'revalidate stored permissions against current candidates'
    $stateAfterCandidateDrift = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($candidateDriftActivation.Output -join ' ') -notmatch 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE' -or
        $stateAfterCandidateDrift.servers['kgh-microsoft-learn'].active -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: current template candidate removal did not reject activation and revoke the old overlay'
    }
    $validRecheck = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $validRecheck 0 're-verify after restoring current candidate list'
    $validReactivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $validReactivation 0 'reactivate after candidate policy is valid'

    $invalidActiveEvidence = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $invalidEvidencePath
    Assert-Result $invalidActiveEvidence 5 'revoke active server when evidence permissions are rejected'
    $stateAfterInvalidActiveEvidence = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($invalidActiveEvidence.Output -join ' ') -notmatch 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE' -or
        $stateAfterInvalidActiveEvidence.servers['kgh-microsoft-learn'].active -or
        $stateAfterInvalidActiveEvidence.servers['kgh-microsoft-learn'].permissionStatus -ne 'NOT_VERIFIED' -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: invalid evidence left stale active permissions in the native overlay'
    }
    $validRecheck = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $validRecheck 0 're-verify after rejected active evidence'
    $validReactivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $validReactivation 0 'reactivate after valid evidence refresh'

    $overlayBeforeBlockedRevocation = Get-Content -LiteralPath (Join-Path $configRoot 'kilo.json') -Raw -Encoding UTF8
    try {
        $externallyEditedOverlay = $overlayBeforeBlockedRevocation | ConvertFrom-Json -AsHashtable
        $externallyEditedOverlay.operatorEdit = 'preserve'
        [IO.File]::WriteAllText((Join-Path $configRoot 'kilo.json'), (ConvertTo-Json -InputObject $externallyEditedOverlay -Depth 30), [Text.UTF8Encoding]::new($false))
        $blockedRevocation = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $invalidEvidencePath
        Assert-Result $blockedRevocation 5 'report blocked revocation without overwriting config drift'
        $blockedActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
        Assert-Result $blockedActivation 5 'refuse reactivation while revocation remains blocked'
        $blockedDiagnostic = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-microsoft-learn' -Template $templateCopy
        Assert-Result $blockedDiagnostic 0 'diagnose revocation blocked by external configuration drift'
        $blockedState = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        $blockedEntry = @($blockedDiagnostic.Output -join '' | ConvertFrom-Json | Where-Object id -eq 'kgh-microsoft-learn')[0]
        if (($blockedRevocation.Output -join ' ') -notmatch 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT' -or
            ($blockedActivation.Output -join ' ') -notmatch 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT' -or
            $blockedEntry.revocationStatus -ne 'BLOCKED_CONFIG_DRIFT' -or
            -not $blockedState.servers['kgh-microsoft-learn'].active -or
            (Get-Content -LiteralPath (Join-Path $configRoot 'kilo.json') -Raw -Encoding UTF8) -notmatch 'operatorEdit') {
            throw 'FAIL: drifted-config revocation was not explicitly blocked while preserving external changes'
        }
    } finally {
        [IO.File]::WriteAllText((Join-Path $configRoot 'kilo.json'), $overlayBeforeBlockedRevocation, [Text.UTF8Encoding]::new($false))
    }
    $recheckedAfterBlockedRevocation = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $recheckedAfterBlockedRevocation 0 'clear blocked revocation after owner restores managed overlay'
    $reactivatedAfterBlockedRevocation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $reactivatedAfterBlockedRevocation 0 'reactivate only after a fresh verification'
    Write-Output 'PASS: external overlay drift blocks revocation visibly without overwriting the owner edit'

    $interruptedRejectedEvidence = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $invalidEvidencePath -FailurePoint 'AfterOverlayJournal'
    Assert-Result $interruptedRejectedEvidence 5 'persist revocation intent before interrupted rejected-evidence update'
    $stateBeforeRevocationRecovery = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($interruptedRejectedEvidence.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_OVERLAY_JOURNAL' -or
        -not $stateBeforeRevocationRecovery.pendingOverlay.failClosed -or
        ($stateBeforeRevocationRecovery.pendingOverlay.targetTempPath -and (Test-Path -LiteralPath $stateBeforeRevocationRecovery.pendingOverlay.targetTempPath)) -or
        -not (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: fail-closed intent was not durable before creating the target temporary file'
    }
    $revocationRecovery = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $invalidEvidencePath
    Assert-Result $revocationRecovery 5 'recover interrupted fail-closed evidence revocation'
    $stateAfterRevocationRecovery = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($revocationRecovery.Output -join ' ') -notmatch 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE' -or
        $stateAfterRevocationRecovery.pendingOverlay -or
        $stateAfterRevocationRecovery.servers['kgh-microsoft-learn'].active -or
        $stateAfterRevocationRecovery.servers['kgh-microsoft-learn'].rolePermissions.Count -ne 0 -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: interrupted rejected-evidence verification restored the previous active permissions'
    }
    $reverifiedAfterRevocation = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $reverifiedAfterRevocation 0 'refresh valid catalog after recovered revocation'
    $validReactivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $validReactivation 0 'reactivate after recovered revocation using fresh evidence'

    $staleEvidence = $evidence.Clone()
    $staleEvidence.capturedAt = [DateTimeOffset]::UtcNow.AddHours(-25).ToString('o')
    $staleEvidencePath = Join-Path $stateRoot 'stale-learn-tools.json'
    [IO.File]::WriteAllText($staleEvidencePath, (ConvertTo-Json -InputObject $staleEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $staleActiveEvidence = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $staleEvidencePath
    Assert-Result $staleActiveEvidence 5 'revoke active server when evidence expires'
    $stateAfterStaleEvidence = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($staleActiveEvidence.Output -join ' ') -notmatch 'KGH_MCP_EVIDENCE_STALE' -or
        $stateAfterStaleEvidence.servers['kgh-microsoft-learn'].active -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: stale evidence left the prior active overlay enabled'
    }
    $validRecheck = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $validRecheck 0 're-verify after expired active evidence'
    $validReactivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $validReactivation 0 'reactivate after fresh evidence'

    $coOverlayRoot = Join-Path $testRoot 'fail-closed-co-overlay'
    $coState = Join-Path $coOverlayRoot 'state'
    $coInstall = Join-Path $coOverlayRoot 'install'
    $coConfig = Join-Path $coOverlayRoot 'config'
    $coLocks = Join-Path $repoRoot 'integration\mcp\locks'
    [IO.Directory]::CreateDirectory($coConfig) | Out-Null
    Set-PrivateTestAcl -Path $coState
    $coTemplate = Get-Content -LiteralPath $templateCopy -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $sidecarId = 'kgh-learn-sidecar'
    $coTemplate.nativeMcpEntries[$sidecarId] = ConvertTo-Json -InputObject $coTemplate.nativeMcpEntries['kgh-microsoft-learn'] -Depth 30 | ConvertFrom-Json -AsHashtable
    $coTemplate.toolManagement[$sidecarId] = ConvertTo-Json -InputObject $coTemplate.toolManagement['kgh-microsoft-learn'] -Depth 30 | ConvertFrom-Json -AsHashtable
    $sidecarTool = "${sidecarId}_microsoft_docs_search"
    $coTemplate.roleToolCandidatesUnverifiedCatalog['team-research'] = @(
        $coTemplate.roleToolCandidatesUnverifiedCatalog['team-research'] + $sidecarTool | Sort-Object -Unique
    )
    $coTemplatePath = Join-Path $coOverlayRoot 'global-mcp.template.json'
    [IO.File]::WriteAllText($coTemplatePath, (ConvertTo-Json -InputObject $coTemplate -Depth 30), [Text.UTF8Encoding]::new($false))
    $sidecarEvidencePath = Join-Path $coState 'sidecar-tools.json'
    $sidecarEvidence = @{
        schemaVersion = 1; serverId = $sidecarId; source = 'kilo-native-tools-list'
        capturedAt = [DateTimeOffset]::UtcNow.ToString('o'); permissionStatus = 'OBSERVED_EFFECTIVE'
        toolNames = @($sidecarTool); rolePermissions = @{ 'team-research' = @($sidecarTool) }
    }
    [IO.File]::WriteAllText($sidecarEvidencePath, (ConvertTo-Json -InputObject $sidecarEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $coLearnEvidencePath = Join-Path $coState 'learn-tools.json'
    [IO.File]::WriteAllText($coLearnEvidencePath, (ConvertTo-Json -InputObject $evidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $sidecarVerify = Invoke-McpAction -Action 'Verificar' -Server $sidecarId -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Evidence $sidecarEvidencePath
    Assert-Result $sidecarVerify 0 'verify synthetic secondary remote overlay'
    $sidecarActivate = Invoke-McpAction -Action 'Activar' -Server $sidecarId -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Confirm
    Assert-Result $sidecarActivate 0 'activate secondary remote overlay'
    $coLearnVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Evidence $coLearnEvidencePath
    Assert-Result $coLearnVerify 0 'verify Learn alongside secondary active overlay'
    $coLearnActivate = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Confirm
    Assert-Result $coLearnActivate 0 'activate Learn alongside secondary overlay'
    $coInvalidEvidence = $invalidEvidence.Clone()
    $coInvalidEvidencePath = Join-Path $coState 'invalid-learn-tools.json'
    [IO.File]::WriteAllText($coInvalidEvidencePath, (ConvertTo-Json -InputObject $coInvalidEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $coInterruptedRevocation = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Evidence $coInvalidEvidencePath -FailurePoint 'AfterOverlayTempStage'
    Assert-Result $coInterruptedRevocation 5 'interrupt after staging fail-closed target overlay'
    $coPending = Get-Content -LiteralPath (Join-Path $coState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (-not $coPending.pendingOverlay.failClosed -or -not $coPending.pendingOverlay.targetTempPath -or
        -not (Test-Path -LiteralPath $coPending.pendingOverlay.targetTempPath -PathType Leaf)) {
        throw 'FAIL: fail-closed target temp did not remain after the staged interruption'
    }
    $coTargetTempPath = $coPending.pendingOverlay.targetTempPath
    Remove-Item -LiteralPath $coTargetTempPath -Force
    $coRecovery = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $coTemplatePath -Install $coInstall -State $coState -Config $coConfig -Locks $coLocks -Evidence $coInvalidEvidencePath
    Assert-Result $coRecovery 5 'recover fail-closed revocation with a coexisting overlay'
    $coStateAfterRecovery = Get-Content -LiteralPath (Join-Path $coState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $coOverlayAfterRecovery = Get-Content -LiteralPath (Join-Path $coConfig 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($coStateAfterRecovery.pendingOverlay -or $coStateAfterRecovery.servers['kgh-microsoft-learn'].active -or
        -not $coStateAfterRecovery.servers[$sidecarId].active -or
        $coOverlayAfterRecovery.mcp.ContainsKey('kgh-microsoft-learn') -or
        -not $coOverlayAfterRecovery.mcp.ContainsKey($sidecarId) -or
        $coOverlayAfterRecovery.agent.'team-research'.permission[$sidecarTool] -ne 'allow' -or
        (Test-Path -LiteralPath $coTargetTempPath) -or
        @(Get-ChildItem -LiteralPath $coConfig -Filter 'kilo.json.*.tmp' -File).Count) {
        throw 'FAIL: lost-temp revocation did not rebuild and commit while preserving the other active MCP overlay'
    }
    Write-Output 'PASS: lost-temp revocation rebuilt the target and preserved the coexisting active overlay'

    $reducedEvidence = $evidence.Clone()
    $reducedEvidence.rolePermissions = @{ 'team-research' = @('kgh-microsoft-learn_microsoft_docs_search') }
    $reducedEvidencePath = Join-Path $stateRoot 'reduced-learn-tools.json'
    [IO.File]::WriteAllText($reducedEvidencePath, (ConvertTo-Json -InputObject $reducedEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $activePermissionRefresh = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $reducedEvidencePath
    Assert-Result $activePermissionRefresh 0 'deactivate active server before applying changed permission evidence'
    if (($activePermissionRefresh.Output -join '') -notmatch 'VERIFIED_DEACTIVATED' -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: verification retained an active overlay after catalog permissions changed'
    }
    $reactivatedWithReducedPermissions = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $reactivatedWithReducedPermissions 0 'explicit reactivation after permission refresh'
    $reducedOverlay = Get-Content -LiteralPath (Join-Path $configRoot 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($reducedOverlay.agent.'team-research'.permission['kgh-microsoft-learn_microsoft_docs_search'] -ne 'allow' -or
        $reducedOverlay.agent.'team-research'.permission['kgh-microsoft-learn_microsoft_docs_fetch'] -ne 'deny') {
        throw 'FAIL: reactivation did not apply the reduced effective tool permissions'
    }
    Write-Output 'PASS: changed permission evidence deactivates first and requires explicit reactivation'

    $overlayDiagnostic = Invoke-McpAction -Action 'Diagnostico' -Server 'kgh-microsoft-learn' -Template $templateCopy
    Assert-Result $overlayDiagnostic 0 'owned overlay integrity diagnosis'
    if (($overlayDiagnostic.Output -join '' | ConvertFrom-Json).overlay -ne 'CONSISTENT') {
        throw 'FAIL: manager did not report the hash-owned overlay as consistent'
    }

    $restoreWithoutTarget = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $restoreWithoutTarget 5 'remote service without a versioned restore target'
    if (($restoreWithoutTarget.Output -join ' ') -notmatch 'KGH_MCP_NO_RESTORE_TARGET' -or
        -not (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: missing restore target was not rejected without changing the active overlay'
    }
    Write-Output 'PASS: missing remote restore target failed without altering active configuration'

    $interruptedDeactivate = Invoke-McpAction -Action 'Desactivar' -Server 'kgh-microsoft-learn' -Template $templateCopy -FailurePoint 'AfterOverlayJournal' -Confirm
    Assert-Result $interruptedDeactivate 5 'fail-closed deactivation interrupted after journal'
    $deactivateRetry = Invoke-McpAction -Action 'Desactivar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $deactivateRetry 0 'recover interrupted fail-closed deactivation'
    $stateAfterDeactivation = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($stateAfterDeactivation.pendingOverlay -or $stateAfterDeactivation.servers['kgh-microsoft-learn'].active -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: interrupted deactivation restored the prior active overlay'
    }

    $reverifiedLearn = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $reverifiedLearn 0 'reverify remote state before uninstall'
    $reenabledLearn = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $reenabledLearn 0 'reactivate remote server before uninstall'
    $interruptedRemoteUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy -FailurePoint 'AfterOverlayJournal' -Confirm
    Assert-Result $interruptedRemoteUninstall 5 'fail-closed remote uninstall interrupted after journal'
    $stateBeforeRemoteUninstallRetry = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (-not $stateBeforeRemoteUninstallRetry.pendingOverlay.failClosed -or
        $stateBeforeRemoteUninstallRetry.servers['kgh-microsoft-learn'].active) {
        throw 'FAIL: remote uninstall intent was not persisted as inactive before overlay mutation'
    }
    $remoteUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $remoteUninstall 0 'uninstall active remote MCP'
    $remoteStateAfterUninstall = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($remoteUninstall.Output -join '') -notmatch 'UNINSTALLED' -or
        $remoteStateAfterUninstall.servers.ContainsKey('kgh-microsoft-learn') -or
        (Test-Path -LiteralPath (Join-Path $configRoot 'kilo.json'))) {
        throw 'FAIL: active remote service uninstall left state or overlay behind'
    }
    Write-Output 'PASS: active remote service uninstalled without local package path'

    $reverifiedLearn = Invoke-McpAction -Action 'Verificar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Evidence $evidencePath
    Assert-Result $reverifiedLearn 0 'reinstall remote state for deactivation check'
    $reenabledLearn = Invoke-McpAction -Action 'Activar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $reenabledLearn 0 'reactivate remote service for deactivation check'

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
    $inactiveRemoteUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Confirm
    Assert-Result $inactiveRemoteUninstall 0 'uninstall inactive remote service while preserving foreign config'
    $stateAfterInactiveRemoteUninstall = Get-Content -LiteralPath $statePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($inactiveRemoteUninstall.Output -join '') -notmatch 'UNINSTALLED' -or
        $stateAfterInactiveRemoteUninstall.servers.ContainsKey('kgh-microsoft-learn') -or
        (Get-Content -LiteralPath $userConfig -Raw -Encoding UTF8) -notmatch 'operator-owned') {
        throw 'FAIL: inactive remote uninstall did not preserve foreign config and clear only its state'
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
    if (($driftResult.Output -join ' ') -notmatch 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT' -or
        (Get-Content -LiteralPath $driftOverlayPath -Raw -Encoding UTF8) -notmatch 'operatorEdit') {
        throw 'FAIL: active revocation under overlay drift was not explicitly blocked and preserved'
    }
    $driftStateAfterDeactivation = Get-Content -LiteralPath (Join-Path $driftState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (-not $driftStateAfterDeactivation.servers['kgh-microsoft-learn'].active -or
        $driftStateAfterDeactivation.servers['kgh-microsoft-learn'].revocationStatus -ne 'BLOCKED_CONFIG_DRIFT') {
        throw 'FAIL: blocked deactivation did not retain an honest active/blocked state'
    }
    $driftUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Install $driftInstall -State $driftState -Config $driftConfig -Confirm
    Assert-Result $driftUninstall 5 'reject uninstall after external configuration drift'
    $driftStateAfterUninstall = Get-Content -LiteralPath (Join-Path $driftState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($driftUninstall.Output -join ' ') -notmatch 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT' -or
        (Get-Content -LiteralPath $driftOverlayPath -Raw -Encoding UTF8) -notmatch 'operatorEdit' -or
        -not $driftStateAfterUninstall.servers.ContainsKey('kgh-microsoft-learn') -or
        -not $driftStateAfterUninstall.servers['kgh-microsoft-learn'].active) {
        throw 'FAIL: uninstall after external configuration drift did not preserve user configuration and state'
    }
    $driftStateAfterUninstall.servers['kgh-microsoft-learn'].active = $false
    $driftStateAfterUninstall.servers['kgh-microsoft-learn'].activeVersion = $null
    [IO.File]::WriteAllText((Join-Path $driftState 'mcp-tools.json'), (ConvertTo-Json -InputObject $driftStateAfterUninstall -Depth 30), [Text.UTF8Encoding]::new($false))
    $inactiveDriftUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-microsoft-learn' -Template $templateCopy -Install $driftInstall -State $driftState -Config $driftConfig -Confirm
    Assert-Result $inactiveDriftUninstall 5 'reject inactive uninstall after external overlay drift'
    $driftStateAfterInactiveUninstall = Get-Content -LiteralPath (Join-Path $driftState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($inactiveDriftUninstall.Output -join ' ') -notmatch 'KGH_MCP_NATIVE_CONFIG_DRIFT' -or
        (Get-Content -LiteralPath $driftOverlayPath -Raw -Encoding UTF8) -notmatch 'operatorEdit' -or
        -not $driftStateAfterInactiveUninstall.servers.ContainsKey('kgh-microsoft-learn') -or
        $driftStateAfterInactiveUninstall.servers['kgh-microsoft-learn'].active) {
        throw 'FAIL: inactive uninstall after overlay drift removed or overwrote externally managed state'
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
    $portableConfigData.toolManagement['kgh-codebase-memory'].runtimeReady = $true
    [IO.File]::WriteAllText($portableTemplate, (ConvertTo-Json -InputObject $portableConfigData -Depth 30), [Text.UTF8Encoding]::new($false))
    $portableAcquire = Invoke-McpAction -Action 'Adquirir' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableAcquire 0 'synthetic portable acquisition'
    $installInterrupted = Invoke-McpAction -Action 'Instalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -FailurePoint 'AfterInstallPromotion' -Confirm
    Assert-Result $installInterrupted 5 'recoverable state-save interruption after package promotion'
    if (($installInterrupted.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_INSTALL_PROMOTION' -or
        (Test-Path -LiteralPath (Join-Path $portableState 'mcp-tools.json'))) {
        throw 'FAIL: package promotion failure did not leave a recoverable unregistered artifact'
    }
    $portableInstallResult = Invoke-McpAction -Action 'Instalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableInstallResult 0 'synthetic portable promotion recovery'
    if (($portableInstallResult.Output -join '') -notmatch 'INSTALL_RECOVERED') { throw 'FAIL: promoted artifact was not reconciled' }
    $portableEvidencePath = Join-Path $portableState 'codebase-tools.json'
    $portableEvidence = @{
        schemaVersion = 1
        source = 'kilo-native-tools-list'
        permissionStatus = 'OBSERVED_EFFECTIVE'
        serverId = 'kgh-codebase-memory'
        capturedAt = [DateTimeOffset]::UtcNow.ToString('o')
        toolNames = @('kgh-codebase-memory_search_graph', 'kgh-codebase-memory_trace_path')
        rolePermissions = @{
            'team-architect' = @('kgh-codebase-memory_search_graph', 'kgh-codebase-memory_trace_path')
        }
    }
    [IO.File]::WriteAllText($portableEvidencePath, (ConvertTo-Json -InputObject $portableEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $portableVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Evidence $portableEvidencePath
    Assert-Result $portableVerify 0 'synthetic portable integrity verification'
    if (($portableVerify.Output -join '') -notmatch 'CATALOG_OBSERVED') { throw 'FAIL: portable native catalog was not recorded' }
    $portableActivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableActivation 0 'portable runtime activation'
    $portableOverlay = Get-Content -LiteralPath (Join-Path $portableConfig 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $portableCommand = @($portableOverlay.mcp.'kgh-codebase-memory'.command)
    $expectedLauncher = Join-Path $portableInstall 'runtime\scripts\Start-GlobalMcp.ps1'
    if ([IO.Path]::GetFullPath($portableCommand[5]) -ine [IO.Path]::GetFullPath($expectedLauncher) -or -not (Test-Path -LiteralPath $portableCommand[5] -PathType Leaf) -or
        $portableOverlay.agent.'team-architect'.permission['kgh-codebase-memory_search_graph'] -ne 'allow' -or
        $portableOverlay.agent.'team-research'.permission['kgh-codebase-memory_search_graph'] -ne 'deny') {
        throw 'FAIL: local MCP activation path or per-role ACL was incorrect'
    }
    $installedPortable = @(Get-ChildItem -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory') -Filter 'CodebaseMemory.exe' -File -Recurse)
    if ($installedPortable.Count -ne 1 -or (Get-FileHash -LiteralPath $installedPortable[0].FullName -Algorithm SHA256).Hash.ToLowerInvariant() -ne $artifactHash) {
        throw 'FAIL: portable artifact content changed during acquisition and promotion'
    }
    $upToDate = Invoke-McpAction -Action 'Actualizar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $upToDate 0 'idempotent update on unchanged lock'
    if (($upToDate.Output -join '') -notmatch 'UP_TO_DATE_VERIFIED') { throw 'FAIL: unchanged tool lock was reacquired or skipped verification' }
    $artifactDescriptor.version = '0.12.2'
    $artifactDescriptor.sourceUrl = 'https://github.com/DeusData/codebase-memory-mcp/releases/download/v0.12.2/CodebaseMemory.exe'
    [IO.File]::WriteAllText((Join-Path $portableLock 'artifact.json'), (ConvertTo-Json -InputObject $artifactDescriptor -Depth 5), [Text.UTF8Encoding]::new($false))
    $portableConfigData.toolManagement['kgh-codebase-memory'].version = '0.12.2'
    [IO.File]::WriteAllText($portableTemplate, (ConvertTo-Json -InputObject $portableConfigData -Depth 30), [Text.UTF8Encoding]::new($false))
    $portableUpdate = Invoke-McpAction -Action 'Actualizar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableUpdate 0 'synthetic selective update'
    $portableEvidence.capturedAt = [DateTimeOffset]::UtcNow.ToString('o')
    [IO.File]::WriteAllText($portableEvidencePath, (ConvertTo-Json -InputObject $portableEvidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $portableUpdatedVerify = Invoke-McpAction -Action 'Verificar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Evidence $portableEvidencePath
    Assert-Result $portableUpdatedVerify 0 'synthetic updated package verification'
    $portableReactivation = Invoke-McpAction -Action 'Activar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableReactivation 0 'new package activation after verification'
    $updatedOverlay = Get-Content -LiteralPath (Join-Path $portableConfig 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $updatedExecutable = $updatedOverlay.mcp.'kgh-codebase-memory'.environment.KGH_CODEBASE_MEMORY_EXECUTABLE
    if ($updatedExecutable -notmatch '0\.12\.2-' -or -not (Test-Path -LiteralPath $updatedExecutable -PathType Leaf)) {
        throw 'FAIL: updated MCP command did not resolve to the promoted portable version'
    }
    [IO.File]::WriteAllText($installedPortable[0].FullName, 'tampered restore target', [Text.UTF8Encoding]::new($false))
    $invalidRestore = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $invalidRestore 5 'reject corrupted previous version'
    if (($invalidRestore.Output -join ' ') -notmatch 'KGH_MCP_RESTORE_TARGET_INVALID') { throw 'FAIL: corrupted previous version was not rejected' }
    $stateAfterRejectedRestore = Get-Content -LiteralPath (Join-Path $portableState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($stateAfterRejectedRestore.servers['kgh-codebase-memory'].version -ne '0.12.2' -or -not $stateAfterRejectedRestore.servers['kgh-codebase-memory'].active) {
        throw 'FAIL: rejected restore mutated current version state'
    }
    [IO.File]::WriteAllText($installedPortable[0].FullName, 'synthetic, never executed', [Text.UTF8Encoding]::new($false))
    $portableRestore = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableRestore 0 'synthetic previous-version restore'
    $portableStateData = Get-Content -LiteralPath (Join-Path $portableState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($portableStateData.servers['kgh-codebase-memory'].version -ne '0.12.1' -or
        $portableStateData.servers['kgh-codebase-memory'].activeVersion -ne '0.12.1') { throw 'FAIL: portable restore did not select the previous installed version' }
    $restoredOverlay = Get-Content -LiteralPath (Join-Path $portableConfig 'kilo.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $restoredExecutable = $restoredOverlay.mcp.'kgh-codebase-memory'.environment.KGH_CODEBASE_MEMORY_EXECUTABLE
    if ($restoredExecutable -notmatch '0\.12\.1-' -or -not (Test-Path -LiteralPath $restoredExecutable -PathType Leaf)) {
        throw 'FAIL: restore did not reinstate the previous MCP executable path'
    }
    if (-not $restoredOverlay.mcp.'kgh-codebase-memory'.enabled -or
        $restoredOverlay.agent.'team-architect'.permission['kgh-codebase-memory_search_graph'] -ne 'allow' -or
        $restoredOverlay.agent.'team-architect'.permission['kgh-codebase-memory_trace_path'] -ne 'allow') {
        throw 'FAIL: restore did not reinstate the previous effective overlay permissions'
    }
    $portableStatePath = Join-Path $portableState 'mcp-tools.json'
    $portableOverlayPath = Join-Path $portableConfig 'kilo.json'
    $portableStateBeforeDrift = Get-Content -LiteralPath $portableStatePath -Raw -Encoding UTF8
    $portableOverlayBeforeDrift = Get-Content -LiteralPath $portableOverlayPath -Raw -Encoding UTF8
    try {
        $driftedPortableOverlay = $portableOverlayBeforeDrift | ConvertFrom-Json -AsHashtable
        $driftedPortableOverlay.operatorEdit = 'preserve'
        [IO.File]::WriteAllText($portableOverlayPath, (ConvertTo-Json -InputObject $driftedPortableOverlay -Depth 30), [Text.UTF8Encoding]::new($false))
        $inactivePortableState = $portableStateBeforeDrift | ConvertFrom-Json -AsHashtable
        $inactivePortableState.servers['kgh-codebase-memory'].active = $false
        $inactivePortableState.servers['kgh-codebase-memory'].activeVersion = $null
        [IO.File]::WriteAllText($portableStatePath, (ConvertTo-Json -InputObject $inactivePortableState -Depth 30), [Text.UTF8Encoding]::new($false))
        $inactivePortableDriftUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
        Assert-Result $inactivePortableDriftUninstall 5 'preserve local package on inactive overlay drift'
        $stateAfterPortableDrift = Get-Content -LiteralPath $portableStatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        if (($inactivePortableDriftUninstall.Output -join ' ') -notmatch 'KGH_MCP_NATIVE_CONFIG_DRIFT' -or
            -not (Test-Path -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory') -PathType Container) -or
            -not $stateAfterPortableDrift.servers.ContainsKey('kgh-codebase-memory') -or
            (Get-Content -LiteralPath $portableOverlayPath -Raw -Encoding UTF8) -notmatch 'operatorEdit') {
            throw 'FAIL: inactive drifted uninstall removed the local package/state or overwrote configuration'
        }
    } finally {
        [IO.File]::WriteAllText($portableStatePath, $portableStateBeforeDrift, [Text.UTF8Encoding]::new($false))
        [IO.File]::WriteAllText($portableOverlayPath, $portableOverlayBeforeDrift, [Text.UTF8Encoding]::new($false))
    }
    $repeatRestore = Invoke-McpAction -Action 'Restaurar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $repeatRestore 0 'idempotent repeat restoration'
    if (($repeatRestore.Output -join '') -notmatch 'ALREADY_RESTORED') { throw 'FAIL: repeat restore was not idempotent' }
    $interruptedUninstallJournal = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -FailurePoint 'AfterOverlayJournal' -Confirm
    Assert-Result $interruptedUninstallJournal 5 'persist fail-closed uninstall intent before staging overlay'
    $stateAfterUninstallJournal = Get-Content -LiteralPath $portableStatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($interruptedUninstallJournal.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_OVERLAY_JOURNAL' -or
        -not $stateAfterUninstallJournal.pendingOverlay.failClosed -or
        -not (Test-Path -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory') -PathType Container) -or
        -not (Test-Path -LiteralPath $portableOverlayPath)) {
        throw 'FAIL: interrupted uninstall did not persist revocation intent before overlay staging'
    }
    $interruptedUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -FailurePoint 'AfterUninstallRemoval' -Confirm
    Assert-Result $interruptedUninstall 5 'recoverable interruption after package removal'
    $stateAfterInterruptedUninstall = Get-Content -LiteralPath (Join-Path $portableState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if (($interruptedUninstall.Output -join ' ') -notmatch 'KGH_TEST_FAIL_AFTER_UNINSTALL_REMOVAL' -or
        -not $stateAfterInterruptedUninstall.servers.ContainsKey('kgh-codebase-memory') -or
        (Test-Path -LiteralPath (Join-Path $portableConfig 'kilo.json')) -or
        (Test-Path -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory'))) {
        throw 'FAIL: interrupted uninstall did not leave a safe, retryable state'
    }
    $portableUninstall = Invoke-McpAction -Action 'Desinstalar' -Server 'kgh-codebase-memory' -Template $portableTemplate -Install $portableInstall -State $portableState -Config $portableConfig -Locks $portableLocks -Confirm
    Assert-Result $portableUninstall 0 'uninstall portable server'
    $uninstallResult = $portableUninstall.Output -join '' | ConvertFrom-Json
    if ($uninstallResult.status -ne 'UNINSTALLED' -or -not $uninstallResult.removedPath) { throw 'FAIL: uninstall did not return correct status' }
    $stateAfterUninstall = Get-Content -LiteralPath (Join-Path $portableState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($stateAfterUninstall.servers.ContainsKey('kgh-codebase-memory')) { throw 'FAIL: server still present in state after uninstall' }
    if (Test-Path -LiteralPath (Join-Path $portableInstall 'packages\kgh-codebase-memory')) { throw 'FAIL: installed package directory not removed' }
    if (Test-Path -LiteralPath (Join-Path $portableConfig 'kilo.json')) { throw 'FAIL: uninstall left its now-empty owned overlay' }
    Write-Output 'PASS: portable acquisition, runtime launcher, scoped permissions, update, integrity-checked restore, idempotence, and uninstall'

    # Concurrency test: two admin processes operating on the same server (verify lock serialization)
    $concurrentRoot = Join-Path $testRoot 'concurrent'
    $concurrentInstall = Join-Path $concurrentRoot 'install'
    $concurrentState = Join-Path $concurrentRoot 'state'
    $concurrentConfig = Join-Path $concurrentRoot 'config'
    $concurrentLocks = Join-Path $concurrentRoot 'locks'
    $concurrentLock = Join-Path $concurrentLocks 'codebase-memory'
    $concurrentTemplate = Join-Path $concurrentRoot 'template.json'
    [IO.Directory]::CreateDirectory($concurrentLock) | Out-Null
    [IO.Directory]::CreateDirectory($concurrentConfig) | Out-Null
    $concurrentArtifact = Join-Path $concurrentLock 'CodebaseMemory.exe'
    [IO.File]::WriteAllText($concurrentArtifact, 'synthetic, never executed', [Text.UTF8Encoding]::new($false))
    [IO.File]::WriteAllText((Join-Path $concurrentLock 'LICENSE'), 'synthetic license fixture', [Text.UTF8Encoding]::new($false))
    $concurrentArtifactHash = (Get-FileHash -LiteralPath $concurrentArtifact -Algorithm SHA256).Hash.ToLowerInvariant()
    $concurrentArtifactDescriptor = @{
        schemaVersion = 1
        serverId = 'kgh-codebase-memory'
        package = 'Codebase Memory'
        version = '0.12.1'
        artifactFile = 'CodebaseMemory.exe'
        sha256 = $concurrentArtifactHash
        sourceUrl = 'https://github.com/DeusData/codebase-memory-mcp/releases/download/v0.12.1/CodebaseMemory.exe'
        licenseFiles = @('LICENSE')
    }
    [IO.File]::WriteAllText((Join-Path $concurrentLock 'artifact.json'), (ConvertTo-Json -InputObject $concurrentArtifactDescriptor -Depth 5), [Text.UTF8Encoding]::new($false))
    $concurrentConfigData = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $concurrentConfigData.toolManagement['kgh-codebase-memory'].artifactSha256 = $concurrentArtifactHash
    $concurrentConfigData.toolManagement['kgh-codebase-memory'].supplyChainStatus = 'PASS'
    $concurrentConfigData.toolManagement['kgh-codebase-memory'].installScriptsReviewed = $true
    $concurrentConfigData.toolManagement['kgh-codebase-memory'].runtimeReady = $true
    [IO.File]::WriteAllText($concurrentTemplate, (ConvertTo-Json -InputObject $concurrentConfigData -Depth 30), [Text.UTF8Encoding]::new($false))

    Set-PrivateTestAcl -Path $concurrentState
    [IO.Directory]::CreateDirectory($concurrentConfig) | Out-Null

    # First acquire and install
    $acquire1 = Invoke-McpAction -Action 'Adquirir' -Server 'kgh-codebase-memory' -Template $concurrentTemplate -Install $concurrentInstall -State $concurrentState -Config $concurrentConfig -Locks $concurrentLocks -Confirm
    Assert-Result $acquire1 0 'concurrent setup acquire'
    $install1 = Invoke-McpAction -Action 'Instalar' -Server 'kgh-codebase-memory' -Template $concurrentTemplate -Install $concurrentInstall -State $concurrentState -Config $concurrentConfig -Locks $concurrentLocks -Confirm
    Assert-Result $install1 0 'concurrent setup install'
    $evidencePath = Join-Path $concurrentState 'codebase-tools.json'
    $evidence = @{
        schemaVersion = 1
        source = 'kilo-native-tools-list'
        permissionStatus = 'OBSERVED_EFFECTIVE'
        serverId = 'kgh-codebase-memory'
        capturedAt = [DateTimeOffset]::UtcNow.ToString('o')
        toolNames = @('kgh-codebase-memory_search_graph', 'kgh-codebase-memory_trace_path')
        rolePermissions = @{
            'team-architect' = @('kgh-codebase-memory_search_graph', 'kgh-codebase-memory_trace_path')
        }
    }
    [IO.File]::WriteAllText($evidencePath, (ConvertTo-Json -InputObject $evidence -Depth 10), [Text.UTF8Encoding]::new($false))
    $verify1 = Invoke-McpAction -Action 'Verificar' -Server 'kgh-codebase-memory' -Template $concurrentTemplate -Install $concurrentInstall -State $concurrentState -Config $concurrentConfig -Locks $concurrentLocks -Evidence $evidencePath
    Assert-Result $verify1 0 'concurrent setup verify'
    $activate1 = Invoke-McpAction -Action 'Activar' -Server 'kgh-codebase-memory' -Template $concurrentTemplate -Install $concurrentInstall -State $concurrentState -Config $concurrentConfig -Locks $concurrentLocks -Confirm
    Assert-Result $activate1 0 'concurrent setup activate'

    # Hold the manager lock while both child processes start; they must remain blocked until release.
    $externalLock = [IO.File]::Open((Join-Path $concurrentState 'manager.lock'), [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
    $ready1 = Join-Path $concurrentRoot 'job1.ready'
    $ready2 = Join-Path $concurrentRoot 'job2.ready'
    $job1 = $null
    $job2 = $null
    try {
        $job1 = Start-Job -ScriptBlock {
            param($mgr, $template, $locks, $install, $state, $config, $server, $evidence, $ready)
            [IO.File]::WriteAllText($ready, 'ready')
            $pwsh = (Get-Command pwsh -ErrorAction Stop).Source
            $args = @('-NoLogo', '-NoProfile', '-File', $mgr, '-Dominio', 'Mcp', '-Accion', 'Verificar',
                '-TestOnly', '-McpInstallRoot', $install, '-McpStateRoot', $state, '-NativeConfigRoot', $config,
                '-McpTemplatePath', $template, '-McpLockRoot', $locks, '-Servidor', $server, '-CatalogEvidencePath', $evidence)
            & $pwsh @args
            if ($LASTEXITCODE -ne 0) { throw "Concurrent verification process failed with exit code $LASTEXITCODE" }
        } -ArgumentList $manager, $concurrentTemplate, $concurrentLocks, $concurrentInstall, $concurrentState, $concurrentConfig, 'kgh-codebase-memory', $evidencePath, $ready1

        $job2 = Start-Job -ScriptBlock {
            param($mgr, $template, $locks, $install, $state, $config, $server, $evidence, $ready)
            [IO.File]::WriteAllText($ready, 'ready')
            $pwsh = (Get-Command pwsh -ErrorAction Stop).Source
            $args = @('-NoLogo', '-NoProfile', '-File', $mgr, '-Dominio', 'Mcp', '-Accion', 'Verificar',
                '-TestOnly', '-McpInstallRoot', $install, '-McpStateRoot', $state, '-NativeConfigRoot', $config,
                '-McpTemplatePath', $template, '-McpLockRoot', $locks, '-Servidor', $server, '-CatalogEvidencePath', $evidence)
            & $pwsh @args
            if ($LASTEXITCODE -ne 0) { throw "Concurrent verification process failed with exit code $LASTEXITCODE" }
        } -ArgumentList $manager, $concurrentTemplate, $concurrentLocks, $concurrentInstall, $concurrentState, $concurrentConfig, 'kgh-codebase-memory', $evidencePath, $ready2

        $readyDeadline = [DateTimeOffset]::UtcNow.AddSeconds(10)
        while (-not ((Test-Path -LiteralPath $ready1) -and (Test-Path -LiteralPath $ready2))) {
            if ([DateTimeOffset]::UtcNow -ge $readyDeadline) { throw 'FAIL: concurrent verification workers did not reach the start barrier' }
            Start-Sleep -Milliseconds 50
        }
        $null = Wait-Job -Job @($job1, $job2) -Timeout 2
        if ($job1.State -ne 'Running' -or $job2.State -ne 'Running') {
            throw "FAIL: verification completed or failed while manager.lock was exclusively held: job1=$($job1.State) job2=$($job2.State)"
        }

        $externalLock.Dispose()
        $externalLock = $null
        $null = Wait-Job -Job @($job1, $job2) -Timeout 60
        $result1 = $job1 | Receive-Job
        $result2 = $job2 | Receive-Job
        if ($job1.State -ne 'Completed' -or $job2.State -ne 'Completed') {
            throw "FAIL: concurrent verification failed after lock release: job1=$($job1.State) job2=$($job2.State) out1=$($result1 -join ' ') out2=$($result2 -join ' ')"
        }
        $concurrentStateAfter = Get-Content -LiteralPath (Join-Path $concurrentState 'mcp-tools.json') -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        if (-not $concurrentStateAfter.servers['kgh-codebase-memory'] -or
            $concurrentStateAfter.servers['kgh-codebase-memory'].active -or
            (Test-Path -LiteralPath (Join-Path $concurrentConfig 'kilo.json'))) {
            throw 'FAIL: concurrent verification left inconsistent server state or active overlay'
        }
        Write-Output 'PASS: both concurrent verifications waited for manager.lock and committed consistent state'
    } finally {
        if ($externalLock) { $externalLock.Dispose() }
        foreach ($job in @($job1, $job2)) {
            if ($job -and $job.State -in @('Running', 'NotStarted')) { Stop-Job -Job $job }
            if ($job) { Remove-Job -Job $job -Force -ErrorAction SilentlyContinue }
        }
    }

    Write-Output 'PASS: all GlobalMcpAdmin synthetic cases'

} finally {
    if (Test-Path -LiteralPath $testRoot) { Remove-Item -LiteralPath $testRoot -Recurse -Force }
}
