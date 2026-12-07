# Version: 0.2.1 | Fecha: 2026-12-07
# Prueba el administrador solo en arboles temporales y aislados.
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 7) { throw 'PowerShell 7 is required.' }

$manager = Join-Path $PSScriptRoot 'Administrar-KiloTeam-Piloto.ps1'
$pwsh = (Get-Command pwsh -ErrorAction Stop).Source
$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('kgh-pilot-manager-' + [Guid]::NewGuid().ToString('N'))
$globalRoot = Join-Path $testRoot 'global'
$stateRoot = Join-Path $testRoot 'state'
$conflictRoot = Join-Path $testRoot 'conflict-global'
$conflictState = Join-Path $testRoot 'conflict-state'
$sourceRoot = Join-Path $testRoot 'source'

function Invoke-PilotAction {
    param([string]$Action, [string]$Global, [string]$State, [string]$Source, [int]$FailAfter = 0, [switch]$Confirm)

    $arguments = @('-NoProfile', '-File', $manager, '-Accion', $Action, '-TestOnly', '-GlobalRoot', $Global, '-StateRoot', $State)
    if ($Source) { $arguments += @('-SourceRoot', $Source) }
    if ($FailAfter -gt 0) { $arguments += @('-TestFailAfter', $FailAfter) }
    if ($Confirm) { $arguments += '-Confirmar' }
    $output = @(& $pwsh @arguments 2>&1)
    return [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
}

function Assert-ExitCode {
    param($Result, [int]$Expected, [string]$Name)
    if ($Result.ExitCode -ne $Expected) {
        $Result.Output | ForEach-Object { Write-Error $_ }
        throw "FAIL: $Name expected exit $Expected, received $($Result.ExitCode)"
    }
}

try {
    $simulated = Invoke-PilotAction -Action 'Simular' -Global $globalRoot -State $stateRoot
    Assert-ExitCode $simulated 0 'dry-run'
    if (Test-Path -LiteralPath $testRoot) { throw 'FAIL: dry-run created files' }

    $installed = Invoke-PilotAction -Action 'Instalar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $installed 0 'install into synthetic global root'
    $managedFiles = @(Get-ChildItem -LiteralPath $globalRoot -File -Recurse)
    if ($managedFiles.Count -ne 79) { throw "FAIL: expected 79 managed sources, got $($managedFiles.Count)" }
    $repo = Split-Path -Path $PSScriptRoot -Parent
    $registry = Get-Content -LiteralPath (Join-Path $repo 'registry/global-pilot.json') -Raw | ConvertFrom-Json
    if (@($registry.scope.skillReferencePaths).Count -ne 24) { throw 'FAIL: expected 24 reference paths' }
    foreach ($relative in $registry.scope.skillReferencePaths) {
        $src = Join-Path (Join-Path $repo 'team') $relative
        $dst = Join-Path $globalRoot $relative
        if (-not (Test-Path -LiteralPath $dst -PathType Leaf)) { throw 'FAIL: missing installed reference' }
        if ((Get-FileHash -LiteralPath $src).Hash -ne (Get-FileHash -LiteralPath $dst).Hash) {
            throw 'FAIL: reference hash mismatch'
        }
    }

    $verified = Invoke-PilotAction -Action 'Verificar' -Global $globalRoot -State $stateRoot
    Assert-ExitCode $verified 0 'verify installed manifest'

    $idempotent = Invoke-PilotAction -Action 'Actualizar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $idempotent 0 'idempotent update'

    $owned = Join-Path $globalRoot 'agents/team-architect.md'
    $original = [IO.File]::ReadAllBytes($owned)
    [IO.File]::WriteAllText($owned, 'synthetic user drift')
    $driftVerify = Invoke-PilotAction -Action 'Verificar' -Global $globalRoot -State $stateRoot
    Assert-ExitCode $driftVerify 4 'detect drift'
    $driftUninstall = Invoke-PilotAction -Action 'Desinstalar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $driftUninstall 5 'preserve drift during uninstall'
    if ([IO.File]::ReadAllText($owned) -ne 'synthetic user drift') { throw 'FAIL: drifted file was modified' }
    [IO.File]::WriteAllBytes($owned, $original)

    $repoRoot = Split-Path -Path $PSScriptRoot -Parent
    New-Item -ItemType Directory -Path $sourceRoot -ErrorAction Stop | Out-Null
    Copy-Item -LiteralPath (Join-Path $repoRoot 'team') -Destination $sourceRoot -Recurse -ErrorAction Stop
    $reference = Join-Path (Join-Path $sourceRoot 'team') $registry.scope.skillReferencePaths[0]
    $referenceBytes = [IO.File]::ReadAllBytes($reference)
    Remove-Item -LiteralPath $reference -Force
    try {
        $missingReference = Invoke-PilotAction -Action 'Simular' -Global $globalRoot -State $stateRoot -Source $sourceRoot
        Assert-ExitCode $missingReference 5 'reject missing canonical reference'
    } finally { [IO.File]::WriteAllBytes($reference, $referenceBytes) }
    $syntheticSource = Join-Path $sourceRoot 'team\agents\team-architect.md'
    [IO.File]::AppendAllText($syntheticSource, "`n<!-- synthetic manager update -->`n")
    $updated = Invoke-PilotAction -Action 'Actualizar' -Global $globalRoot -State $stateRoot -Source $sourceRoot -Confirm
    Assert-ExitCode $updated 0 'update and private backup'
    $updatedVerify = Invoke-PilotAction -Action 'Verificar' -Global $globalRoot -State $stateRoot -Source $sourceRoot
    Assert-ExitCode $updatedVerify 0 'verify updated source hash'
    $updateRollback = Invoke-PilotAction -Action 'Restaurar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $updateRollback 0 'restore previous managed version'
    $restoredHash = (Get-FileHash -LiteralPath $owned -Algorithm SHA256).Hash
    $baselineHash = (Get-FileHash -LiteralPath (Join-Path $repoRoot 'team\agents\team-architect.md') -Algorithm SHA256).Hash
    if ($restoredHash -ne $baselineHash) {
        throw 'FAIL: restore did not recover the prior managed version'
    }
    $restoredVerify = Invoke-PilotAction -Action 'Verificar' -Global $globalRoot -State $stateRoot -Source $sourceRoot
    Assert-ExitCode $restoredVerify 4 'report source version pending after rollback'
    $interruptedUpdate = Invoke-PilotAction -Action 'Actualizar' -Global $globalRoot -State $stateRoot -Source $sourceRoot -FailAfter 1 -Confirm
    Assert-ExitCode $interruptedUpdate 5 'injected partial update'
    $recoverUpdate = Invoke-PilotAction -Action 'Restaurar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $recoverUpdate 0 'recover interrupted update from backup'
    if ((Get-FileHash -LiteralPath $owned -Algorithm SHA256).Hash -ne $baselineHash) {
        throw 'FAIL: interrupted update was not rolled back to its prior bytes'
    }

    $externalFile = Join-Path $globalRoot 'operator-file.txt'
    [IO.File]::WriteAllText($externalFile, 'not owned by KGH')
    $uninstalled = Invoke-PilotAction -Action 'Desinstalar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $uninstalled 0 'selective uninstall'
    if (-not (Test-Path -LiteralPath $externalFile) -or [IO.File]::ReadAllText($externalFile) -ne 'not owned by KGH') {
        throw 'FAIL: unrelated global file was not preserved'
    }
    if (@(Get-ChildItem -LiteralPath $globalRoot -File -Recurse).Count -ne 1) { throw 'FAIL: owned files remain after uninstall' }

    $reinstalled = Invoke-PilotAction -Action 'Instalar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $reinstalled 0 'reinstall after uninstall'
    $restored = Invoke-PilotAction -Action 'Restaurar' -Global $globalRoot -State $stateRoot -Confirm
    Assert-ExitCode $restored 0 'restore initial install'
    if (@(Get-ChildItem -LiteralPath $globalRoot -File -Recurse).Count -ne 1) { throw 'FAIL: restore removed or retained an unexpected file' }

    $conflictFile = Join-Path $conflictRoot 'agents/team-architect.md'
    New-Item -ItemType Directory -Path (Split-Path $conflictFile -Parent) -Force | Out-Null
    [IO.File]::WriteAllText($conflictFile, 'operator-owned conflict')
    $simConflict = Invoke-PilotAction -Action 'Simular' -Global $conflictRoot -State $conflictState
    Assert-ExitCode $simConflict 3 'identify external conflict in simulation'
    $installConflict = Invoke-PilotAction -Action 'Instalar' -Global $conflictRoot -State $conflictState -Confirm
    Assert-ExitCode $installConflict 5 'refuse external conflict'
    if ([IO.File]::ReadAllText($conflictFile) -ne 'operator-owned conflict' -or (Test-Path -LiteralPath $conflictState)) {
        throw 'FAIL: conflict was overwritten or private state was created before preflight'
    }

    $crashRoot = Join-Path $testRoot 'interrupted-global'
    $crashState = Join-Path $testRoot 'interrupted-state'
    $interrupted = Invoke-PilotAction -Action 'Instalar' -Global $crashRoot -State $crashState -FailAfter 1 -Confirm
    Assert-ExitCode $interrupted 5 'injected partial install'
    $pending = Invoke-PilotAction -Action 'Diagnostico' -Global $crashRoot -State $crashState
    Assert-ExitCode $pending 4 'report pending transaction'
    $recovered = Invoke-PilotAction -Action 'Restaurar' -Global $crashRoot -State $crashState -Confirm
    Assert-ExitCode $recovered 0 'recover interrupted install'
    if (Test-Path -LiteralPath $crashRoot) { throw 'FAIL: pending install left owned global folders after restore' }

    Write-Output 'PASS: dry-run, 79-file install including 24 references, verify, idempotency, drift refusal, update backup/restore, selective uninstall, conflict, interrupted transaction recovery'
} finally {
    if (Test-Path -LiteralPath $testRoot) { Remove-Item -LiteralPath $testRoot -Recurse -Force }
}
