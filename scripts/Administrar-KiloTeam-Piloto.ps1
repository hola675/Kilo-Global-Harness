# Version: 0.7.3 | Fecha: 2026-12-08
# Administra fuentes Kilo en la raiz global XDG, nunca en workspaces.
[CmdletBinding()]
param(
    [ValidateSet('Diagnostico', 'Simular', 'Adquirir', 'Instalar', 'Verificar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar', 'Desinstalar')]
    [string]$Accion = 'Diagnostico',
    [string]$GlobalRoot,
    [string]$StateRoot,
    [string]$SourceRoot,
    [ValidateRange(0, 79)][int]$TestFailAfter = 0,
    [switch]$Confirmar,
    [switch]$TestOnly,
    [ValidateSet('Nucleo', 'Mcp')]
    [string]$Dominio = 'Nucleo',
    [string]$Servidor,
    [string]$McpInstallRoot,
    [string]$McpStateRoot,
    [string]$NativeConfigRoot,
    [string]$McpLockRoot,
    [string]$McpTemplatePath,
    [string]$CatalogEvidencePath,
    [ValidateSet('None', 'AfterOverlayJournal', 'AfterOverlayRollback', 'AfterOverlayTempStage', 'AfterOverlayWrite', 'AfterInstallPromotion', 'AfterUninstallRemoval')][string]$McpTestFailurePoint = 'None',
    [switch]$Offline
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 7) {
    [Console]::Error.WriteLine('Administrar-KiloTeam-Piloto requires PowerShell 7 or newer.')
    exit 2
}

function Get-CanonicalPath {
    param([Parameter(Mandatory)][string]$Path)
    if (-not [IO.Path]::IsPathFullyQualified($Path)) { throw 'KGH_PATH_NOT_ABSOLUTE' }
    [IO.Path]::GetFullPath($Path).TrimEnd([char[]]@('\', '/'))
}

function Assert-NoReparsePath {
    param([Parameter(Mandatory)][string]$Path)

    $full = [IO.Path]::GetFullPath($Path)
    $root = [IO.Path]::GetPathRoot($full)
    $current = $root
    $segments = $full.Substring($root.Length).Trim([char[]]@('\', '/')) -split '[\\/]'
    foreach ($segment in $segments) {
        if ([string]::IsNullOrWhiteSpace($segment)) { continue }
        $current = Join-Path $current $segment
        if (Test-Path -LiteralPath $current -ErrorAction Stop) {
            $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_REPARSE_PATH' }
        }
    }
}

function Resolve-GlobalConfigRoot {
    param([string]$Override)

    if ($Override) {
        if (-not $TestOnly) { throw 'KGH_CUSTOM_ROOT_TEST_ONLY' }
        $root = Get-CanonicalPath $Override
    } else {
        $xdg = [Environment]::GetEnvironmentVariable('XDG_CONFIG_HOME', 'Process')
        if ([string]::IsNullOrWhiteSpace($xdg)) {
            $userHome = [Environment]::GetFolderPath([Environment+SpecialFolder]::UserProfile)
            if ([string]::IsNullOrWhiteSpace($userHome)) { throw 'KGH_HOME_UNAVAILABLE' }
            $xdg = Join-Path $userHome '.config'
        }
        $root = Get-CanonicalPath (Join-Path (Get-CanonicalPath $xdg) 'kilo')
    }

    if ($TestOnly) {
        $temp = (Get-CanonicalPath ([IO.Path]::GetTempPath())) + '\'
        if (-not $root.StartsWith($temp, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_TEST_ROOT_OUTSIDE_TEMP' }
    }
    Assert-NoReparsePath $root
    return $root
}

function Resolve-ManagerStateRoot {
    param([string]$Override)

    if ($Override) {
        if (-not $TestOnly) { throw 'KGH_CUSTOM_STATE_TEST_ONLY' }
        $root = Get-CanonicalPath $Override
    } else {
        if ([string]::IsNullOrWhiteSpace($env:LOCALAPPDATA)) { throw 'KGH_LOCALAPPDATA_UNAVAILABLE' }
        $root = Get-CanonicalPath (Join-Path $env:LOCALAPPDATA 'KiloGlobalHarness\Pilot')
    }
    if ($TestOnly) {
        $temp = (Get-CanonicalPath ([IO.Path]::GetTempPath())) + '\'
        if (-not $root.StartsWith($temp, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_TEST_STATE_OUTSIDE_TEMP' }
    }
    Assert-NoReparsePath $root
    return $root
}

function Get-SourceFiles {
    param([string]$Root)
    $harnessRoot = Split-Path -Path $PSScriptRoot -Parent
    $repoRoot = if ($Root) { Get-CanonicalPath $Root } else { $harnessRoot }
    Assert-NoReparsePath $repoRoot
    $agentsRoot = Join-Path $repoRoot 'team\agents'
    $skillsRoot = Join-Path $repoRoot 'team\skills'
    $policy = Join-Path $repoRoot 'team\policies\AGENTS.md'
    if (-not (Test-Path -LiteralPath $agentsRoot -PathType Container) -or
        -not (Test-Path -LiteralPath $skillsRoot -PathType Container) -or
        -not (Test-Path -LiteralPath $policy -PathType Leaf)) {
        throw 'KGH_SOURCE_TREE_INCOMPLETE'
    }

    Assert-NoReparsePath $agentsRoot
    Assert-NoReparsePath $skillsRoot
    Assert-NoReparsePath $policy
    $files = [Collections.Generic.List[object]]::new()
    foreach ($agent in Get-ChildItem -LiteralPath $agentsRoot -File -Filter 'team-*.md' | Sort-Object Name) {
        Assert-NoReparsePath $agent.FullName
        $files.Add([pscustomobject]@{
            source = $agent.FullName
            relativeTarget = "agents/$($agent.Name)"
            sourceHash = (Get-FileHash -LiteralPath $agent.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        })
    }
    foreach ($skillDirectory in Get-ChildItem -LiteralPath $skillsRoot -Directory | Sort-Object Name) {
        Assert-NoReparsePath $skillDirectory.FullName
        $skillFile = Join-Path $skillDirectory.FullName 'SKILL.md'
        if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) { continue }
        Assert-NoReparsePath $skillFile
        $files.Add([pscustomobject]@{
            source = $skillFile
            relativeTarget = "skills/$($skillDirectory.Name)/SKILL.md"
            sourceHash = (Get-FileHash -LiteralPath $skillFile -Algorithm SHA256).Hash.ToLowerInvariant()
        })
    }
    $files.Add([pscustomobject]@{
        source = $policy
        relativeTarget = 'AGENTS.md'
        sourceHash = (Get-FileHash -LiteralPath $policy -Algorithm SHA256).Hash.ToLowerInvariant()
    })

    $registryPath = Join-Path $harnessRoot 'registry\global-pilot.json'
    Assert-NoReparsePath $registryPath
    $inventory = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $expectedAgents = @($inventory.scope.agentIds | Sort-Object -CaseSensitive)
    $expectedSkills = @($inventory.scope.skillIds | Sort-Object -CaseSensitive)
    $referencePaths = @($inventory.scope.skillReferencePaths)
    if (-not $inventory.scope.includeSkillReferences -or $referencePaths.Count -ne 24 -or
        @($referencePaths | Sort-Object -Unique).Count -ne 24) { throw 'KGH_REFERENCE_INVENTORY_MISMATCH' }
    foreach ($relative in $referencePaths) {
        if ($relative -cnotmatch '^skills/[a-z0-9-]+/references/[a-z0-9-]+[.]md$') {
            throw 'KGH_REFERENCE_PATH_INVALID'
        }
        if (($relative -split '/')[1] -cnotin $expectedSkills) { throw 'KGH_REFERENCE_SKILL_UNKNOWN' }
        $reference = Get-TargetPath -Root (Join-Path $repoRoot 'team') -RelativePath $relative
        Assert-NoReparsePath $reference
        if (-not (Test-Path -LiteralPath $reference -PathType Leaf)) { throw 'KGH_REFERENCE_MISSING' }
        $files.Add([pscustomobject]@{
            source = $reference
            relativeTarget = $relative
            sourceHash = (Get-FileHash -LiteralPath $reference -Algorithm SHA256).Hash.ToLowerInvariant()
        })
    }
    $actualAgents = @($files | Where-Object { $_.relativeTarget -like 'agents/*' } | ForEach-Object { $_.relativeTarget.Substring(7).Replace('.md', '') } | Sort-Object -CaseSensitive)
    $actualSkills = @($files | Where-Object { $_.relativeTarget -cmatch '^skills/[^/]+/SKILL[.]md$' } | ForEach-Object { ($_.relativeTarget -split '/')[1] } | Sort-Object -CaseSensitive)
    if ($expectedAgents.Count -ne 9 -or $expectedSkills.Count -ne 45 -or
        ($expectedAgents -join "`n") -cne ($actualAgents -join "`n") -or
        ($expectedSkills -join "`n") -cne ($actualSkills -join "`n") -or $files.Count -ne 79) {
        throw 'KGH_SOURCE_INVENTORY_MISMATCH'
    }
    return ,$files.ToArray()
}

function Get-TargetPath {
    param([string]$Root, [string]$RelativePath)
    if ([IO.Path]::IsPathFullyQualified($RelativePath) -or $RelativePath -match '(^|[\\/])\.\.([\\/]|$)') {
        throw 'KGH_RELATIVE_TARGET_INVALID'
    }
    $path = $Root
    foreach ($part in ($RelativePath -split '/')) { $path = Join-Path $path $part }
    $fullPath = [IO.Path]::GetFullPath($path)
    $prefix = (Get-CanonicalPath $Root).TrimEnd([char[]]@('\', '/')) + '\'
    if (-not $fullPath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MANIFEST_PATH_OUTSIDE_ROOT' }
    return $fullPath
}

function Get-FileDigest {
    param([string]$Path)
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Get-Manifest {
    param([string]$ManifestPath, [string]$GlobalRoot, [string]$StateRoot)
    if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) { return $null }
    Assert-ManagerStateRoot -Path $StateRoot
    Assert-NoReparsePath $ManifestPath
    $manifestItem = Get-Item -LiteralPath $ManifestPath -Force -ErrorAction Stop
    if ($manifestItem.PSIsContainer -or $manifestItem.Attributes -band [IO.FileAttributes]::ReparsePoint -or $manifestItem.Length -gt 5242880) { throw 'KGH_MANIFEST_INVALID' }
    Assert-PrivateStateFile -Path $ManifestPath
    $manifest = Get-Content -LiteralPath $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($manifest.schemaVersion -ne 1 -or $manifest.globalRoot -ine $GlobalRoot) { throw 'KGH_MANIFEST_ROOT_OR_SCHEMA_MISMATCH' }
    if ($manifest.state -notin @('applying', 'installed', 'restored', 'uninstalled')) { throw 'KGH_MANIFEST_STATE_INVALID' }
    foreach ($entry in @($manifest.files)) {
        if ($entry.relativePath -match '(^|/)(\.\.?)(/|$)') { throw 'KGH_MANIFEST_RELATIVE_PATH_INVALID' }
        if ($entry.relativePath -ne 'AGENTS.md' -and $entry.relativePath -notmatch '^(agents|skills)/') { throw 'KGH_MANIFEST_TARGET_NOT_OWNED' }
        $targetPath = Get-TargetPath -Root $GlobalRoot -RelativePath $entry.relativePath
        Assert-NoReparsePath $targetPath
        foreach ($backup in @($entry.backups)) {
            if ($backup.path -notmatch '^backups/') { throw 'KGH_MANIFEST_BACKUP_PATH_INVALID' }
            $backupPath = Get-TargetPath -Root $StateRoot -RelativePath $backup.path
            Assert-NoReparsePath $backupPath
            if (Test-Path -LiteralPath $backupPath -PathType Leaf) { Assert-PrivateStateFile -Path $backupPath }
        }
    }
    foreach ($pending in @($manifest.pendingOperations)) {
        if ($pending.operation -notin @('add', 'missing-owned', 'update') -or $pending.sourceHash -notmatch '^[0-9a-f]{64}$') {
            throw 'KGH_MANIFEST_PENDING_OPERATION_INVALID'
        }
        if ($pending.relativePath -ne 'AGENTS.md' -and $pending.relativePath -notmatch '^(agents|skills)/') { throw 'KGH_MANIFEST_PENDING_TARGET_NOT_OWNED' }
        if ($pending.operation -ne 'add' -and $pending.previousHash -notmatch '^[0-9a-f]{64}$') { throw 'KGH_MANIFEST_PENDING_PREVIOUS_HASH_INVALID' }
        Assert-NoReparsePath (Get-TargetPath -Root $GlobalRoot -RelativePath $pending.relativePath)
    }
    foreach ($directory in @($manifest.transactionDirectories)) {
        $fullDirectory = [IO.Path]::GetFullPath($directory)
        $root = Get-CanonicalPath $GlobalRoot
        $prefix = $root.TrimEnd([char[]]@('\', '/')) + '\'
        if ($fullDirectory -ine $root -and -not $fullDirectory.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MANIFEST_TRANSACTION_DIRECTORY_OUTSIDE_ROOT' }
        if ($manifest.createdDirectories -notcontains $fullDirectory) { throw 'KGH_MANIFEST_TRANSACTION_DIRECTORY_NOT_OWNED' }
        Assert-NoReparsePath $fullDirectory
    }
    foreach ($directory in @($manifest.createdDirectories)) {
        $fullDirectory = [IO.Path]::GetFullPath($directory)
        $canonicalGlobalRoot = Get-CanonicalPath $GlobalRoot
        $prefix = $canonicalGlobalRoot.TrimEnd([char[]]@('\', '/')) + '\'
        if ($fullDirectory -ine $canonicalGlobalRoot -and -not $fullDirectory.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MANIFEST_DIRECTORY_OUTSIDE_ROOT' }
        $relativeDirectory = if ($fullDirectory -ieq $canonicalGlobalRoot) { '' } else { $fullDirectory.Substring($prefix.Length).Replace('\', '/') }
        if ($relativeDirectory -and $relativeDirectory -notmatch '^(agents|skills)(/|$)') { throw 'KGH_MANIFEST_DIRECTORY_NOT_OWNED' }
        Assert-NoReparsePath $fullDirectory
    }
    return $manifest
}

function Assert-PrivateStateFile {
    param([Parameter(Mandatory)][string]$Path)
    $acl = Get-Acl -LiteralPath $Path -ErrorAction Stop
    $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $ownerSid = ([System.Security.Principal.NTAccount]::new($acl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    $trustedSids = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
    if ($ownerSid -notin $trustedSids) { throw 'KGH_STATE_FILE_OWNER_UNTRUSTED' }
    foreach ($rule in $acl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])) {
        if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
            $rule.IdentityReference.Value -notin $trustedSids) { throw 'KGH_STATE_FILE_ACL_UNSAFE' }
    }
}

function Get-EntryRecord {
    param($Manifest, [string]$RelativePath)
    if ($null -eq $Manifest) { return $null }
    foreach ($entry in @($Manifest.files)) {
        if ($entry.relativePath -ieq $RelativePath) { return $entry }
    }
    return $null
}

function Get-Plan {
    param([object[]]$Sources, [string]$GlobalRoot, $Manifest, [bool]$AllowUpdates)
    $plan = [Collections.Generic.List[object]]::new()
    foreach ($source in $Sources) {
        $target = Get-TargetPath -Root $GlobalRoot -RelativePath $source.relativeTarget
        Assert-NoReparsePath $target
        $record = Get-EntryRecord -Manifest $Manifest -RelativePath $source.relativeTarget
        $status = 'add'
        $currentHash = $null
        if (Test-Path -LiteralPath $target -ErrorAction Stop) {
            if (-not (Test-Path -LiteralPath $target -PathType Leaf)) {
                $status = 'conflict'
            } else {
            $currentHash = Get-FileDigest $target
            if ($record -and $record.state -eq 'installed') {
                if ($currentHash -ne $record.installedHash) {
                    $status = 'drift'
                } elseif ($currentHash -eq $source.sourceHash) {
                    $status = 'current'
                } elseif ($AllowUpdates) {
                    $status = 'update'
                } else {
                    $status = 'update-required'
                }
            } elseif ($currentHash -eq $source.sourceHash) {
                $status = 'identical-unowned'
            } else {
                $status = 'conflict'
            }
            }
        } elseif ($record -and $record.state -eq 'installed') {
            $status = 'missing-owned'
        }
        $plan.Add([pscustomobject]@{
            relativePath = $source.relativeTarget
            target = $target
            source = $source.source
            sourceHash = $source.sourceHash
            currentHash = $currentHash
            status = $status
        })
    }
    return ,$plan.ToArray()
}

function Initialize-PrivateState {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        [IO.Directory]::CreateDirectory($Path) | Out-Null
        $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User
        $acl = [System.Security.AccessControl.DirectorySecurity]::new()
        $acl.SetOwner($currentSid)
        $acl.SetAccessRuleProtection($true, $false)
        $inheritance = [System.Security.AccessControl.InheritanceFlags]::ContainerInherit -bor [System.Security.AccessControl.InheritanceFlags]::ObjectInherit
        $trusted = @($currentSid, [System.Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [System.Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))
        foreach ($sid in $trusted) {
            $rule = [System.Security.AccessControl.FileSystemAccessRule]::new($sid, [System.Security.AccessControl.FileSystemRights]::FullControl, $inheritance, [System.Security.AccessControl.PropagationFlags]::None, [System.Security.AccessControl.AccessControlType]::Allow)
            $acl.AddAccessRule($rule)
        }
        Set-Acl -LiteralPath $Path -AclObject $acl
    }
    Assert-ManagerStateRoot -Path $Path
}

function Assert-ManagerStateRoot {
    param([Parameter(Mandatory)][string]$Path)

    if (-not $TestOnly) {
        Import-Module (Join-Path $PSScriptRoot 'GlobalMcpContext.psm1') -Force
        Assert-KghPrivateStateRoot -StateRoot $Path | Out-Null
        return
    }

    Assert-NoReparsePath $Path
    $item = Get-Item -LiteralPath $Path -Force -ErrorAction Stop
    $acl = Get-Acl -LiteralPath $Path -ErrorAction Stop
    $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $ownerSid = ([System.Security.Principal.NTAccount]::new($acl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    $trusted = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
    if (-not $item.PSIsContainer -or $ownerSid -ne $currentSid -or -not $acl.AreAccessRulesProtected) { throw 'KGH_TEST_STATE_UNSAFE' }
    $hasFull = $false
    foreach ($rule in $acl.GetAccessRules($true, $false, [System.Security.Principal.SecurityIdentifier])) {
        if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and $rule.IdentityReference.Value -notin $trusted) {
            throw 'KGH_TEST_STATE_UNSAFE'
        }
        if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and $rule.IdentityReference.Value -eq $currentSid -and
            (($rule.FileSystemRights -band [System.Security.AccessControl.FileSystemRights]::FullControl) -eq [System.Security.AccessControl.FileSystemRights]::FullControl)) {
            $hasFull = $true
        }
    }
    if (-not $hasFull) { throw 'KGH_TEST_STATE_UNSAFE' }
}

function Save-Manifest {
    param([string]$Path, $Manifest)
    Assert-NoReparsePath $Path
    if (Test-Path -LiteralPath $Path -PathType Leaf) { Assert-PrivateStateFile -Path $Path }
    $json = ConvertTo-Json -InputObject $Manifest -Depth 20
    $temp = "$Path.$([Guid]::NewGuid().ToString('N')).tmp"
    $bytes = [Text.UTF8Encoding]::new($false).GetBytes($json + "`n")
    $stream = [IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($bytes, 0, $bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    if (Test-Path -LiteralPath $Path) { [IO.File]::Move($temp, $Path, $true) } else { [IO.File]::Move($temp, $Path) }
    Assert-PrivateStateFile -Path $Path
}

function Write-BytesAtomically {
    param([string]$Target, [byte[]]$Bytes, [bool]$Replace)
    $parent = Split-Path -Path $Target -Parent
    $temp = Join-Path $parent ('.' + [IO.Path]::GetFileName($Target) + '.kgh-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $stream = [IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($Bytes, 0, $Bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    if ($Replace) { [IO.File]::Move($temp, $Target, $true) } else { [IO.File]::Move($temp, $Target) }
}

function Ensure-TargetDirectory {
    param([string]$Path, [string]$Root, $Manifest, [switch]$Track, [string]$ManifestPath)
    $root = Get-CanonicalPath $Root
    $fullPath = [IO.Path]::GetFullPath($Path)
    $prefix = $root.TrimEnd([char[]]@('\', '/')) + '\'
    if ($fullPath -ine $root -and -not $fullPath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'KGH_DIRECTORY_OUTSIDE_ALLOWED_ROOT'
    }
    if (-not (Test-Path -LiteralPath $root -PathType Container -ErrorAction Stop)) {
        if ($Track -and $Manifest.createdDirectories -notcontains $root) {
            $Manifest.createdDirectories += $root
            $Manifest.transactionDirectories = @($Manifest.transactionDirectories) + @($root)
            Save-Manifest -Path $ManifestPath -Manifest $Manifest
        }
        [IO.Directory]::CreateDirectory($root) | Out-Null
        Assert-NoReparsePath $root
    }
    $missing = [Collections.Generic.List[string]]::new()
    $current = $fullPath
    while ($current -and -not (Test-Path -LiteralPath $current -PathType Container)) {
        $missing.Add($current)
        if ($current -ieq $root) { break }
        $parent = Split-Path -Path $current -Parent
        if (-not $parent -or $parent -eq $current) { throw 'KGH_DIRECTORY_PARENT_UNAVAILABLE' }
        $current = $parent
    }
    foreach ($directory in ($missing | Sort-Object Length)) {
        $newlyTracked = $false
        if ($Track -and $Manifest.createdDirectories -notcontains $directory) {
            $Manifest.createdDirectories += $directory
            $Manifest.transactionDirectories = @($Manifest.transactionDirectories) + @($directory)
            $newlyTracked = $true
            Save-Manifest -Path $ManifestPath -Manifest $Manifest
        }
        try {
            New-Item -ItemType Directory -Path $directory -ErrorAction Stop | Out-Null
            Assert-NoReparsePath $directory
        } catch {
            if ($newlyTracked) {
                $Manifest.createdDirectories = @($Manifest.createdDirectories | Where-Object { $_ -ine $directory })
                $Manifest.transactionDirectories = @($Manifest.transactionDirectories | Where-Object { $_ -ine $directory })
                Save-Manifest -Path $ManifestPath -Manifest $Manifest
            }
            throw
        }
    }
}

function Acquire-ManagerLock {
    param([string]$StateRoot)
    $path = Join-Path $StateRoot 'manager.lock'
    if (Test-Path -LiteralPath $path -ErrorAction Stop) {
        Assert-NoReparsePath $path
        $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
        if ($item.PSIsContainer -or $item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_MANAGER_LOCK_INVALID' }
        Assert-PrivateStateFile -Path $path
        return [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
    }
    return [IO.File]::Open($path, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
}

function Invoke-InstallOrUpdate {
    param([string]$Action, [object[]]$Plan, [string]$GlobalRoot, [string]$StateRoot, $Manifest, [int]$TestFailAfter)
    $blocked = @($Plan | Where-Object { $_.status -in @('conflict', 'drift', 'update-required') })
    if ($blocked.Count) {
        foreach ($item in $blocked) { Write-Output ([pscustomobject]@{ status = $item.status; relativePath = $item.relativePath }) }
        throw 'KGH_INSTALL_CONFLICT_OR_DRIFT'
    }
    $mutations = @($Plan | Where-Object { $_.status -in @('add', 'update', 'missing-owned') })
    if (-not $mutations.Count) {
        Write-Output 'No changes required.'
        return
    }

    Initialize-PrivateState -Path $StateRoot
    $lock = Acquire-ManagerLock -StateRoot $StateRoot
    try {
        $manifestPath = Join-Path $StateRoot 'manifest.json'
        $Manifest = Get-Manifest -ManifestPath $manifestPath -GlobalRoot $GlobalRoot -StateRoot $StateRoot
        if (-not $Manifest) {
            $Manifest = @{
                schemaVersion = 1
                installerVersion = '0.1.0'
                globalRoot = $GlobalRoot
                state = 'applying'
                files = @()
                createdDirectories = @()
                transactionDirectories = @()
                transaction = [Guid]::NewGuid().ToString('N')
            }
        } else {
            $Manifest.state = 'applying'
            $Manifest.transaction = [Guid]::NewGuid().ToString('N')
            $Manifest.transactionDirectories = @()
        }
        $Manifest.pendingOperations = @($mutations | ForEach-Object {
            $plannedRecord = Get-EntryRecord -Manifest $Manifest -RelativePath $_.relativePath
            [pscustomobject]@{
                relativePath = $_.relativePath
                operation = $_.status
                sourceHash = $_.sourceHash
                previousHash = if ($plannedRecord) { $plannedRecord.installedHash } else { $null }
                previousSourceHash = if ($plannedRecord) { $plannedRecord.sourceHash } else { $null }
                applied = $false
            }
        })
        Save-Manifest -Path $manifestPath -Manifest $Manifest

        $appliedCount = 0
        foreach ($item in $mutations) {
            $record = Get-EntryRecord -Manifest $Manifest -RelativePath $item.relativePath
            $replace = $false
            if ($item.status -eq 'update') {
                Assert-NoReparsePath $item.target
                if (-not $record -or (Get-FileDigest $item.target) -ne $record.installedHash) { throw 'KGH_UPDATE_DRIFT' }
                $backupRelative = "backups/$($Manifest.transaction)/$($item.relativePath)"
                $backupPath = Get-TargetPath -Root $StateRoot -RelativePath $backupRelative
                Assert-NoReparsePath $backupPath
                Ensure-TargetDirectory -Path (Split-Path -Path $backupPath -Parent) -Root $StateRoot -Manifest $Manifest -Track:$false
                [IO.File]::Copy($item.target, $backupPath, $false)
                Assert-PrivateStateFile -Path $backupPath
                $backupHash = Get-FileDigest $backupPath
                if ($backupHash -ne $record.installedHash) { throw 'KGH_BACKUP_HASH_MISMATCH' }
                $backup = [pscustomobject]@{ path = $backupRelative; hash = $backupHash; previousHash = $record.installedHash; previousSourceHash = $record.sourceHash }
                $record.backups = @($record.backups) + @($backup)
                Save-Manifest -Path $manifestPath -Manifest $Manifest
                $replace = $true
            }

            $parent = Split-Path -Path $item.target -Parent
            $directoriesBefore = @($Manifest.createdDirectories)
            Ensure-TargetDirectory -Path $parent -Root $GlobalRoot -Manifest $Manifest -Track -ManifestPath $manifestPath
            $newDirectories = @($Manifest.createdDirectories | Where-Object { $_ -notin $directoriesBefore })
            $Manifest.transactionDirectories = @($Manifest.transactionDirectories) + $newDirectories
            Save-Manifest -Path $manifestPath -Manifest $Manifest
            if (Test-Path -LiteralPath $item.target -PathType Leaf) {
                if (-not $replace -or (Get-FileDigest $item.target) -ne $item.currentHash) { throw 'KGH_TARGET_CHANGED_DURING_APPLY' }
            } elseif ($replace) { throw 'KGH_UPDATE_TARGET_DISAPPEARED' }

            $bytes = [IO.File]::ReadAllBytes($item.source)
            $sha256 = [Security.Cryptography.SHA256]::Create()
            try { $bytesHash = [BitConverter]::ToString($sha256.ComputeHash($bytes)).Replace('-', '').ToLowerInvariant() } finally { $sha256.Dispose() }
            if ($bytesHash -ne $item.sourceHash) {
                throw 'KGH_SOURCE_CHANGED_DURING_APPLY'
            }
            Write-BytesAtomically -Target $item.target -Bytes $bytes -Replace $replace
            $appliedCount++
            if ($TestOnly -and $TestFailAfter -gt 0 -and $appliedCount -eq $TestFailAfter) {
                throw 'KGH_TEST_INJECTED_INTERRUPTION'
            }
            if (-not $record) {
                $record = [pscustomobject]@{ relativePath = $item.relativePath; sourceHash = $item.sourceHash; installedHash = $item.sourceHash; state = 'installed'; backups = @() }
                $Manifest.files += $record
            } else {
                $record.sourceHash = $item.sourceHash
                $record.installedHash = $item.sourceHash
                $record.state = 'installed'
            }
            $pending = @($Manifest.pendingOperations | Where-Object relativePath -eq $item.relativePath)[0]
            if ($pending) { $pending.applied = $true }
            Save-Manifest -Path $manifestPath -Manifest $Manifest
        }
        $Manifest.state = 'installed'
        $Manifest.transaction = $null
        $Manifest.pendingOperations = @()
        $Manifest.transactionDirectories = @()
        Save-Manifest -Path $manifestPath -Manifest $Manifest
        Write-Output ('Installed {0} managed sources globally.' -f $mutations.Count)
    } finally {
        $lock.Dispose()
    }
}

function Invoke-Verify {
    param([string]$GlobalRoot, [string]$StateRoot, [object[]]$Sources)
    $manifestPath = Join-Path $StateRoot 'manifest.json'
    $manifest = Get-Manifest -ManifestPath $manifestPath -GlobalRoot $GlobalRoot -StateRoot $StateRoot
    if (-not $manifest) { Write-Output 'NOT_INSTALLED'; return 1 }
    if ($manifest.state -eq 'uninstalled' -or -not @($manifest.files | Where-Object state -eq 'installed').Count) {
        Write-Output 'NOT_INSTALLED'
        return 1
    }
    $issues = [Collections.Generic.List[string]]::new()
    $sourceMap = @{}
    foreach ($source in $Sources) { $sourceMap[$source.relativeTarget] = $source }
    foreach ($source in $Sources) {
        $relativePath = $source.relativeTarget
        $target = Get-TargetPath -Root $GlobalRoot -RelativePath $relativePath
        Assert-NoReparsePath $target
        $record = Get-EntryRecord -Manifest $manifest -RelativePath $relativePath
        if (-not (Test-Path -LiteralPath $target -PathType Leaf)) { $issues.Add("missing:$relativePath"); continue }
        $currentHash = Get-FileDigest $target
        if ($record -and $record.state -eq 'installed') {
            if ($currentHash -ne $record.installedHash) { $issues.Add("drift:$relativePath") }
            elseif ($source.sourceHash -ne $record.sourceHash) { $issues.Add("outdated:$relativePath") }
        } elseif ($currentHash -ne $source.sourceHash) {
            $issues.Add("unowned-conflict:$relativePath")
        }
    }
    foreach ($record in $manifest.files | Where-Object state -eq 'installed') {
        if (-not $sourceMap.ContainsKey($record.relativePath)) { $issues.Add("orphaned:$($record.relativePath)") }
    }
    if ($issues.Count) { $issues; return 4 }
    Write-Output ('PASS: {0} owned global files match their manifest.' -f @($manifest.files | Where-Object state -eq 'installed').Count)
    return 0
}

function Get-PendingRollbackPlan {
    param($Manifest, [string]$GlobalRoot, [string]$StateRoot)

    $plan = [Collections.Generic.List[object]]::new()
    foreach ($pending in @($Manifest.pendingOperations)) {
        if ($pending.operation -notin @('add', 'missing-owned', 'update')) { throw 'KGH_PENDING_OPERATION_INVALID' }
        $target = Get-TargetPath -Root $GlobalRoot -RelativePath $pending.relativePath
        Assert-NoReparsePath $target
        if ($pending.sourceHash -notmatch '^[0-9a-f]{64}$') { throw 'KGH_PENDING_SOURCE_HASH_INVALID' }
        $exists = Test-Path -LiteralPath $target -ErrorAction Stop
        if ($exists -and -not (Test-Path -LiteralPath $target -PathType Leaf)) { throw 'KGH_PENDING_TARGET_NOT_FILE' }
        $currentHash = if ($exists) { Get-FileDigest $target } else { $null }
        $action = 'none'
        $backupPath = $null

        if ($pending.operation -in @('add', 'missing-owned')) {
            if ($currentHash -and $currentHash -ne $pending.sourceHash) { throw 'KGH_PENDING_TARGET_DRIFT' }
            if ($currentHash) { $action = 'remove-created' }
        } else {
            if (-not $pending.previousHash) { throw 'KGH_PENDING_PREVIOUS_HASH_MISSING' }
            $backupRelative = "backups/$($Manifest.transaction)/$($pending.relativePath)"
            $backupPath = Get-TargetPath -Root $StateRoot -RelativePath $backupRelative
            Assert-NoReparsePath $backupPath
            $backupExists = Test-Path -LiteralPath $backupPath -PathType Leaf
            if ($backupExists) {
                Assert-PrivateStateFile -Path $backupPath
                if ((Get-FileDigest $backupPath) -ne $pending.previousHash) { throw 'KGH_PENDING_BACKUP_DRIFT' }
            }
            if ($currentHash -eq $pending.previousHash) {
                $action = 'none'
            } elseif ($currentHash -eq $pending.sourceHash -and $backupExists) {
                $action = 'restore-backup'
            } elseif (-not $currentHash -and $backupExists) {
                $action = 'restore-backup'
            } else {
                throw 'KGH_PENDING_UPDATE_CANNOT_ROLLBACK'
            }
        }

        if ($action -eq 'restore-backup') {
            $targetParent = Split-Path -Path $target -Parent
            if (-not (Test-Path -LiteralPath $targetParent -PathType Container -ErrorAction Stop)) { throw 'KGH_PENDING_RESTORE_PARENT_MISSING' }
            Assert-NoReparsePath $targetParent
            Assert-PrivateStateFile -Path $backupPath
        }

        $plan.Add([pscustomobject]@{
            relativePath = $pending.relativePath
            operation = $pending.operation
            action = $action
            target = $target
            backupPath = $backupPath
            previousHash = $pending.previousHash
            previousSourceHash = $pending.previousSourceHash
        })
    }
    return ,$plan.ToArray()
}

function Invoke-RecoverPendingTransaction {
    param([string]$GlobalRoot, [string]$StateRoot)

    Initialize-PrivateState -Path $StateRoot
    $lock = Acquire-ManagerLock -StateRoot $StateRoot
    try {
        $manifestPath = Join-Path $StateRoot 'manifest.json'
        $manifest = Get-Manifest -ManifestPath $manifestPath -GlobalRoot $GlobalRoot -StateRoot $StateRoot
        if (-not $manifest -or $manifest.state -ne 'applying') { throw 'KGH_NO_PENDING_TRANSACTION' }
        $plan = Get-PendingRollbackPlan -Manifest $manifest -GlobalRoot $GlobalRoot -StateRoot $StateRoot

        foreach ($operation in $plan) {
            $record = Get-EntryRecord -Manifest $manifest -RelativePath $operation.relativePath
            if ($operation.action -eq 'remove-created') {
                if ((Get-FileDigest $operation.target) -ne $manifest.pendingOperations.Where({ $_.relativePath -eq $operation.relativePath })[0].sourceHash) {
                    throw 'KGH_PENDING_TARGET_CHANGED_DURING_RESTORE'
                }
                Remove-Item -LiteralPath $operation.target -Force
            } elseif ($operation.action -eq 'restore-backup') {
                Assert-NoReparsePath $operation.target
                Write-BytesAtomically -Target $operation.target -Bytes ([IO.File]::ReadAllBytes($operation.backupPath)) -Replace ([bool](Test-Path -LiteralPath $operation.target -PathType Leaf))
            }

            if ($operation.operation -eq 'add' -and $record) {
                $record.state = 'removed'
            } elseif ($operation.operation -eq 'missing-owned' -and $record) {
                $record.state = 'missing'
            } elseif ($operation.operation -eq 'update') {
                if (-not $record) { throw 'KGH_PENDING_RECORD_MISSING' }
                $record.installedHash = $operation.previousHash
                if ($operation.previousSourceHash) { $record.sourceHash = $operation.previousSourceHash }
                $record.state = 'installed'
                $record.backups = @($record.backups | Where-Object path -ne "backups/$($manifest.transaction)/$($operation.relativePath)")
            }
            Save-Manifest -Path $manifestPath -Manifest $manifest
        }

        foreach ($directory in @($manifest.transactionDirectories | Sort-Object Length -Descending)) {
            Assert-NoReparsePath $directory
            if ((Test-Path -LiteralPath $directory -PathType Container) -and
                -not (Get-ChildItem -LiteralPath $directory -Force | Select-Object -First 1)) {
                Remove-Item -LiteralPath $directory -Force
            }
            $manifest.createdDirectories = @($manifest.createdDirectories | Where-Object { $_ -ine $directory })
        }
        $manifest.state = if (@($manifest.files | Where-Object state -eq 'installed').Count) { 'installed' } else { 'restored' }
        $manifest.transaction = $null
        $manifest.pendingOperations = @()
        $manifest.transactionDirectories = @()
        Save-Manifest -Path $manifestPath -Manifest $manifest
        Write-Output 'PASS: pending transaction rolled back to the previous managed state.'
    } finally {
        $lock.Dispose()
    }
}

function Invoke-RestoreOrUninstall {
    param([string]$Action, [string]$GlobalRoot, [string]$StateRoot)
    $manifestPath = Join-Path $StateRoot 'manifest.json'
    $manifest = Get-Manifest -ManifestPath $manifestPath -GlobalRoot $GlobalRoot -StateRoot $StateRoot
    if (-not $manifest) { Write-Output 'NOT_INSTALLED'; return }
    if ($manifest.state -eq 'applying') {
        if ($Action -ne 'Restaurar') { throw 'KGH_PENDING_TRANSACTION_REQUIRES_RESTORE' }
        Invoke-RecoverPendingTransaction -GlobalRoot $GlobalRoot -StateRoot $StateRoot
        return
    }
    foreach ($record in $manifest.files | Where-Object state -eq 'installed') {
        $target = Get-TargetPath -Root $GlobalRoot -RelativePath $record.relativePath
        Assert-NoReparsePath $target
        if (-not (Test-Path -LiteralPath $target -PathType Leaf)) { continue }
        if ((Get-FileDigest $target) -ne $record.installedHash) { throw 'KGH_OWNED_FILE_DRIFT_PRESERVED' }
        if ($Action -eq 'Restaurar' -and @($record.backups).Count) {
            $backup = @($record.backups)[-1]
            $backupPath = Get-TargetPath -Root $StateRoot -RelativePath $backup.path
            Assert-NoReparsePath $backupPath
            if (-not (Test-Path -LiteralPath $backupPath -PathType Leaf) -or (Get-FileDigest $backupPath) -ne $backup.hash -or $backup.hash -ne $backup.previousHash) {
                throw 'KGH_BACKUP_HASH_MISMATCH'
            }
            Assert-PrivateStateFile -Path $backupPath
        }
    }
    Initialize-PrivateState -Path $StateRoot
    $lock = Acquire-ManagerLock -StateRoot $StateRoot
    try {
        foreach ($record in $manifest.files) {
            if ($record.state -ne 'installed') { continue }
            $target = Get-TargetPath -Root $GlobalRoot -RelativePath $record.relativePath
            Assert-NoReparsePath $target
            if (-not (Test-Path -LiteralPath $target -PathType Leaf)) { $record.state = 'missing'; continue }
            if ((Get-FileDigest $target) -ne $record.installedHash) { throw 'KGH_OWNED_FILE_DRIFT_PRESERVED' }

            if ($Action -eq 'Restaurar' -and @($record.backups).Count) {
                $backup = @($record.backups)[-1]
                $backupPath = Get-TargetPath -Root $StateRoot -RelativePath $backup.path
                Assert-NoReparsePath $backupPath
                Assert-PrivateStateFile -Path $backupPath
                if ((Get-FileDigest $backupPath) -ne $backup.hash) { throw 'KGH_BACKUP_HASH_MISMATCH' }
                Write-BytesAtomically -Target $target -Bytes ([IO.File]::ReadAllBytes($backupPath)) -Replace $true
                $record.installedHash = $backup.previousHash
                $record.backups = @($record.backups | Where-Object path -ne $backup.path)
            } else {
                Remove-Item -LiteralPath $target -Force
                $record.state = 'removed'
            }
            Save-Manifest -Path $manifestPath -Manifest $manifest
        }

        if ($Action -eq 'Desinstalar') {
            foreach ($directory in @($manifest.createdDirectories | Sort-Object Length -Descending)) {
                if ((Test-Path -LiteralPath $directory -PathType Container) -and
                    -not (Get-ChildItem -LiteralPath $directory -Force | Select-Object -First 1)) {
                    Remove-Item -LiteralPath $directory -Force
                }
            }
            $manifest.state = 'uninstalled'
        } else {
            $manifest.state = 'restored'
        }
        Save-Manifest -Path $manifestPath -Manifest $manifest
        Write-Output "$Action completed for owned files without detected drift."
    } finally {
        $lock.Dispose()
    }
}

try {
    if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) { throw 'KGH_WINDOWS_REQUIRED' }
    if ($Dominio -eq 'Mcp') {
        if (($McpInstallRoot -or $McpStateRoot -or $NativeConfigRoot -or $McpLockRoot -or $McpTemplatePath) -and -not $TestOnly) { throw 'KGH_MCP_CUSTOM_ROOT_TEST_ONLY' }
        if ($McpTestFailurePoint -ne 'None' -and -not $TestOnly) { throw 'KGH_MCP_FAILURE_INJECTION_TEST_ONLY' }
        $repoRoot = Split-Path -Path $PSScriptRoot -Parent
        $templatePath = if ($McpTemplatePath) { [IO.Path]::GetFullPath($McpTemplatePath) } else { Join-Path $repoRoot 'integration\mcp\global-mcp.template.json' }
        $lockRoot = if ($McpLockRoot) { [IO.Path]::GetFullPath($McpLockRoot) } else { Join-Path $repoRoot 'integration\mcp\locks' }
        $localData = if ($env:LOCALAPPDATA) { $env:LOCALAPPDATA } else { Join-Path $HOME 'AppData\Local' }
        $installRoot = if ($McpInstallRoot) { [IO.Path]::GetFullPath($McpInstallRoot) } else { Join-Path $localData 'KiloGlobalHarness\Mcp\tools' }
        $mcpState = if ($McpStateRoot) { [IO.Path]::GetFullPath($McpStateRoot) } else { Join-Path $localData 'KiloGlobalHarness\Mcp\state' }
        $configBase = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path $HOME '.config' }
        $nativeConfig = if ($NativeConfigRoot) { [IO.Path]::GetFullPath($NativeConfigRoot) } else { Join-Path $configBase 'kilo' }
        if ($TestOnly) {
            $tempPrefix = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([char[]]@('\', '/')) + '\'
            foreach ($path in @($installRoot, $mcpState, $nativeConfig)) {
                if (-not [IO.Path]::GetFullPath($path).StartsWith($tempPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_TEST_ROOT_OUTSIDE_TEMP' }
            }
            if ($McpLockRoot -and -not $lockRoot.StartsWith($tempPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_TEST_LOCK_ROOT_OUTSIDE_TEMP' }
            if ($McpTemplatePath -and -not $templatePath.StartsWith($tempPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_TEST_TEMPLATE_OUTSIDE_TEMP' }
        }
        Import-Module (Join-Path $PSScriptRoot 'GlobalMcpAdmin.psm1') -Force
        $result = Invoke-KghMcpAdmin -Accion $Accion -ServerId $Servidor -TemplatePath $templatePath `
            -LockRoot $lockRoot -InstallRoot $installRoot -StateRoot $mcpState -GlobalConfigRoot $nativeConfig `
            -CatalogEvidencePath $CatalogEvidencePath -Offline:$Offline -Confirmar:$Confirmar -TestOnly:$TestOnly -TestFailurePoint $McpTestFailurePoint
        $result | ConvertTo-Json -Depth 20
        exit 0
    }
    if ($Servidor -or $McpInstallRoot -or $McpStateRoot -or $NativeConfigRoot -or $McpLockRoot -or $McpTemplatePath -or $CatalogEvidencePath -or $Offline -or $McpTestFailurePoint -ne 'None') {
        throw 'KGH_MCP_OPTIONS_REQUIRE_DOMAIN'
    }
    if ($Accion -in @('Adquirir', 'Activar', 'Desactivar')) { throw 'KGH_CORE_ACTION_UNSUPPORTED' }
    if (($GlobalRoot -or $StateRoot) -and -not $TestOnly) { throw 'KGH_CUSTOM_ROOT_TEST_ONLY' }
    if ($SourceRoot -and -not $TestOnly) { throw 'KGH_CUSTOM_SOURCE_TEST_ONLY' }
    if ($TestFailAfter -gt 0 -and -not $TestOnly) { throw 'KGH_FAILURE_INJECTION_TEST_ONLY' }
    if ($TestOnly -and $Accion -in @('Instalar', 'Actualizar', 'Restaurar', 'Desinstalar') -and (-not $GlobalRoot -or -not $StateRoot)) {
        throw 'KGH_TEST_MUTATION_REQUIRES_EXPLICIT_ROOTS'
    }
    if ($Accion -in @('Instalar', 'Actualizar', 'Restaurar', 'Desinstalar') -and -not $Confirmar) {
        throw 'Use -Confirmar para cualquier acción que modifique la instalación global.'
    }

    $globalRootResolved = Resolve-GlobalConfigRoot -Override $GlobalRoot
    $stateRootResolved = Resolve-ManagerStateRoot -Override $StateRoot
    if ($SourceRoot) {
        $sourceRootResolved = Get-CanonicalPath $SourceRoot
        $tempPrefix = (Get-CanonicalPath ([IO.Path]::GetTempPath())) + '\'
        if (-not $sourceRootResolved.StartsWith($tempPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_TEST_SOURCE_OUTSIDE_TEMP' }
    } else { $sourceRootResolved = $null }
    $sources = Get-SourceFiles -Root $sourceRootResolved
    $manifestPath = Join-Path $stateRootResolved 'manifest.json'
    $manifest = Get-Manifest -ManifestPath $manifestPath -GlobalRoot $globalRootResolved -StateRoot $stateRootResolved

    if ($manifest -and $manifest.state -eq 'applying') {
        Write-Output ([pscustomobject]@{ status = 'pending-transaction'; files = @($manifest.pendingOperations).Count })
        if ($Accion -eq 'Restaurar') {
            Invoke-RestoreOrUninstall -Action $Accion -GlobalRoot $globalRootResolved -StateRoot $stateRootResolved
            exit 0
        }
        if ($Accion -in @('Instalar', 'Actualizar', 'Desinstalar')) { throw 'KGH_PENDING_TRANSACTION_REQUIRES_RESTORE' }
        exit 4
    }

    if ($Accion -eq 'Verificar') {
        $verifyResult = @(Invoke-Verify -GlobalRoot $globalRootResolved -StateRoot $stateRootResolved -Sources $sources)
        foreach ($item in $verifyResult | Where-Object { $_ -isnot [int] }) { Write-Output $item }
        exit [int]$verifyResult[-1]
    }
    if ($Accion -in @('Restaurar', 'Desinstalar')) {
        Invoke-RestoreOrUninstall -Action $Accion -GlobalRoot $globalRootResolved -StateRoot $stateRootResolved
        exit 0
    }

    $allowUpdates = $Accion -eq 'Actualizar'
    $plan = Get-Plan -Sources $sources -GlobalRoot $globalRootResolved -Manifest $manifest -AllowUpdates $allowUpdates
    $plan | Select-Object status, relativePath, sourceHash
    if ($Accion -in @('Diagnostico', 'Simular')) {
        if (@($plan | Where-Object status -in @('conflict', 'drift', 'update-required')).Count) { exit 3 }
        exit 0
    }
    Invoke-InstallOrUpdate -Action $Accion -Plan $plan -GlobalRoot $globalRootResolved -StateRoot $stateRootResolved -Manifest $manifest -TestFailAfter $TestFailAfter
    exit 0
} catch {
    [Console]::Error.WriteLine(('KGH pilot manager stopped safely: {0}' -f $_.Exception.Message))
    exit 5
}
