# Version: 0.1.2 | Fecha: 2026-12-07
# Pruebas unitarias de resolucion de raiz sin iniciar MCP ni instalar paquetes.
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'GlobalMcpContext.psm1') -Force

# Exercise private helpers without changing host ACLs.
& (Get-Module GlobalMcpContext) {
    $read = [System.Security.AccessControl.FileSystemRights]::ReadAndExecute -bor
        [System.Security.AccessControl.FileSystemRights]::Synchronize
    if (Test-KghMutationRights -Rights $read) {
        throw 'FAIL: read/synchronize incorrectly classified as mutation'
    }
    if (Test-KghFullControlRights -Rights $read) {
        throw 'FAIL: partial permission incorrectly classified as FullControl'
    }
    if (-not (Test-KghFullControlRights -Rights ([System.Security.AccessControl.FileSystemRights]::FullControl))) {
        throw 'FAIL: FullControl not recognized'
    }
    foreach ($right in @('DeleteSubdirectoriesAndFiles', 'Delete', 'ChangePermissions', 'TakeOwnership')) {
        $rights = [Enum]::Parse([System.Security.AccessControl.FileSystemRights], $right)
        if (-not (Test-KghMutationRights -Rights $rights)) {
            throw ('FAIL: mutation right not recognized: ' + $right)
        }
    }
    foreach ($right in @('WriteData', 'AppendData', 'WriteExtendedAttributes', 'WriteAttributes')) {
        $rights = [Enum]::Parse([System.Security.AccessControl.FileSystemRights], $right)
        if (Test-KghMutationRights -Rights $rights) {
            throw ('FAIL: non-replacement ancestor right incorrectly blocks child: ' + $right)
        }
    }
    if (Test-KghRuleAppliesHere -PropagationFlags ([System.Security.AccessControl.PropagationFlags]::InheritOnly)) {
        throw 'FAIL: inherit-only rule treated as applicable to ancestor'
    }
    if (-not (Test-KghRuleAppliesHere -PropagationFlags ([System.Security.AccessControl.PropagationFlags]::None))) {
        throw 'FAIL: directly applicable rule not recognized'
    }
}

$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('kgh-root-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $testRoot -ErrorAction Stop | Out-Null
try {
    $resolved = Resolve-KghActiveProjectRoot -WorkingDirectory $testRoot
    if ($resolved -ine [IO.Path]::GetFullPath($testRoot)) {
        throw 'FAIL: active workspace was not canonicalized'
    }

    $keyFirst = Get-KghProjectKey -ProjectRoot $resolved
    $keySecond = Get-KghProjectKey -ProjectRoot $resolved
    $keyCaseVariant = Get-KghProjectKey -ProjectRoot $resolved.ToUpperInvariant()
    if ($keyFirst -ne $keySecond -or $keyFirst -eq $keyCaseVariant -or $keyFirst -notmatch '^[0-9a-f]{64}$') {
        throw 'FAIL: project key is not deterministic and case-preserving'
    }
    $layoutFirst = Get-KghProjectStateLayout -StateRoot 'C:\KGH-State' -ProjectKey $keyFirst
    if ($layoutFirst.SerenaHome -notmatch [regex]::Escape($keyFirst) -or
        $layoutFirst.CodebaseMemoryCache -notmatch [regex]::Escape($keyFirst) -or
        $layoutFirst.CodebaseMemoryRuntime -notmatch [regex]::Escape($keyFirst)) {
        throw 'FAIL: project state is not keyed to the active root'
    }

    $secondRoot = $testRoot + '-second'
    New-Item -ItemType Directory -Path $secondRoot -ErrorAction Stop | Out-Null
    try {
        $secondProject = Resolve-KghActiveProjectRoot -WorkingDirectory $secondRoot
        if ((Get-KghProjectKey -ProjectRoot $secondProject) -eq $keyFirst) {
            throw 'FAIL: distinct workspaces share a project key'
        }
    } finally {
        Remove-Item -LiteralPath $secondRoot -Force
    }

    $rejected = $false
    try { Resolve-KghActiveProjectRoot -WorkingDirectory ([IO.Path]::GetPathRoot($testRoot)) | Out-Null }
    catch { $rejected = $true }
    if (-not $rejected) { throw 'FAIL: volume root was accepted' }

    if ($env:USERPROFILE) {
        $rejected = $false
        try { Resolve-KghActiveProjectRoot -WorkingDirectory $env:USERPROFILE | Out-Null }
        catch { $rejected = $true }
        if (-not $rejected) { throw 'FAIL: user profile root was accepted' }
    }
    if ($env:WINDIR) {
        $rejected = $false
        try { Resolve-KghActiveProjectRoot -WorkingDirectory $env:WINDIR | Out-Null }
        catch { $rejected = $true }
        if (-not $rejected) { throw 'FAIL: operating system root was accepted' }
    }

    $layoutSecond = Get-KghProjectStateLayout -StateRoot 'C:\KGH-State' -ProjectKey (Get-KghProjectKey -ProjectRoot $secondProject)
    if ($layoutSecond.CodebaseMemoryCache -eq $layoutFirst.CodebaseMemoryCache -or
        $layoutSecond.CodebaseMemoryRuntime -eq $layoutFirst.CodebaseMemoryRuntime) {
        throw 'FAIL: distinct workspaces share Codebase Memory state'
    }

    Write-Output 'PASS: canonical workspace, deterministic project key, isolated Serena/Codebase Memory state, and unsafe-root rejection'
} finally {
    Remove-Item -LiteralPath $testRoot -Force -Recurse
}
