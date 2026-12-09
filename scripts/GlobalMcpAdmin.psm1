# Version: 0.8.5 | Fecha: 2026-12-08
# Administra MCP opcionales sin acoplarlos a la instalación del núcleo.
Set-StrictMode -Version Latest

function Get-KghMcpAdminCatalog {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$TemplatePath)

    Assert-KghMcpPath $TemplatePath | Out-Null
    if ((Get-Item -LiteralPath $TemplatePath).Length -gt 1048576) { throw 'KGH_MCP_TEMPLATE_TOO_LARGE' }
    $template = Get-Content -LiteralPath $TemplatePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($template.schemaVersion -ne 1 -or -not $template.nativeMcpEntries -or -not $template.toolManagement -or
        -not $template.roleToolCandidatesUnverifiedCatalog) {
        throw 'KGH_MCP_TEMPLATE_INVALID'
    }
    foreach ($id in $template.nativeMcpEntries.Keys) {
        if ($id -notmatch '^kgh-[a-z0-9-]+$') { throw 'KGH_MCP_SERVER_ID_INVALID' }
        if ($template.nativeMcpEntries[$id].enabled -ne $false) { throw 'KGH_MCP_TEMPLATE_MUST_DEFAULT_DISABLED' }
    }
    foreach ($id in $template.toolManagement.Keys) {
        $management = $template.toolManagement[$id]
        if ($id -notmatch '^kgh-[a-z0-9-]+$' -or $management.kind -notin @('remote', 'npm', 'npm-cli', 'npm-mcp', 'uv', 'portable')) {
            throw 'KGH_MCP_MANAGEMENT_ENTRY_INVALID'
        }
        if ($management.lockDirectory -and $management.lockDirectory -notmatch '^[A-Za-z0-9._-]+$') { throw 'KGH_MCP_LOCK_DIRECTORY_INVALID' }
        $lockFiles = if ($management.ContainsKey('lockFiles')) { @($management.lockFiles) } else { @() }
        foreach ($lockFile in $lockFiles) {
            if ($lockFile -notmatch '^[A-Za-z0-9._-]+$') { throw 'KGH_MCP_LOCK_FILE_INVALID' }
        }
        if ($management.kind -in @('npm', 'npm-cli', 'npm-mcp') -and $management.package -notmatch '^(?:@[A-Za-z0-9._-]+/)?[A-Za-z0-9._-]+$') {
            throw 'KGH_MCP_PACKAGE_NAME_INVALID'
        }
        foreach ($field in @('artifactManifest', 'artifactFile')) {
            if ($management.ContainsKey($field) -and $management[$field] -and $management[$field] -notmatch '^[A-Za-z0-9._-]+$') {
                throw 'KGH_MCP_ARTIFACT_NAME_INVALID'
            }
        }
        if ($id -notin $template.nativeMcpEntries.Keys -and $template.toolManagement[$id].kind -notin @('npm-cli')) {
            throw 'KGH_MCP_MANAGEMENT_ENTRY_MISSING'
        }
    }
    $template
}

function Get-KghMcpDigest {
    param([Parameter(Mandatory)][string]$Path)
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Assert-KghMcpOverlayOwnership {
    param($State, [string]$GlobalConfigRoot)
    if (-not $State.overlayHash) {
        if ($State.overlayPath) { throw 'KGH_MCP_NATIVE_CONFIG_STATE_INVALID' }
        return
    }
    $path = Join-Path $GlobalConfigRoot 'kilo.json'
    if ($State.overlayPath -ine $path) { throw 'KGH_MCP_NATIVE_CONFIG_PATH_DRIFT' }
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
    Assert-KghMcpPath $path | Out-Null
    if ((Get-KghMcpDigest -Path $path) -ne $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
}

function Get-KghMcpTreeHash {
    param(
        [Parameter(Mandatory)][string]$Path,
        [int]$MaxFiles = 20000,
        [long]$MaxBytes = 1073741824,
        [int]$MaxDirectories = 5000
    )
    Assert-KghMcpPath $Path | Out-Null
    $root = [IO.Path]::GetFullPath($Path)
    $pending = [Collections.Generic.Stack[string]]::new()
    $totalFiles = 0
    $totalBytes = [long]0
    $totalDirs = 0
    $pending.Push($root)
    $entries = [Collections.Generic.List[pscustomobject]]::new()
    while ($pending.Count) {
        $directory = $pending.Pop()
        $totalDirs++
        if ($totalDirs -gt $MaxDirectories) { throw 'KGH_MCP_INSTALL_TREE_DIR_LIMIT' }
        foreach ($entry in [IO.Directory]::EnumerateFileSystemEntries($directory)) {
            $item = Get-Item -LiteralPath $entry -Force -ErrorAction Stop
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_MCP_INSTALL_REPARSE_PATH' }
            if ($item.PSIsContainer) { $pending.Push($item.FullName); continue }
            $totalFiles++
            if ($totalFiles -gt $MaxFiles) { throw 'KGH_MCP_INSTALL_TREE_LIMIT' }
            $totalBytes += $item.Length
            if ($totalBytes -gt $MaxBytes) { throw 'KGH_MCP_INSTALL_TREE_BYTES_LIMIT' }
            $relative = [IO.Path]::GetRelativePath($root, $item.FullName).Replace('\', '/')
            $entries.Add([pscustomobject]@{ path = $relative; fullPath = $item.FullName })
        }
    }
    $ordered = @($entries | Sort-Object -Property path -CaseSensitive)
    $sha = [Security.Cryptography.SHA256]::Create()
    $buffer = New-Object byte[] 8192
    try {
        foreach ($file in $ordered) {
            $nameBytes = [Text.Encoding]::UTF8.GetBytes($file.path + "`0")
            [void]$sha.TransformBlock($nameBytes, 0, $nameBytes.Length, $null, 0)
            $digestBytes = [Convert]::FromHexString((Get-KghMcpDigest -Path $file.fullPath))
            [void]$sha.TransformBlock($digestBytes, 0, $digestBytes.Length, $null, 0)
        }
        [void]$sha.TransformFinalBlock($buffer, 0, 0)
        ([BitConverter]::ToString($sha.Hash)).Replace('-', '').ToLowerInvariant()
    } finally { $sha.Dispose() }
}

function Assert-KghMcpPath {
    param([Parameter(Mandatory)][string]$Path)
    $full = [IO.Path]::GetFullPath($Path)
    $current = [IO.Path]::GetPathRoot($full)
    foreach ($part in $full.Substring($current.Length).Split([char[]]@('\', '/'), [StringSplitOptions]::RemoveEmptyEntries)) {
        $current = Join-Path $current $part
        if (Test-Path -LiteralPath $current) {
            $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_MCP_REPARSE_PATH' }
        }
    }
    $full
}

function Assert-KghMcpPrivateRoot {
    param([Parameter(Mandatory)][string]$Path, [switch]$TestOnly)
    Assert-KghMcpPath $Path | Out-Null
    if ($TestOnly) {
        $acl = Get-Acl -LiteralPath $Path -ErrorAction Stop
        $currentSid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
        $ownerSid = ([Security.Principal.NTAccount]::new($acl.Owner)).Translate([Security.Principal.SecurityIdentifier]).Value
        $trusted = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
        if ($ownerSid -ne $currentSid -or -not $acl.AreAccessRulesProtected) { throw 'KGH_MCP_TEST_STATE_ACL_INVALID' }
        foreach ($rule in $acl.GetAccessRules($true, $false, [Security.Principal.SecurityIdentifier])) {
            if ($rule.AccessControlType -eq [Security.AccessControl.AccessControlType]::Allow -and $rule.IdentityReference.Value -notin $trusted) {
                throw 'KGH_MCP_TEST_STATE_ACL_INVALID'
            }
        }
        return
    }
    Import-Module (Join-Path $PSScriptRoot 'GlobalMcpContext.psm1') -Force
    Assert-KghPrivateStateRoot -StateRoot $Path | Out-Null
}

function Initialize-KghMcpPrivateRoot {
    param([Parameter(Mandatory)][string]$Path, [switch]$TestOnly)
    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        [IO.Directory]::CreateDirectory($Path) | Out-Null
        $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User
        $acl = [Security.AccessControl.DirectorySecurity]::new()
        $acl.SetOwner($sid)
        $acl.SetAccessRuleProtection($true, $false)
        foreach ($identity in @($sid, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))) {
            $rule = [Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')
            $acl.AddAccessRule($rule)
        }
        Set-Acl -LiteralPath $Path -AclObject $acl -ErrorAction Stop
    }
    Assert-KghMcpPrivateRoot -Path $Path -TestOnly:$TestOnly
}

function Initialize-KghMcpState {
    param([Parameter(Mandatory)][string]$Path, [switch]$TestOnly)
    Initialize-KghMcpPrivateRoot -Path $Path -TestOnly:$TestOnly
}

function Get-KghMcpState {
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][string]$InstallRoot, [switch]$TestOnly)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        return @{ schemaVersion = 2; installRoot = $InstallRoot; overlayPath = $null; overlayHash = $null; pendingOverlay = $null; runtimeFiles = @{}; servers = @{} }
    }
    Assert-KghMcpPrivateRoot -Path (Split-Path -Path $Path -Parent) -TestOnly:$TestOnly
    Assert-KghMcpPath $Path | Out-Null
    $state = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($state.schemaVersion -notin @(1, 2) -or $state.installRoot -ine $InstallRoot) { throw 'KGH_MCP_STATE_IDENTITY_MISMATCH' }
    if ($state.schemaVersion -eq 1) { $state.schemaVersion = 2 }
    if (-not $state.ContainsKey('runtimeFiles')) { $state.runtimeFiles = @{} }
    if (-not $state.ContainsKey('pendingOverlay')) { $state.pendingOverlay = $null }
    $state
}

function Save-KghMcpState {
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)]$State)
    $json = ConvertTo-Json -InputObject $State -Depth 30
    $temp = "$Path.$([Guid]::NewGuid().ToString('N')).tmp"
    $bytes = [Text.UTF8Encoding]::new($false).GetBytes($json + "`n")
    $stream = [IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($bytes, 0, $bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    if (Test-Path -LiteralPath $Path -PathType Leaf) { [IO.File]::Move($temp, $Path, $true) } else { [IO.File]::Move($temp, $Path) }
}

function Resolve-KghMcpPendingOverlay {
    param($State, [string]$StatePath, [string]$GlobalConfigRoot, $Template, [switch]$TestOnly, [string]$TestFailurePoint)
    if (-not $State.pendingOverlay) { return 'NONE' }
    $pending = $State.pendingOverlay
    $path = Join-Path $GlobalConfigRoot 'kilo.json'
    $failClosed = $pending.ContainsKey('failClosed') -and [bool]$pending['failClosed']
    $targetTempPath = $null
    $targetTempValid = $false
    if (($pending.targetOverlayPath -and $pending.targetOverlayPath -ine $path) -or
        ($pending.previousOverlayPath -and $pending.previousOverlayPath -ine $path)) { throw 'KGH_MCP_PENDING_OVERLAY_PATH_DRIFT' }
    if ($pending.ContainsKey('targetTempPath') -and $pending.targetTempPath) {
        try {
            $candidateTempPath = [IO.Path]::GetFullPath($pending.targetTempPath)
            $tempName = [IO.Path]::GetFileName($candidateTempPath)
            if ([IO.Path]::GetDirectoryName($candidateTempPath) -ine [IO.Path]::GetFullPath($GlobalConfigRoot) -or
                $tempName -notmatch '^kilo\.json\.[0-9a-f]{32}\.tmp$') { throw 'KGH_MCP_PENDING_OVERLAY_PATH_DRIFT' }
            Assert-KghMcpPath $candidateTempPath | Out-Null
            $targetTempPath = $candidateTempPath
            $targetTempValid = $pending.targetOverlayHash -and (Test-Path -LiteralPath $targetTempPath -PathType Leaf) -and
                (Get-KghMcpDigest -Path $targetTempPath) -eq $pending.targetOverlayHash
        } catch { $targetTempValid = $false }
    }
    $exists = Test-Path -LiteralPath $path -PathType Leaf
    $currentHash = $null
    if ($exists) {
        Assert-KghMcpPath $path | Out-Null
        $currentHash = Get-KghMcpDigest -Path $path
    }

    $targetMatches = if ($pending.targetOverlayHash) { $exists -and $currentHash -eq $pending.targetOverlayHash } else { -not $exists }
    if ($targetMatches) {
        $State.overlayHash = $pending.targetOverlayHash
        $State.overlayPath = $pending.targetOverlayPath
        $State.pendingOverlay = $null
        Save-KghMcpState -Path $StatePath -State $State
        return 'COMMITTED'
    }

    $previousMatches = if ($pending.previousOverlayHash) { $exists -and $currentHash -eq $pending.previousOverlayHash } else { -not $exists }
    if ($previousMatches) {
        if ($failClosed) {
            if ($pending.targetOverlayHash) {
                if (-not $targetTempValid) {
                    if (-not $Template -or -not $State.servers.ContainsKey($pending.serverId)) { throw 'KGH_MCP_PENDING_OVERLAY_TARGET_MISSING' }
                    $rebuildPreviousRecord = ConvertTo-Json -InputObject $State.servers[$pending.serverId] -Depth 30 | ConvertFrom-Json -AsHashtable
                    $State.pendingOverlay = $null
                    $null = Write-KghMcpOverlay -State $State -StatePath $StatePath -ServerId $pending.serverId -PreviousRecord $rebuildPreviousRecord `
                        -GlobalConfigRoot $GlobalConfigRoot -Template $Template -TestOnly:$TestOnly -TestFailurePoint 'None' -FailClosed
                    return 'REBUILT_FAIL_CLOSED'
                }
                if ($exists -and (Get-KghMcpDigest -Path $path) -ne $pending.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                if ($exists) { [IO.File]::Move($targetTempPath, $path, $true) } else { [IO.File]::Move($targetTempPath, $path) }
                Assert-KghMcpPath $path | Out-Null
                if ((Get-KghMcpDigest -Path $path) -ne $pending.targetOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_WRITE_MISMATCH' }
            } elseif ($exists) {
                if ((Get-KghMcpDigest -Path $path) -ne $pending.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                [IO.File]::Delete($path)
            }
            $State.overlayHash = $pending.targetOverlayHash
            $State.overlayPath = $pending.targetOverlayPath
            $State.pendingOverlay = $null
            if ($State.servers.ContainsKey($pending.serverId)) {
                $State.servers[$pending.serverId].Remove('revocationStatus')
                $State.servers[$pending.serverId].Remove('revocationFailure')
            }
            Save-KghMcpState -Path $StatePath -State $State
            return 'COMMITTED_FAIL_CLOSED'
        }
        if ($pending.previousServerExists) { $State.servers[$pending.serverId] = $pending.previousServer }
        else { $State.servers.Remove($pending.serverId) }
        $State.overlayHash = $pending.previousOverlayHash
        $State.overlayPath = $pending.previousOverlayPath
        $State.pendingOverlay = $null
        Save-KghMcpState -Path $StatePath -State $State
        if ($targetTempValid) { [IO.File]::Delete($targetTempPath) }
        if ($TestOnly -and $TestFailurePoint -eq 'AfterOverlayRollback') { throw 'KGH_TEST_FAIL_AFTER_OVERLAY_ROLLBACK' }
        return 'ROLLED_BACK'
    }
    throw 'KGH_MCP_PENDING_OVERLAY_DRIFT'
}

function Get-KghMcpToolStatus {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$TemplatePath,
        [Parameter(Mandatory)][string]$LockRoot,
        [Parameter(Mandatory)][string]$InstallRoot,
        [Parameter(Mandatory)][string]$StateRoot,
        [string]$GlobalConfigRoot,
        [switch]$TestOnly
    )

    $template = Get-KghMcpAdminCatalog -TemplatePath $TemplatePath
    $statePath = Join-Path $StateRoot 'mcp-tools.json'
    $state = if (Test-Path -LiteralPath $statePath -PathType Leaf) { Get-KghMcpState -Path $statePath -InstallRoot $InstallRoot -TestOnly:$TestOnly } else { $null }
    foreach ($id in $template.toolManagement.Keys) {
        $entry = $template.nativeMcpEntries[$id]
        $management = $template.toolManagement[$id]
        $lockPath = if ($management.lockDirectory) { Join-Path $LockRoot $management.lockDirectory } else { $null }
        $record = if ($state -and $state.servers.ContainsKey($id)) { $state.servers[$id] } else { $null }
        $installed = $false
        if ($record -and ($record.Keys -contains 'installedPath') -and (Test-Path -LiteralPath $record.installedPath -PathType Container)) {
            try { Assert-KghMcpPath $record.installedPath | Out-Null; $installed = $true } catch { $installed = $false }
        }
        $overlayStatus = 'NOT_MANAGED'
        if ($state -and $state.pendingOverlay) { $overlayStatus = 'PENDING_TRANSACTION' }
        elseif ($state -and $state.overlayHash) {
            $overlayStatus = 'NOT_CHECKED'
            if ($GlobalConfigRoot) {
                $overlayPath = Join-Path $GlobalConfigRoot 'kilo.json'
                if ($state.overlayPath -ine $overlayPath) { $overlayStatus = 'PATH_DRIFT' }
                elseif (-not (Test-Path -LiteralPath $overlayPath -PathType Leaf)) { $overlayStatus = 'MISSING' }
                else {
                    try {
                        Assert-KghMcpPath $overlayPath | Out-Null
                        if ((Get-KghMcpDigest -Path $overlayPath) -eq $state.overlayHash) { $overlayStatus = 'CONSISTENT' }
                        else { $overlayStatus = 'DRIFT' }
                    } catch { $overlayStatus = 'UNSAFE_PATH' }
                }
            }
        }
        [pscustomobject]@{
            id = $id
            kind = $management.kind
            version = $management.version
            defaultEnabled = [bool]($entry -and $entry.enabled -eq $true)
            runtimeReady = ($management.runtimeReady -eq $true)
            supplyChainStatus = $management.supplyChainStatus
            lockAvailable = [bool]($lockPath -and (Test-Path -LiteralPath $lockPath -PathType Container))
            installed = $installed
            active = [bool]($record -and $record.active -eq $true)
            activeVersion = if ($record -and ($record.Keys -contains 'activeVersion')) { $record.activeVersion } else { $null }
            softwareStatus = if ($record -and ($management.kind -in @('npm', 'npm-cli', 'npm-mcp', 'uv')) -and (-not $record.ContainsKey('treeHash') -or -not $record['treeHash'])) { 'REINSTALL_REQUIRED' } elseif ($record -and ($record.Keys -contains 'softwareStatus')) { $record.softwareStatus } else { 'NOT_VERIFIED' }
            catalog = if ($record -and $record.catalogStatus) { $record.catalogStatus } else { 'NOT_VERIFIED' }
            revocationStatus = if ($record -and $record.ContainsKey('revocationStatus')) { $record.revocationStatus } else { 'NONE' }
            overlay = $overlayStatus
        }
    }
}

function Get-KghMcpLockHash {
    param([Parameter(Mandatory)][string]$LockDirectory, [Parameter(Mandatory)][string[]]$LockFiles)
    Assert-KghMcpPath $LockDirectory | Out-Null
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        foreach ($name in $LockFiles) {
            $path = Join-Path $LockDirectory $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_LOCK_MISSING' }
            Assert-KghMcpPath $path | Out-Null
            $bytes = [IO.File]::ReadAllBytes($path)
            $nameBytes = [Text.Encoding]::UTF8.GetBytes($name + "`0")
            [void]$sha.TransformBlock($nameBytes, 0, $nameBytes.Length, $null, 0)
            [void]$sha.TransformBlock($bytes, 0, $bytes.Length, $null, 0)
        }
        [void]$sha.TransformFinalBlock([byte[]]::new(0), 0, 0)
        ([BitConverter]::ToString($sha.Hash)).Replace('-', '').ToLowerInvariant()
    } finally { $sha.Dispose() }
}

function Get-KghMcpNpmToolchain {
    $nodes = @(Get-Command node.exe -CommandType Application -All -ErrorAction SilentlyContinue)
    if ($nodes.Count -ne 1) { throw 'KGH_MCP_NODE_AMBIGUOUS_OR_MISSING' }
    $nodePath = $nodes[0].Source
    Assert-KghMcpPath $nodePath | Out-Null
    $npmPath = Join-Path (Split-Path -Path $nodePath -Parent) 'npm.cmd'
    if (-not (Test-Path -LiteralPath $npmPath -PathType Leaf)) { throw 'KGH_MCP_NPM_SIBLING_NOT_FOUND' }
    Assert-KghMcpPath $npmPath | Out-Null
    $npm = Get-Command -Name $npmPath -CommandType Application -ErrorAction Stop
    [pscustomobject]@{ nodePath = $nodePath; npmPath = $npm.Source }
}

function Get-KghMcpNpmEntryPoint {
    param([string]$PackageRoot)
    Assert-KghMcpPath $PackageRoot | Out-Null
    $manifest = Join-Path $PackageRoot 'package.json'
    Assert-KghMcpPath $manifest | Out-Null
    $packageJson = Get-Content -LiteralPath $manifest -Raw -Encoding UTF8 | ConvertFrom-Json
    $bin = $packageJson.bin
    if ($bin -is [string]) { $relative = $bin }
    else {
        $bins = @($bin.PSObject.Properties)
        if ($bins.Count -ne 1) { throw 'KGH_MCP_PACKAGE_ENTRYPOINT_AMBIGUOUS' }
        $relative = $bins[0].Value
    }
    $fullPath = [IO.Path]::GetFullPath((Join-Path $PackageRoot $relative))
    $prefix = [IO.Path]::GetFullPath($PackageRoot).TrimEnd([char[]]@('\', '/')) + '\'
    if (-not $fullPath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
        throw 'KGH_MCP_PACKAGE_ENTRYPOINT_INVALID'
    }
    Assert-KghMcpPath $fullPath | Out-Null
    [pscustomobject]@{ fullPath = $fullPath; relativePath = [IO.Path]::GetRelativePath($PackageRoot, $fullPath).Replace('\', '/') }
}

function Invoke-KghNpmAcquire {
    param($Management, [string]$LockRoot, [string]$InstallRoot, [string]$ServerId, [switch]$Offline)
    if ($Management.supplyChainStatus -ne 'PASS' -or $Management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
    $source = Join-Path $LockRoot $Management.lockDirectory
    Assert-KghMcpPath $source | Out-Null
    $packageManifestPath = Join-Path $source 'package.json'
    $packageLockPath = Join-Path $source 'package-lock.json'
    if (-not (Test-Path -LiteralPath $packageLockPath -PathType Leaf)) { throw 'KGH_MCP_LOCK_MISSING' }
    Assert-KghMcpPath $packageManifestPath | Out-Null
    Assert-KghMcpPath $packageLockPath | Out-Null
    $packageManifest = Get-Content -LiteralPath $packageManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $lock = Get-Content -LiteralPath $packageLockPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    $rootPackage = $lock.packages['']
    if (-not $rootPackage.dependencies.ContainsKey($Management.package) -or
        $rootPackage.dependencies[$Management.package] -ne $Management.version -or
        $packageManifest.dependencies[$Management.package] -ne $Management.version) { throw 'KGH_MCP_LOCK_VERSION_MISMATCH' }
    foreach ($package in $lock.packages.GetEnumerator()) {
        if ($package.Key -eq '') { continue }
        if ($package.Value.link -eq $true -or -not $package.Value.resolved) { throw 'KGH_MCP_LOCK_SOURCE_MISSING' }
        if ($package.Value.resolved -notmatch '^https://registry\.npmjs\.org/') { throw 'KGH_MCP_LOCK_SOURCE_UNTRUSTED' }
        if (-not $package.Value.integrity) { throw 'KGH_MCP_LOCK_INTEGRITY_MISSING' }
        if ($package.Value.hasInstallScript -eq $true) { throw 'KGH_MCP_INSTALL_SCRIPT_REVIEW_REQUIRED' }
    }

    $hash = Get-KghMcpLockHash -LockDirectory $source -LockFiles @($Management.lockFiles)
    $stagingRoot = Join-Path $InstallRoot '.staging'
    [IO.Directory]::CreateDirectory($stagingRoot) | Out-Null
    $staging = Join-Path $stagingRoot ("{0}-{1}-{2}" -f $ServerId, $Management.version, $hash.Substring(0, 12))
    if (Test-Path -LiteralPath $staging) { throw 'KGH_MCP_ACQUISITION_ALREADY_EXISTS' }
    [IO.Directory]::CreateDirectory($staging) | Out-Null
    try {
        Copy-Item -LiteralPath (Join-Path $source 'package.json') -Destination $staging -ErrorAction Stop
        Copy-Item -LiteralPath (Join-Path $source 'package-lock.json') -Destination $staging -ErrorAction Stop
        $toolchain = Get-KghMcpNpmToolchain
        $npmConfigRoot = Join-Path $InstallRoot ('.npm-config-' + [Guid]::NewGuid().ToString('N'))
        [IO.Directory]::CreateDirectory($npmConfigRoot) | Out-Null
        $userConfig = Join-Path $npmConfigRoot 'user.npmrc'
        $globalConfig = Join-Path $npmConfigRoot 'global.npmrc'
        $priorUserConfig = [Environment]::GetEnvironmentVariable('NPM_CONFIG_USERCONFIG', 'Process')
        $priorGlobalConfig = [Environment]::GetEnvironmentVariable('NPM_CONFIG_GLOBALCONFIG', 'Process')
        $arguments = @('ci', '--ignore-scripts', '--no-audit', '--no-fund', '--registry=https://registry.npmjs.org',
            '--userconfig', $userConfig, '--globalconfig', $globalConfig)
        if ($Offline) { $arguments += '--offline' }
        $arguments += @('--cache', (Join-Path $InstallRoot '.npm-cache'))
        $locationPushed = $false
        try {
            [Environment]::SetEnvironmentVariable('NPM_CONFIG_USERCONFIG', $userConfig, 'Process')
            [Environment]::SetEnvironmentVariable('NPM_CONFIG_GLOBALCONFIG', $globalConfig, 'Process')
            Push-Location -LiteralPath $staging
            $locationPushed = $true
            $nodeVersion = (& $toolchain.nodePath --version | Select-Object -Last 1).Trim()
            if ($LASTEXITCODE -ne 0 -or $nodeVersion -notmatch '^v\d+\.\d+\.\d+$') { throw 'KGH_MCP_NODE_EXECUTION_FAILED' }
            $npmVersion = (& $toolchain.npmPath --version --userconfig $userConfig --globalconfig $globalConfig | Select-Object -Last 1).Trim()
            if ($LASTEXITCODE -ne 0 -or $npmVersion -notmatch '^\d+\.\d+\.\d+$') { throw 'KGH_MCP_NPM_EXECUTION_FAILED' }
            $null = @(& $toolchain.npmPath @arguments 2>&1)
            if ($LASTEXITCODE -ne 0) { throw 'KGH_MCP_NPM_ACQUIRE_FAILED' }
        } finally {
            if ($locationPushed) { Pop-Location }
            [Environment]::SetEnvironmentVariable('NPM_CONFIG_USERCONFIG', $priorUserConfig, 'Process')
            [Environment]::SetEnvironmentVariable('NPM_CONFIG_GLOBALCONFIG', $priorGlobalConfig, 'Process')
            if (Test-Path -LiteralPath $npmConfigRoot) { Remove-Item -LiteralPath $npmConfigRoot -Recurse -Force }
        }
        $installedPackage = Join-Path (Join-Path $staging 'node_modules') $Management.package
        $packageJsonPath = Join-Path $installedPackage 'package.json'
        Assert-KghMcpPath $installedPackage | Out-Null
        Assert-KghMcpPath $packageJsonPath | Out-Null
        $packageJson = Get-Content -LiteralPath $packageJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($packageJson.version -ne $Management.version) { throw 'KGH_MCP_INSTALLED_VERSION_MISMATCH' }
        $entry = Get-KghMcpNpmEntryPoint -PackageRoot $installedPackage
        $relativeExecutable = Join-Path (Join-Path 'node_modules' $Management.package) $entry.relativePath
        $relativeExecutable = $relativeExecutable.Replace('\', '/')
        $treeHash = Get-KghMcpTreeHash -Path (Join-Path $staging 'node_modules')
        $marker = @{
            serverId = $ServerId
            version = $Management.version
            lockHash = $hash
            treeHash = $treeHash
            executable = $relativeExecutable
            executableSha256 = Get-KghMcpDigest -Path $entry.fullPath
            nodePath = $toolchain.nodePath
            nodeVersion = $nodeVersion
            nodeSha256 = Get-KghMcpDigest -Path $toolchain.nodePath
            npmVersion = $npmVersion
        }
        [IO.File]::WriteAllText((Join-Path $staging '.kgh-acquired.json'), (ConvertTo-Json -Compress $marker), [Text.UTF8Encoding]::new($false))
        [pscustomobject]@{ status = 'ACQUIRED'; serverId = $ServerId; version = $Management.version; lockHash = $hash; stagingPath = $staging }
    } catch {
        if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
        throw
    }
}

function Invoke-KghUvAcquire {
    param($Management, [string]$LockRoot, [string]$InstallRoot, [string]$ServerId, [switch]$Offline)
    if ($Management.supplyChainStatus -ne 'PASS' -or $Management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
    $source = Join-Path $LockRoot $Management.lockDirectory
    $hash = Get-KghMcpLockHash -LockDirectory $source -LockFiles @($Management.lockFiles)
    $lockText = Get-Content -LiteralPath (Join-Path $source 'uv.lock') -Raw -Encoding UTF8
    foreach ($match in [regex]::Matches($lockText, 'https://([^/"\s]+)')) {
        if ($match.Groups[1].Value -notin @('github.com', 'files.pythonhosted.org', 'pypi.org')) { throw 'KGH_MCP_LOCK_SOURCE_UNTRUSTED' }
    }
    $uv = Get-Command uv -CommandType Application -ErrorAction Stop
    $versionOutput = & $uv.Source --version
    if ($LASTEXITCODE -ne 0 -or [regex]::Match(($versionOutput -join ' '), '\d+\.\d+\.\d+').Value -ne $Management.uvVersion) {
        throw 'KGH_MCP_UV_VERSION_MISMATCH'
    }

    $stagingRoot = Join-Path $InstallRoot '.staging'
    [IO.Directory]::CreateDirectory($stagingRoot) | Out-Null
    $staging = Join-Path $stagingRoot ("{0}-{1}-{2}" -f $ServerId, $Management.version, $hash.Substring(0, 12))
    if (Test-Path -LiteralPath $staging) { throw 'KGH_MCP_ACQUISITION_ALREADY_EXISTS' }
    [IO.Directory]::CreateDirectory($staging) | Out-Null
    $envNames = @('UV_NO_CONFIG', 'UV_CACHE_DIR', 'UV_PYTHON_DOWNLOADS', 'UV_OFFLINE', 'UV_KEYRING_PROVIDER', 'GIT_TERMINAL_PROMPT', 'GIT_CONFIG_GLOBAL', 'GIT_CONFIG_NOSYSTEM')
    $priorEnv = @{}
    foreach ($name in $envNames) { $priorEnv[$name] = [Environment]::GetEnvironmentVariable($name, 'Process') }
    try {
        foreach ($name in $Management.lockFiles) { Copy-Item -LiteralPath (Join-Path $source $name) -Destination $staging -ErrorAction Stop }
        $env:UV_NO_CONFIG = '1'
        $env:UV_CACHE_DIR = Join-Path $InstallRoot '.uv-cache'
        $env:UV_PYTHON_DOWNLOADS = 'never'
        $env:UV_KEYRING_PROVIDER = 'disabled'
        $env:GIT_TERMINAL_PROMPT = '0'
        $env:GIT_CONFIG_GLOBAL = Join-Path $staging '.kgh-empty-gitconfig'
        $env:GIT_CONFIG_NOSYSTEM = '1'
        if ($Offline) { $env:UV_OFFLINE = '1' } else { Remove-Item Env:UV_OFFLINE -ErrorAction SilentlyContinue }
        $arguments = @('sync', '--locked', '--no-install-project', '--default-index', 'https://pypi.org/simple')
        if ($Offline) { $arguments += '--offline' }
        Push-Location -LiteralPath $staging
        try { $null = @(& $uv.Source @arguments 2>&1); if ($LASTEXITCODE -ne 0) { throw 'KGH_MCP_UV_ACQUIRE_FAILED' } }
        finally { Pop-Location }
        $afterHash = Get-KghMcpLockHash -LockDirectory $staging -LockFiles @($Management.lockFiles)
        if ($afterHash -ne $hash) { throw 'KGH_MCP_LOCK_CHANGED_DURING_ACQUIRE' }
        $python = Join-Path $staging '.venv\Scripts\python.exe'
        $serena = Join-Path $staging '.venv\Scripts\serena.exe'
        if (-not (Test-Path -LiteralPath $python -PathType Leaf) -or -not (Test-Path -LiteralPath $serena -PathType Leaf)) {
            throw 'KGH_MCP_UV_RUNTIME_MISSING'
        }
        $pythonVersion = (& $python -c 'import platform; print(platform.python_version())' | Select-Object -Last 1).Trim()
        if ($LASTEXITCODE -ne 0 -or $pythonVersion -ne $Management.pythonVersion) { throw 'KGH_MCP_PYTHON_VERSION_MISMATCH' }
        $marker = @{ serverId = $ServerId; version = $Management.version; lockHash = $hash; executable = '.venv/Scripts/serena.exe'; executableSha256 = Get-KghMcpDigest -Path $serena }
        $marker.treeHash = Get-KghMcpTreeHash -Path (Join-Path $staging '.venv')
        [IO.File]::WriteAllText((Join-Path $staging '.kgh-acquired.json'), (ConvertTo-Json -Compress $marker), [Text.UTF8Encoding]::new($false))
        [pscustomobject]@{ status = 'ACQUIRED'; serverId = $ServerId; version = $Management.version; lockHash = $hash; stagingPath = $staging }
    } catch {
        if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
        throw
    } finally {
        foreach ($name in $envNames) {
            if ($null -eq $priorEnv[$name]) { Remove-Item "Env:$name" -ErrorAction SilentlyContinue }
            else { [Environment]::SetEnvironmentVariable($name, $priorEnv[$name], 'Process') }
        }
    }
}

function Get-KghPortableBundleHash {
    param([string]$Directory, $Descriptor)
    $files = @($Descriptor.artifactFile, $Descriptor.manifestFile) + @($Descriptor.licenseFiles)
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        foreach ($name in $files | Sort-Object -Unique) {
            if ($name -notmatch '^[A-Za-z0-9._-]+$') { throw 'KGH_MCP_ARTIFACT_PATH_INVALID' }
            $path = Join-Path $Directory $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_ARTIFACT_FILE_MISSING' }
            Assert-KghMcpPath $path | Out-Null
            $prefix = [Text.Encoding]::UTF8.GetBytes($name + "`0")
            $digest = [Convert]::FromHexString((Get-KghMcpDigest -Path $path))
            [void]$sha.TransformBlock($prefix, 0, $prefix.Length, $null, 0)
            [void]$sha.TransformBlock($digest, 0, $digest.Length, $null, 0)
        }
        [void]$sha.TransformFinalBlock([byte[]]::new(0), 0, 0)
        $result = ([BitConverter]::ToString($sha.Hash)).Replace('-', '').ToLowerInvariant()
        $result
    } finally { $sha.Dispose() }
}

function Invoke-KghPortableAcquire {
    param($Management, [string]$LockRoot, [string]$InstallRoot, [string]$ServerId)
    if ($Management.supplyChainStatus -ne 'PASS' -or $Management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
    if (-not $Management.artifactSha256 -or $Management.artifactSha256 -notmatch '^[0-9a-fA-F]{64}$') { throw 'KGH_MCP_ARTIFACT_DIGEST_REQUIRED' }
    $source = Join-Path $LockRoot $Management.lockDirectory
    Assert-KghMcpPath $source | Out-Null
    $manifestPath = Join-Path $source $Management.artifactManifest
    Assert-KghMcpPath $manifestPath | Out-Null
    $descriptor = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($descriptor.schemaVersion -ne 1 -or $descriptor.serverId -ne $ServerId -or $descriptor.package -ne $Management.package -or
        $descriptor.version -ne $Management.version -or $descriptor.artifactFile -ne $Management.artifactFile -or
        $descriptor.sha256 -ine $Management.artifactSha256 -or @($descriptor.licenseFiles).Count -eq 0) { throw 'KGH_MCP_ARTIFACT_MANIFEST_INVALID' }
    $sourceUri = [Uri]$descriptor.sourceUrl
    if ($sourceUri.Scheme -ne 'https' -or $sourceUri.Host -ne $Management.sourceHost -or $sourceUri.UserInfo -or $sourceUri.Query) {
        throw 'KGH_MCP_ARTIFACT_SOURCE_INVALID'
    }
    $descriptor | Add-Member -NotePropertyName manifestFile -NotePropertyValue $Management.artifactManifest -Force
    if ((Get-KghMcpDigest -Path (Join-Path $source $Management.artifactFile)) -ine $Management.artifactSha256) {
        throw 'KGH_MCP_ARTIFACT_DIGEST_MISMATCH'
    }
    $hash = Get-KghPortableBundleHash -Directory $source -Descriptor $descriptor
    $stageRoot = Join-Path $InstallRoot '.staging'
    [IO.Directory]::CreateDirectory($stageRoot) | Out-Null
    $staging = Join-Path $stageRoot ("{0}-{1}-{2}" -f $ServerId, $Management.version, $hash.Substring(0, 12))
    if (Test-Path -LiteralPath $staging) { throw 'KGH_MCP_ACQUISITION_ALREADY_EXISTS' }
    [IO.Directory]::CreateDirectory($staging) | Out-Null
    try {
        foreach ($name in @($Management.artifactManifest, $Management.artifactFile) + @($descriptor.licenseFiles)) {
            Copy-Item -LiteralPath (Join-Path $source $name) -Destination $staging -ErrorAction Stop
        }
        if ((Get-KghPortableBundleHash -Directory $staging -Descriptor $descriptor) -ne $hash) { throw 'KGH_MCP_ACQUIRED_ARTIFACT_DRIFT' }
        $marker = @{ serverId = $ServerId; version = $Management.version; lockHash = $hash; executable = $Management.artifactFile; executableSha256 = $Management.artifactSha256 }
        [IO.File]::WriteAllText((Join-Path $staging '.kgh-acquired.json'), (ConvertTo-Json -Compress $marker), [Text.UTF8Encoding]::new($false))
        [pscustomobject]@{ status = 'ACQUIRED'; serverId = $ServerId; version = $Management.version; lockHash = $hash; stagingPath = $staging }
    } catch {
        if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
        throw
    }
}

function Get-KghMcpCatalogLockHash {
    param($Management, [string]$LockRoot)
    $source = Join-Path $LockRoot $Management.lockDirectory
    if ($Management.kind -eq 'portable') {
        Assert-KghMcpPath $source | Out-Null
        $manifestPath = Join-Path $source $Management.artifactManifest
        Assert-KghMcpPath $manifestPath | Out-Null
        $descriptor = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        $descriptor | Add-Member -NotePropertyName manifestFile -NotePropertyValue $Management.artifactManifest -Force
        return Get-KghPortableBundleHash -Directory $source -Descriptor $descriptor
    }
    Get-KghMcpLockHash -LockDirectory $source -LockFiles @($Management.lockFiles)
}

function Test-KghMcpInstalledRecord {
    param($Management, $Record, [string]$ServerId, [string]$InstallRoot)
    if ($Management.kind -in @('npm', 'npm-cli', 'npm-mcp', 'uv') -and (-not $Record.ContainsKey('treeHash') -or -not $Record['treeHash'])) { throw 'KGH_MCP_REINSTALL_REQUIRED' }
    $installedPath = [IO.Path]::GetFullPath($Record.installedPath)
    $expectedRoot = [IO.Path]::GetFullPath((Join-Path (Join-Path $InstallRoot 'packages') $ServerId)).TrimEnd([char[]]@('\', '/')) + '\'
    if (-not $installedPath.StartsWith($expectedRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_INSTALLED_PATH_INVALID' }
    Assert-KghMcpPath $installedPath | Out-Null
    $markerPath = Join-Path $installedPath '.kgh-acquired.json'
    Assert-KghMcpPath $markerPath | Out-Null
    $marker = Get-Content -LiteralPath $markerPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($marker.serverId -ne $ServerId -or $marker.version -ne $Record.version -or $marker.lockHash -ne $Record.lockHash) {
        throw 'KGH_MCP_INSTALLED_MARKER_INVALID'
    }

    if ($Management.kind -in @('npm', 'npm-cli', 'npm-mcp')) {
        $lockHash = Get-KghMcpLockHash -LockDirectory $installedPath -LockFiles @($Management.lockFiles)
        $nodeModules = Join-Path $installedPath 'node_modules'
        $treeHash = Get-KghMcpTreeHash -Path $nodeModules
        $packageRoot = Join-Path $nodeModules $Management.package
        Assert-KghMcpPath $packageRoot | Out-Null
        $packageJsonPath = Join-Path $packageRoot 'package.json'
        Assert-KghMcpPath $packageJsonPath | Out-Null
        $packageJson = Get-Content -LiteralPath $packageJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($packageJson.version -ne $Record.version -or $lockHash -ne $Record.lockHash -or
            $treeHash -ne $Record.treeHash -or $marker.treeHash -ne $Record.treeHash) { throw 'KGH_MCP_INSTALLED_ARTIFACT_DRIFT' }
        if ($marker.executable) {
            $executable = [IO.Path]::GetFullPath((Join-Path $installedPath $marker.executable.Replace('/', '\')))
            if ($Record.executablePath -ine $executable -or -not (Test-Path -LiteralPath $executable -PathType Leaf)) { throw 'KGH_MCP_INSTALLED_EXECUTABLE_DRIFT' }
            Assert-KghMcpPath $executable | Out-Null
            if ((Get-KghMcpDigest -Path $executable) -ne $Record.executableSha256 -or $marker.executableSha256 -ne $Record.executableSha256) {
                throw 'KGH_MCP_INSTALLED_EXECUTABLE_DRIFT'
            }
        }
        if ($marker.nodePath -ne $Record.nodePath -or $marker.nodeVersion -ne $Record.nodeVersion -or $marker.nodeSha256 -ne $Record.nodeSha256) {
            throw 'KGH_MCP_NODE_RUNTIME_DRIFT'
        }
        Assert-KghMcpPath $Record.nodePath | Out-Null
        $nodeVersion = (& $Record.nodePath --version | Select-Object -Last 1).Trim()
        if ($LASTEXITCODE -ne 0 -or $nodeVersion -ne $Record.nodeVersion -or (Get-KghMcpDigest -Path $Record.nodePath) -ne $Record.nodeSha256) {
            throw 'KGH_MCP_NODE_RUNTIME_DRIFT'
        }
        return [pscustomobject]@{ status = 'PASS'; version = $Record.version; lockHash = $Record.lockHash; treeHash = $treeHash; nodeVersion = $Record.nodeVersion; nodeSha256 = $Record.nodeSha256; npmVersion = $Record.npmVersion }
    }

    if ($Management.kind -eq 'uv') {
        $lockHash = Get-KghMcpLockHash -LockDirectory $installedPath -LockFiles @($Management.lockFiles)
        $venv = Join-Path $installedPath '.venv'
        $treeHash = Get-KghMcpTreeHash -Path $venv
        $python = Join-Path $venv 'Scripts\python.exe'
        $executable = Join-Path $venv 'Scripts\serena.exe'
        $normalizedName = $Management.package -replace '[^A-Za-z0-9]+', '_'
        $metadataPath = Join-Path $venv ("Lib\site-packages\{0}-{1}.dist-info\METADATA" -f $normalizedName, $Record.version)
        if ($Record.executablePath -ine $executable -or -not (Test-Path -LiteralPath $python -PathType Leaf) -or
            -not (Test-Path -LiteralPath $metadataPath -PathType Leaf) -or -not (Test-Path -LiteralPath $executable -PathType Leaf)) {
            throw 'KGH_MCP_UV_RUNTIME_MISSING'
        }
        foreach ($path in @($python, $metadataPath, $executable)) { Assert-KghMcpPath $path | Out-Null }
        $pythonVersion = (& $python --version | Select-Object -Last 1) -replace '^Python\s+', ''
        $metadata = Get-Content -LiteralPath $metadataPath -Raw -Encoding UTF8
        if ($LASTEXITCODE -ne 0 -or $pythonVersion -ne $Management.pythonVersion -or
            $metadata -notmatch ('(?m)^Version: ' + [regex]::Escape($Record.version) + '$') -or
            $lockHash -ne $Record.lockHash -or $treeHash -ne $Record.treeHash -or $marker.treeHash -ne $Record.treeHash -or
            (Get-KghMcpDigest -Path $executable) -ne $Record.executableSha256 -or $marker.executableSha256 -ne $Record.executableSha256) {
            throw 'KGH_MCP_INSTALLED_ARTIFACT_DRIFT'
        }
        return [pscustomobject]@{ status = 'PASS'; version = $Record.version; lockHash = $Record.lockHash; treeHash = $treeHash; pythonVersion = $pythonVersion; pythonSha256 = Get-KghMcpDigest -Path $python }
    }

    if ($Management.kind -eq 'portable') {
        $manifestPath = Join-Path $installedPath $Management.artifactManifest
        Assert-KghMcpPath $manifestPath | Out-Null
        $descriptor = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
        $descriptor | Add-Member -NotePropertyName manifestFile -NotePropertyValue $Management.artifactManifest -Force
        $bundleHash = Get-KghPortableBundleHash -Directory $installedPath -Descriptor $descriptor
        $executable = [IO.Path]::GetFullPath((Join-Path $installedPath $Management.artifactFile))
        Assert-KghMcpPath $executable | Out-Null
        if ($descriptor.serverId -ne $ServerId -or $descriptor.version -ne $Record.version -or
            $Record.executablePath -ine $executable -or $bundleHash -ne $Record.lockHash -or $marker.lockHash -ne $Record.lockHash -or
            (Get-KghMcpDigest -Path $executable) -ne $Record.executableSha256 -or $marker.executableSha256 -ne $Record.executableSha256) {
            throw 'KGH_MCP_INSTALLED_ARTIFACT_DRIFT'
        }
        return [pscustomobject]@{ status = 'PASS'; version = $Record.version; lockHash = $Record.lockHash; treeHash = $Record.lockHash }
    }
    throw 'KGH_MCP_VERIFICATION_ADAPTER_UNAVAILABLE'
}

function Install-KghMcpRuntimeScripts {
    param([string]$InstallRoot, $State)
    $names = @('GlobalMcpContext.psm1', 'Start-GlobalMcp.ps1')
    $destination = Join-Path $InstallRoot 'runtime\scripts'
    $parent = Split-Path -Path $destination -Parent
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    Assert-KghMcpPath $parent | Out-Null
    Assert-KghMcpPath $destination | Out-Null
    $sourceDigests = @{}
    foreach ($name in $names) {
        $source = Join-Path $PSScriptRoot $name
        Assert-KghMcpPath $source | Out-Null
        $sourceDigests[$name] = Get-KghMcpDigest -Path $source
    }
    if (Test-Path -LiteralPath $destination -PathType Container) {
        foreach ($name in $names) {
            $target = Join-Path $destination $name
            Assert-KghMcpPath $target | Out-Null
            if (-not (Test-Path -LiteralPath $target -PathType Leaf)) { throw 'KGH_MCP_RUNTIME_SCRIPT_DRIFT' }
            $expectedHash = if ($State.runtimeFiles.ContainsKey($name)) { $State.runtimeFiles[$name] } else { $sourceDigests[$name] }
            if ((Get-KghMcpDigest -Path $target) -ne $expectedHash) { throw 'KGH_MCP_RUNTIME_SCRIPT_DRIFT' }
            $State.runtimeFiles[$name] = $expectedHash
        }
        return
    }
    if (Test-Path -LiteralPath $destination) { throw 'KGH_MCP_RUNTIME_PATH_CONFLICT' }
    $stage = Join-Path $parent ('.scripts-stage-' + [Guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($stage) | Out-Null
    $digests = @{}
    try {
        foreach ($name in $names) {
            $source = Join-Path $PSScriptRoot $name
            $target = Join-Path $stage $name
            Copy-Item -LiteralPath $source -Destination $target -ErrorAction Stop
            Set-KghMcpPrivateFileAcl -Path $target
            $digests[$name] = $sourceDigests[$name]
        }
        [IO.Directory]::Move($stage, $destination)
        $State.runtimeFiles = $digests
    } catch {
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
        throw
    }
}

function New-KghMcpInstalledRecord {
    param($Management, [string]$ServerId, [string]$InstallRoot, $Marker, $Previous)
    $installedPath = Join-Path (Join-Path (Join-Path $InstallRoot 'packages') $ServerId) ("{0}-{1}" -f $Management.version, $Marker.lockHash.Substring(0, 12))
    $executablePath = if ($Marker.PSObject.Properties.Name -contains 'executable') { Join-Path $installedPath $Marker.executable.Replace('/', '\') } else { $null }
    @{
        version = $Management.version
        lockHash = $Marker.lockHash
        installedPath = $installedPath
        active = [bool]($Previous -and $Previous.active)
        activeVersion = if ($Previous) { $Previous.activeVersion } else { $null }
        restoredFromVersion = $null
        previous = $Previous
        nativeConfig = if ($Previous) { $Previous.nativeConfig } else { $null }
        softwareStatus = 'NOT_VERIFIED'
        catalogStatus = 'NOT_VERIFIED'
        permissionStatus = 'NOT_VERIFIED'
        catalogCapturedAt = $null
        catalogEvidenceHash = $null
        toolNames = @()
        rolePermissions = @{}
        treeHash = if ($Marker.PSObject.Properties.Name -contains 'treeHash') { $Marker.treeHash } else { $null }
        executablePath = $executablePath
        executableSha256 = if ($Marker.PSObject.Properties.Name -contains 'executableSha256') { $Marker.executableSha256 } else { $null }
        nodePath = if ($Marker.PSObject.Properties.Name -contains 'nodePath') { $Marker.nodePath } else { $null }
        nodeVersion = if ($Marker.PSObject.Properties.Name -contains 'nodeVersion') { $Marker.nodeVersion } else { $null }
        nodeSha256 = if ($Marker.PSObject.Properties.Name -contains 'nodeSha256') { $Marker.nodeSha256 } else { $null }
        npmVersion = if ($Marker.PSObject.Properties.Name -contains 'npmVersion') { $Marker.npmVersion } else { $null }
    }
}

function Invoke-KghMcpInstall {
    param($Management, [string]$LockRoot, [string]$InstallRoot, [string]$ServerId, $State, [string]$StatePath, [switch]$TestOnly, [string]$TestFailurePoint = 'None')
    $expectedLockHash = Get-KghMcpCatalogLockHash -Management $Management -LockRoot $LockRoot
    $finalRoot = Join-Path (Join-Path $InstallRoot 'packages') $ServerId
    [IO.Directory]::CreateDirectory($finalRoot) | Out-Null
    $destination = Join-Path $finalRoot ("{0}-{1}" -f $Management.version, $expectedLockHash.Substring(0, 12))
    $staging = Join-Path (Join-Path $InstallRoot '.staging') ("{0}-{1}-{2}" -f $ServerId, $Management.version, $expectedLockHash.Substring(0, 12))
    $previous = if ($State.servers.ContainsKey($ServerId)) { $State.servers[$ServerId] } else { $null }

    if ($previous -and $previous.version -eq $Management.version -and $previous.lockHash -eq $expectedLockHash -and
        (Test-Path -LiteralPath $previous.installedPath -PathType Container)) {
        $null = Test-KghMcpInstalledRecord -Management $Management -Record $previous -ServerId $ServerId -InstallRoot $InstallRoot
        return [pscustomobject]@{ status = 'ALREADY_INSTALLED'; serverId = $ServerId; version = $Management.version; installedPath = $previous.installedPath }
    }

    $promoted = $false
    if (Test-Path -LiteralPath $destination -PathType Container) {
        Assert-KghMcpPath $destination | Out-Null
        $destinationMarker = Join-Path $destination '.kgh-acquired.json'
        Assert-KghMcpPath $destinationMarker | Out-Null
        $marker = Get-Content -LiteralPath $destinationMarker -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($marker.serverId -ne $ServerId -or $marker.version -ne $Management.version -or $marker.lockHash -ne $expectedLockHash) {
            throw 'KGH_MCP_INSTALL_DESTINATION_DRIFT'
        }
        $candidate = New-KghMcpInstalledRecord -Management $Management -ServerId $ServerId -InstallRoot $InstallRoot -Marker $marker -Previous $previous
        $null = Test-KghMcpInstalledRecord -Management $Management -Record $candidate -ServerId $ServerId -InstallRoot $InstallRoot
        if (Test-Path -LiteralPath $staging -PathType Container) {
            Assert-KghMcpPath $staging | Out-Null
            Remove-Item -LiteralPath $staging -Recurse -Force
        }
        $status = 'INSTALL_RECOVERED'
    } else {
        if (-not (Test-Path -LiteralPath $staging -PathType Container)) { throw 'KGH_MCP_ACQUIRED_ARTIFACT_REQUIRED' }
        Assert-KghMcpPath $staging | Out-Null
        $stagingMarker = Join-Path $staging '.kgh-acquired.json'
        Assert-KghMcpPath $stagingMarker | Out-Null
        $marker = Get-Content -LiteralPath $stagingMarker -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($marker.serverId -ne $ServerId -or $marker.version -ne $Management.version -or $marker.lockHash -ne $expectedLockHash) {
            throw 'KGH_MCP_ACQUIRED_ARTIFACT_STALE'
        }
        [IO.Directory]::Move($staging, $destination)
        $promoted = $true
        if ($TestOnly -and $TestFailurePoint -eq 'AfterInstallPromotion') { throw 'KGH_TEST_FAIL_AFTER_INSTALL_PROMOTION' }
        $candidate = New-KghMcpInstalledRecord -Management $Management -ServerId $ServerId -InstallRoot $InstallRoot -Marker $marker -Previous $previous
        $status = 'INSTALLED'
    }

    try {
        if ($ServerId -in @('kgh-serena', 'kgh-codebase-memory')) { Install-KghMcpRuntimeScripts -InstallRoot $InstallRoot -State $State }
        $State.servers[$ServerId] = $candidate
        Save-KghMcpState -Path $StatePath -State $State
    } catch {
        if ($previous) { $State.servers[$ServerId] = $previous } else { $State.servers.Remove($ServerId) }
        if ($promoted -and (Test-Path -LiteralPath $destination -PathType Container) -and -not (Test-Path -LiteralPath $staging)) {
            [IO.Directory]::Move($destination, $staging)
        }
        try { Save-KghMcpState -Path $StatePath -State $State } catch { }
        throw
    }
    [pscustomobject]@{ status = $status; serverId = $ServerId; version = $Management.version; installedPath = $destination }
}

function Set-KghMcpPrivateFileAcl {
    param([Parameter(Mandatory)][string]$Path)
    $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User
    $acl = [Security.AccessControl.FileSecurity]::new()
    $acl.SetOwner($sid)
    $acl.SetAccessRuleProtection($true, $false)
    foreach ($identity in @($sid, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'), [Security.Principal.SecurityIdentifier]::new('S-1-5-32-544'))) {
        $acl.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'None', 'None', 'Allow'))
    }
    Set-Acl -LiteralPath $Path -AclObject $acl -ErrorAction Stop
}

function Write-KghMcpOverlay {
    param($State, [string]$StatePath, [string]$ServerId, $PreviousRecord, [string]$GlobalConfigRoot, $Template, [switch]$TestOnly, [string]$TestFailurePoint, [switch]$FailClosed)
    if (-not (Test-Path -LiteralPath $GlobalConfigRoot -PathType Container)) { throw 'KGH_MCP_NATIVE_CONFIG_ROOT_MISSING' }
    Assert-KghMcpPath $GlobalConfigRoot | Out-Null
    $path = Join-Path $GlobalConfigRoot 'kilo.json'
    Assert-KghMcpPath $path | Out-Null
    $exists = Test-Path -LiteralPath $path -PathType Leaf
    if ($exists -and -not $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_CONFLICT' }
    if (-not $exists -and $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
    if ($State.overlayHash -and $State.overlayPath -ine $path) { throw 'KGH_MCP_NATIVE_CONFIG_PATH_DRIFT' }

    $stream = $null
    $temp = $null
    $tempJournaled = $false
    try {
        if ($exists) {
            $stream = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read -bor [IO.FileShare]::Delete)
            $currentHash = ([BitConverter]::ToString([Security.Cryptography.SHA256]::HashData($stream))).Replace('-', '').ToLowerInvariant()
            if ($currentHash -ne $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
            $stream.Position = 0
            $reader = [IO.StreamReader]::new($stream, [Text.Encoding]::UTF8, $true, 1024, $true)
            try { $object = $reader.ReadToEnd() | ConvertFrom-Json -AsHashtable } finally { $reader.Dispose() }
            if (-not $object.mcp) { $object.mcp = @{} }
        } else { $object = @{ mcp = @{} } }

        $mcp = @{}
        $agents = @{}
        foreach ($id in $State.servers.Keys) {
            $server = $State.servers[$id]
            if (-not $server.active -or -not $server.nativeConfig) { continue }
            $mcp[$id] = $server.nativeConfig
            foreach ($role in $Template.roleToolCandidatesUnverifiedCatalog.Keys) {
                if (-not $agents.ContainsKey($role)) { $agents[$role] = @{ permission = @{} } }
                $permission = $agents[$role].permission
                $allowed = if ($server.rolePermissions.ContainsKey($role)) { @($server.rolePermissions[$role]) } else { @() }
                foreach ($name in $server.toolNames) { $permission[$name] = if ($name -in $allowed) { 'allow' } else { 'deny' } }
            }
        }
        $object.mcp = $mcp
        $object.agent = $agents
        $json = if ($mcp.Count -eq 0 -and $agents.Count -eq 0) { $null } else { (ConvertTo-Json -InputObject $object -Depth 30) + "`n" }
        $encoding = [Text.UTF8Encoding]::new($false)
        $bytes = if ($null -eq $json) { $null } else { $encoding.GetBytes($json) }
        $targetHash = if ($null -eq $bytes) { $null } else { ([BitConverter]::ToString([Security.Cryptography.SHA256]::HashData($bytes))).Replace('-', '').ToLowerInvariant() }
        $targetPath = if ($targetHash) { $path } else { $null }

        if ($targetHash -eq $State.overlayHash -and $targetPath -ieq $State.overlayPath) {
            Save-KghMcpState -Path $StatePath -State $State
            return 'UNCHANGED'
        }

        $previousServerExists = $null -ne $PreviousRecord
        $temp = if ($null -ne $bytes) { "$path.$([Guid]::NewGuid().ToString('N')).tmp" } else { $null }

        $State.pendingOverlay = @{
            serverId = $ServerId
            previousServerExists = $previousServerExists
            previousServer = $PreviousRecord
            previousOverlayHash = $State.overlayHash
            previousOverlayPath = $State.overlayPath
            targetOverlayHash = $targetHash
            targetOverlayPath = $targetPath
            failClosed = [bool]$FailClosed
            targetTempPath = $temp
        }
        Save-KghMcpState -Path $StatePath -State $State
        $tempJournaled = $true
        if ($TestOnly -and $TestFailurePoint -eq 'AfterOverlayJournal') { throw 'KGH_TEST_FAIL_AFTER_OVERLAY_JOURNAL' }

        if ($null -eq $bytes) {
            if ($exists) {
                if ($stream -and (Get-KghMcpDigest -Path $path) -ne $State.pendingOverlay.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                if (-not $stream -and (Get-KghMcpDigest -Path $path) -ne $State.pendingOverlay.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                if ($stream) { $stream.Dispose(); $stream = $null }
                if ((Get-KghMcpDigest -Path $path) -ne $State.pendingOverlay.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                [IO.File]::Delete($path)
            }
        } else {
            if (Test-Path -LiteralPath $temp) { throw 'KGH_MCP_OVERLAY_TEMP_COLLISION' }
            $createStream = [IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
            $createStream.Dispose()
            Set-KghMcpPrivateFileAcl -Path $temp
            Assert-KghMcpPath $temp | Out-Null
            $targetStream = [IO.File]::Open($temp, [IO.FileMode]::Open, [IO.FileAccess]::Write, [IO.FileShare]::None)
            try { $targetStream.Write($bytes, 0, $bytes.Length); $targetStream.Flush($true) } finally { $targetStream.Dispose() }
            if ((Get-KghMcpDigest -Path $temp) -ne $targetHash) { throw 'KGH_MCP_NATIVE_CONFIG_WRITE_MISMATCH' }
            if ($TestOnly -and $TestFailurePoint -eq 'AfterOverlayTempStage') { throw 'KGH_TEST_FAIL_AFTER_OVERLAY_TEMP_STAGE' }
            if ($stream) {
                if ($exists -and (Get-KghMcpDigest -Path $path) -ne $State.pendingOverlay.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                $stream.Dispose()
                $stream = $null
            }
            if ($exists -and (Get-KghMcpDigest -Path $path) -ne $State.pendingOverlay.previousOverlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
            if ($exists) { [IO.File]::Move($temp, $path, $true) } else { [IO.File]::Move($temp, $path) }
            $temp = $null
            Assert-KghMcpPath $path | Out-Null
            if ((Get-KghMcpDigest -Path $path) -ne $targetHash) { throw 'KGH_MCP_NATIVE_CONFIG_WRITE_MISMATCH' }
        }
        if ($TestOnly -and $TestFailurePoint -eq 'AfterOverlayWrite') { throw 'KGH_TEST_FAIL_AFTER_OVERLAY_WRITE' }

        $State.overlayHash = $targetHash
        $State.overlayPath = $targetPath
        $State.pendingOverlay = $null
        Save-KghMcpState -Path $StatePath -State $State
        'COMMITTED'
    } finally {
        if ($stream) { $stream.Dispose() }
        if ($temp -and (Test-Path -LiteralPath $temp) -and
            (-not $tempJournaled -or -not $State.pendingOverlay -or $State.pendingOverlay.targetTempPath -ne $temp)) { [IO.File]::Delete($temp) }
    }
}

function Write-KghMcpFailClosedOverlay {
    param($State, [string]$StatePath, [string]$ServerId, $PreviousRecord, [string]$GlobalConfigRoot, $Template, [switch]$TestOnly, [string]$TestFailurePoint)
    try {
        Write-KghMcpOverlay -State $State -StatePath $StatePath -ServerId $ServerId -PreviousRecord $PreviousRecord `
            -GlobalConfigRoot $GlobalConfigRoot -Template $Template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint -FailClosed
    } catch {
        $failure = $_.Exception.Message
        if ($failure -notin @('KGH_MCP_NATIVE_CONFIG_DRIFT', 'KGH_MCP_NATIVE_CONFIG_PATH_DRIFT', 'KGH_MCP_NATIVE_CONFIG_CONFLICT')) { throw }
        $blockedRecord = if ($State.pendingOverlay) { $State.servers[$ServerId] } else {
            ConvertTo-Json -InputObject $PreviousRecord -Depth 30 | ConvertFrom-Json -AsHashtable
        }
        $blockedRecord.revocationStatus = 'BLOCKED_CONFIG_DRIFT'
        $blockedRecord.revocationFailure = $failure
        $State.servers[$ServerId] = $blockedRecord
        Save-KghMcpState -Path $StatePath -State $State
        throw 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT'
    }
}

function Get-KghMcpNativeConfig {
    param([string]$ServerId, $InstallRoot, $StateRoot, $Entry, $Management, $Record, $State)
    if ($Entry.type -eq 'remote') {
        $config = $Entry.Clone()
        $config.enabled = $true
        return $config
    }
    if ($ServerId -in @('kgh-serena', 'kgh-codebase-memory')) {
        Assert-KghMcpPath $InstallRoot | Out-Null
        Assert-KghMcpPath $Record.installedPath | Out-Null
        foreach ($name in @('GlobalMcpContext.psm1', 'Start-GlobalMcp.ps1')) {
            if (-not $State.runtimeFiles.ContainsKey($name)) { throw 'KGH_MCP_RUNTIME_LAUNCHER_NOT_READY' }
            $runtimeFile = Join-Path $InstallRoot ("runtime\scripts\{0}" -f $name)
            Assert-KghMcpPath $runtimeFile | Out-Null
            if ((Get-KghMcpDigest -Path $runtimeFile) -ne $State.runtimeFiles[$name]) { throw 'KGH_MCP_RUNTIME_SCRIPT_DRIFT' }
        }
        if (-not (Test-Path -LiteralPath $Record.executablePath -PathType Leaf) -or
            (Get-KghMcpDigest -Path $Record.executablePath) -ne $Record.executableSha256) { throw 'KGH_MCP_INSTALLED_EXECUTABLE_DRIFT' }
        Assert-KghMcpPath $Record.executablePath | Out-Null
        $pwsh = (Get-Command pwsh -CommandType Application -ErrorAction Stop).Source
        $replacements = @{
            '@KGH_PWSH@' = $pwsh
            '@KGH_INSTALL_ROOT@' = $InstallRoot
            '@KGH_MCP_STATE_ROOT@' = $StateRoot
        }
        if ($ServerId -eq 'kgh-serena') {
            $replacements['@KGH_SERENA_EXECUTABLE@'] = $Record.executablePath
            $replacements['@KGH_SERENA_EXECUTABLE_SHA256@'] = $Record.executableSha256
        } else {
            $replacements['@KGH_CODEBASE_MEMORY_EXECUTABLE@'] = $Record.executablePath
            $replacements['@KGH_CODEBASE_MEMORY_EXECUTABLE_SHA256@'] = $Record.executableSha256
        }
        $config = $Entry.Clone()
        $config.command = @($config.command | ForEach-Object { $value = $_; foreach ($token in $replacements.Keys) { $value = $value.Replace($token, $replacements[$token]) }; $value })
        foreach ($key in @($config.environment.Keys)) {
            foreach ($token in $replacements.Keys) { $config.environment[$key] = $config.environment[$key].Replace($token, $replacements[$token]) }
        }
        if ((@($config.command) + @($config.environment.Values) -join ' ') -match '@KGH_[A-Z0-9_]+@') { throw 'KGH_MCP_TEMPLATE_PLACEHOLDER_UNRESOLVED' }
        $config.enabled = $true
        return $config
    }
    if ($ServerId -ne 'kgh-context7') { throw 'KGH_MCP_RUNTIME_LAUNCHER_NOT_READY' }

    Assert-KghMcpPath $Record.installedPath | Out-Null
    $entryPoint = $Record.executablePath
    if (-not $entryPoint -or -not (Test-Path -LiteralPath $entryPoint -PathType Leaf)) { throw 'KGH_MCP_PACKAGE_ENTRYPOINT_INVALID' }
    Assert-KghMcpPath $entryPoint | Out-Null
    if ((Get-KghMcpDigest -Path $entryPoint) -ne $Record.executableSha256 -or
        (Get-KghMcpTreeHash -Path (Join-Path $Record.installedPath 'node_modules')) -ne $Record.treeHash) {
        throw 'KGH_MCP_INSTALLED_ARTIFACT_DRIFT'
    }
    Assert-KghMcpPath $Record.nodePath | Out-Null
    $nodeVersion = (& $Record.nodePath --version | Select-Object -Last 1).Trim()
    if ($LASTEXITCODE -ne 0 -or $nodeVersion -ne $Record.nodeVersion -or
        (Get-KghMcpDigest -Path $Record.nodePath) -ne $Record.nodeSha256) { throw 'KGH_MCP_NODE_RUNTIME_DRIFT' }
    $config = $Entry.Clone()
    $config.command = @($Record.nodePath, $entryPoint)
    $config.enabled = $true
    $config
}

function Invoke-KghMcpAdmin {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateSet('Diagnostico', 'Simular', 'Adquirir', 'Instalar', 'Verificar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar', 'Desinstalar')][string]$Accion,
        [string]$ServerId,
        [Parameter(Mandatory)][string]$TemplatePath,
        [Parameter(Mandatory)][string]$LockRoot,
        [Parameter(Mandatory)][string]$InstallRoot,
        [Parameter(Mandatory)][string]$StateRoot,
        [Parameter(Mandatory)][string]$GlobalConfigRoot,
        [string]$CatalogEvidencePath,
        [switch]$Offline,
        [switch]$Confirmar,
        [switch]$TestOnly,
        [ValidateSet('None', 'AfterOverlayJournal', 'AfterOverlayRollback', 'AfterOverlayTempStage', 'AfterOverlayWrite', 'AfterInstallPromotion', 'AfterUninstallRemoval')][string]$TestFailurePoint = 'None'
    )

    $template = Get-KghMcpAdminCatalog -TemplatePath $TemplatePath
    $ids = @($template.toolManagement.Keys)
    if ($Accion -in @('Diagnostico', 'Simular') -and -not $ServerId) {
        return ,(Get-KghMcpToolStatus -TemplatePath $TemplatePath -LockRoot $LockRoot -InstallRoot $InstallRoot -StateRoot $StateRoot -GlobalConfigRoot $GlobalConfigRoot -TestOnly:$TestOnly)
    }
    if ($ServerId -notin $ids) { throw 'KGH_MCP_SERVER_UNKNOWN' }
    if ($Accion -in @('Adquirir', 'Instalar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar', 'Desinstalar') -and -not $Confirmar) {
        throw 'KGH_MCP_MUTATION_REQUIRES_CONFIRM'
    }
    $management = $template.toolManagement[$ServerId]
    if ($management.kind -eq 'remote' -and $Accion -in @('Adquirir', 'Instalar', 'Actualizar')) {
        $entry = $template.nativeMcpEntries[$ServerId]
        $uri = [Uri]$entry.url
        if ($ServerId -ne 'kgh-microsoft-learn' -or $uri.Scheme -ne 'https' -or $uri.Host -ne 'learn.microsoft.com' -or
            $uri.AbsolutePath -ne '/api/mcp' -or $uri.UserInfo -or $uri.Query) { throw 'KGH_MCP_REMOTE_SOURCE_INVALID' }
        return [pscustomobject]@{ status = 'REMOTE_PACKAGE_NOT_REQUIRED'; action = $Accion; serverId = $ServerId; endpoint = $uri.GetLeftPart([UriPartial]::Path); configuredEnabled = $false }
    }
    if ($Accion -in @('Adquirir', 'Instalar', 'Actualizar')) {
        if ($management.kind -notin @('npm', 'npm-cli', 'npm-mcp', 'uv', 'portable')) { throw 'KGH_MCP_ACQUISITION_ADAPTER_UNAVAILABLE' }
        if ($management.supplyChainStatus -ne 'PASS' -or $management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
        if (-not $management.lockDirectory -or -not (Test-Path -LiteralPath (Join-Path $LockRoot $management.lockDirectory) -PathType Container)) {
            throw 'KGH_MCP_LOCK_MISSING'
        }
    }
    if ($Accion -in @('Adquirir', 'Instalar', 'Verificar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar')) {
        Initialize-KghMcpState -Path $StateRoot -TestOnly:$TestOnly
        if ($Accion -in @('Adquirir', 'Instalar', 'Actualizar')) { Initialize-KghMcpPrivateRoot -Path $InstallRoot -TestOnly:$TestOnly }
        $lockPath = Join-Path $StateRoot 'manager.lock'
        $lock = $null
        for ($attempt = 0; $attempt -lt 50; $attempt++) {
            try {
                $lock = [IO.File]::Open($lockPath, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
                break
            } catch [IO.IOException] {
                if (($_.Exception.HResult -band 0xFFFF) -notin @(32, 33) -or $attempt -eq 49) { throw }
                Start-Sleep -Milliseconds 100
            }
        }
        try {
            $statePath = Join-Path $StateRoot 'mcp-tools.json'
            $state = Get-KghMcpState -Path $statePath -InstallRoot ([IO.Path]::GetFullPath($InstallRoot)) -TestOnly:$TestOnly
            if ($management.kind -ne 'remote' -and (Test-Path -LiteralPath $InstallRoot -PathType Container)) {
                Assert-KghMcpPrivateRoot -Path $InstallRoot -TestOnly:$TestOnly
            }
            $null = Resolve-KghMcpPendingOverlay -State $state -StatePath $statePath -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
            if ($Accion -eq 'Adquirir') {
                if ($management.kind -eq 'uv') { return Invoke-KghUvAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline }
                if ($management.kind -eq 'portable') { return Invoke-KghPortableAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId }
                return Invoke-KghNpmAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline
            }
            if ($Accion -eq 'Actualizar') {
                $targetHash = Get-KghMcpCatalogLockHash -Management $management -LockRoot $LockRoot
                if ($state.servers.ContainsKey($ServerId) -and $state.servers[$ServerId].version -eq $management.version -and
                    $state.servers[$ServerId].lockHash -eq $targetHash -and
                    (Test-Path -LiteralPath $state.servers[$ServerId].installedPath -PathType Container)) {
                    $currentRecord = $state.servers[$ServerId]
                    $null = Test-KghMcpInstalledRecord -Management $management -Record $currentRecord -ServerId $ServerId -InstallRoot $InstallRoot
                    $currentRecord.softwareStatus = 'PASS'
                    Save-KghMcpState -Path $statePath -State $state
                    return [pscustomobject]@{ status = 'UP_TO_DATE_VERIFIED'; serverId = $ServerId; version = $management.version; lockHash = $targetHash }
                }
                $acquired = if ($management.kind -eq 'uv') { Invoke-KghUvAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline } else {
                    if ($management.kind -eq 'portable') { Invoke-KghPortableAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId }
                    else { Invoke-KghNpmAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline }
                }
                $installed = Invoke-KghMcpInstall -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -State $state -StatePath $statePath -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                return [pscustomobject]@{ status = 'UPDATED_PENDING_VERIFICATION'; serverId = $ServerId; version = $installed.version; active = $state.servers[$ServerId].active; activeVersion = $state.servers[$ServerId].activeVersion; acquiredLockHash = $acquired.lockHash }
            }
            if ($Accion -eq 'Instalar') {
                if ($management.supplyChainStatus -ne 'PASS' -or $management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
                return Invoke-KghMcpInstall -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -State $state -StatePath $statePath -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
            }
            if ($Accion -eq 'Verificar') {
                $previousRecord = $null
                if ($state.servers.ContainsKey($ServerId)) {
                    $previousRecord = ConvertTo-Json -InputObject $state.servers[$ServerId] -Depth 30 | ConvertFrom-Json -AsHashtable
                    $record = $state.servers[$ServerId]
                } else {
                    $record = @{ version = $management.version; active = $false; activeVersion = $null; restoredFromVersion = $null; previous = $null;
                        nativeConfig = $null; toolNames = @(); rolePermissions = @{}; catalogCapturedAt = $null }
                }
                $record.Remove('revocationStatus')
                $record.Remove('revocationFailure')
                $wasActive = [bool]$record.active
                try {
                    if ($management.kind -eq 'remote') {
                        $record.softwareStatus = 'NOT_APPLICABLE'
                    } else {
                        if (-not $state.servers.ContainsKey($ServerId)) { throw 'KGH_MCP_NOT_INSTALLED' }
                        $verifyResult = Test-KghMcpInstalledRecord -Management $management -Record $record -ServerId $ServerId -InstallRoot $InstallRoot
                        $record.softwareStatus = 'PASS'
                        $record.lockHash = $verifyResult.lockHash
                        $record.treeHash = $verifyResult.treeHash
                        if ($management.kind -in @('npm', 'npm-cli', 'npm-mcp')) {
                            $record.nodeVersion = $verifyResult.nodeVersion
                            $record.nodeSha256 = $verifyResult.nodeSha256
                            $record.npmVersion = $verifyResult.npmVersion
                        }
                        if ($management.kind -eq 'uv') {
                            $record.pythonVersion = $verifyResult.pythonVersion
                        }
                    }
                    $record.catalogStatus = 'NOT_VERIFIED'
                    $record.permissionStatus = 'NOT_VERIFIED'
                    $record.catalogCapturedAt = $null
                    $record.toolNames = @()
                    $record.rolePermissions = @{}
                    $record.catalogEvidenceHash = $null
                    $record.catalogLinkedVersion = $null
                    $record.catalogLinkedConfigHash = $null
                    $record.catalogLinkedLockHash = $null
                    $record.catalogLinkedRuntimeHashes = @{}
                    if ($CatalogEvidencePath) {
                        $evidencePath = [IO.Path]::GetFullPath($CatalogEvidencePath)
                        $statePrefix = [IO.Path]::GetFullPath($StateRoot).TrimEnd([char[]]@('\', '/')) + '\'
                        if (-not $evidencePath.StartsWith($statePrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_EVIDENCE_OUTSIDE_STATE' }
                        Assert-KghMcpPath $evidencePath | Out-Null
                        if ((Get-Item -LiteralPath $evidencePath).Length -gt 65536) { throw 'KGH_MCP_EVIDENCE_TOO_LARGE' }
                        $evidence = Get-Content -LiteralPath $evidencePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
                        if ($evidence.schemaVersion -ne 1 -or $evidence.serverId -ne $ServerId -or $evidence.source -ne 'kilo-native-tools-list') {
                            throw 'KGH_MCP_EVIDENCE_INVALID'
                        }
                        if ($evidence.permissionStatus -ne 'OBSERVED_EFFECTIVE') { throw 'KGH_MCP_EFFECTIVE_PERMISSIONS_REQUIRED' }
                        $capturedAt = [DateTimeOffset]::Parse([string]$evidence.capturedAt).ToUniversalTime()
                        if ($capturedAt -gt [DateTimeOffset]::UtcNow.AddMinutes(5) -or $capturedAt -lt [DateTimeOffset]::UtcNow.AddHours(-24)) {
                            throw 'KGH_MCP_EVIDENCE_STALE'
                        }
                        $toolNamesObserved = @($evidence.toolNames | Sort-Object -Unique)
                        if (-not $toolNamesObserved.Count) { throw 'KGH_MCP_EFFECTIVE_CATALOG_REQUIRED' }
                        foreach ($name in $toolNamesObserved) {
                            if ($name -notmatch ('^' + [regex]::Escape($ServerId) + '[_-][A-Za-z0-9_-]+$')) { throw 'KGH_MCP_TOOL_NAME_INVALID' }
                        }
                        $roles = @{}
                        foreach ($role in $evidence.rolePermissions.Keys) {
                            if ($role -notin $template.roleToolCandidatesUnverifiedCatalog.Keys) { throw 'KGH_MCP_ROLE_ID_INVALID' }
                            $allowed = @($evidence.rolePermissions[$role] | Sort-Object -Unique)
                            if (-not $allowed.Count -or @($allowed | Where-Object { $_ -notin $toolNamesObserved -or $_ -match '[*?]' }).Count) {
                                throw 'KGH_MCP_ROLE_PERMISSION_INVALID'
                            }
                            $roleCandidates = @($template.roleToolCandidatesUnverifiedCatalog[$role])
                            if (@($allowed | Where-Object { $_ -notin $roleCandidates }).Count) { throw 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE' }
                            $roles[$role] = $allowed
                        }
                        if (-not $roles.Count) { throw 'KGH_MCP_ROLE_PERMISSIONS_REQUIRED' }
                        $record.catalogStatus = 'OBSERVED_FROM_EVIDENCE'
                        $record.permissionStatus = $evidence.permissionStatus
                        $record.catalogCapturedAt = $capturedAt.ToString('o')
                        $record.toolNames = $toolNamesObserved
                        $record.rolePermissions = $roles
                        $record.catalogEvidenceHash = Get-KghMcpDigest -Path $evidencePath
                        $record.catalogLinkedVersion = $record.version
                        if ($record.ContainsKey('lockHash')) { $record.catalogLinkedLockHash = $record.lockHash }
                        if ($record.active -and $record.nativeConfig) { $record.catalogLinkedConfigHash = Get-KghMcpDigest -Path (Join-Path $GlobalConfigRoot 'kilo.json') }
                        if ($management.kind -in @('npm', 'npm-cli', 'npm-mcp') -and $record.ContainsKey('nodeSha256')) {
                            $record.catalogLinkedRuntimeHashes.node = $record.nodeSha256
                            $record.catalogLinkedRuntimeHashes.executable = $record.executableSha256
                        }
                        if ($management.kind -eq 'uv' -and $record.ContainsKey('pythonSha256')) {
                            $record.catalogLinkedRuntimeHashes.python = $record.pythonSha256
                            $record.catalogLinkedRuntimeHashes.executable = $record.executableSha256
                        }
                        if ($management.kind -eq 'portable') {
                            $record.catalogLinkedRuntimeHashes.executable = $record.executableSha256
                        }
                    }
                } catch {
                    if ($wasActive) {
                        $record.catalogStatus = 'NOT_VERIFIED'
                        $record.permissionStatus = 'NOT_VERIFIED'
                        $record.catalogCapturedAt = $null
                        $record.toolNames = @()
                        $record.rolePermissions = @{}
                        $record.catalogEvidenceHash = $null
                        $record.catalogLinkedVersion = $null
                        $record.catalogLinkedConfigHash = $null
                        $record.catalogLinkedLockHash = $null
                        $record.catalogLinkedRuntimeHashes = @{}
                        $record.active = $false
                        $record.activeVersion = $null
                        $record.Remove('revocationStatus')
                        $record.Remove('revocationFailure')
                        if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                        $state.servers[$ServerId] = $record
                        $null = Write-KghMcpFailClosedOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                            -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                    }
                    throw
                }
                if ($wasActive) {
                    $record.active = $false
                    $record.activeVersion = $null
                    if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                }
                $state.servers[$ServerId] = $record
                if ($wasActive) {
                    $null = Write-KghMcpFailClosedOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                        -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                } else { Save-KghMcpState -Path $statePath -State $state }
                $verificationStatus = if ($wasActive) { 'VERIFIED_DEACTIVATED' } elseif ($record.catalogStatus -eq 'OBSERVED_FROM_EVIDENCE') { 'CATALOG_OBSERVED' } elseif ($record.softwareStatus -eq 'PASS') { 'SOFTWARE_VERIFIED' } else { 'NOT_VERIFIED' }
                return [pscustomobject]@{ status = $verificationStatus; serverId = $ServerId; version = $record.version; runtimeCatalog = $record.catalogStatus; toolNames = @($record.toolNames); rolePermissions = $record.rolePermissions; active = [bool]$record.active; catalogLinked = [bool]($record.catalogStatus -eq 'OBSERVED_FROM_EVIDENCE') }
            }
            if ($Accion -in @('Activar', 'Desactivar', 'Restaurar')) {
                if (-not $state.servers.ContainsKey($ServerId)) { throw 'KGH_MCP_NOT_INSTALLED' }
                $previousRecord = ConvertTo-Json -InputObject $state.servers[$ServerId] -Depth 30 | ConvertFrom-Json -AsHashtable
                $record = $state.servers[$ServerId]
                $operationStatus = $Accion.ToUpperInvariant()
                if ($Accion -eq 'Activar') {
                    if ($record.ContainsKey('revocationStatus') -and $record.revocationStatus -eq 'BLOCKED_CONFIG_DRIFT') {
                        throw 'KGH_MCP_REVOCATION_BLOCKED_CONFIG_DRIFT'
                    }
                    try {
                        if ($management.supplyChainStatus -notin @('PASS', 'NOT_APPLICABLE_REMOTE') -or
                            ($management.kind -ne 'remote' -and $management.installScriptsReviewed -ne $true)) {
                            throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED'
                        }
                        if (-not $template.nativeMcpEntries.ContainsKey($ServerId)) { throw 'KGH_MCP_CLI_HAS_NO_SERVER_ACTIVATION' }
                        if ($management.runtimeReady -ne $true -or $record.softwareStatus -notin @('PASS', 'NOT_APPLICABLE') -or
                            $record.catalogStatus -ne 'OBSERVED_FROM_EVIDENCE' -or $record.permissionStatus -ne 'OBSERVED_EFFECTIVE' -or
                            -not $record.catalogCapturedAt -or
                            -not $record.rolePermissions.Count) {
                            throw 'KGH_MCP_ACTIVATION_GATE_PENDING'
                        }
                        $catalogCapturedAt = [DateTimeOffset]::Parse([string]$record.catalogCapturedAt).ToUniversalTime()
                        if ($catalogCapturedAt -lt [DateTimeOffset]::UtcNow.AddHours(-24) -or $catalogCapturedAt -gt [DateTimeOffset]::UtcNow.AddMinutes(5)) {
                            throw 'KGH_MCP_EVIDENCE_STALE'
                        }
                        foreach ($role in $record.rolePermissions.Keys) {
                            if ($role -notin $template.roleToolCandidatesUnverifiedCatalog.Keys) { throw 'KGH_MCP_ROLE_ID_INVALID' }
                            $allowed = @($record.rolePermissions[$role])
                            $roleCandidates = @($template.roleToolCandidatesUnverifiedCatalog[$role])
                            if (-not $allowed.Count -or @($allowed | Where-Object { $_ -notin $record.toolNames -or $_ -notin $roleCandidates -or $_ -match '[*?]' }).Count) {
                                throw 'KGH_MCP_ROLE_PERMISSION_NOT_CANDIDATE'
                            }
                        }
                        if ($management.kind -ne 'remote') {
                            $null = Test-KghMcpInstalledRecord -Management $management -Record $record -ServerId $ServerId -InstallRoot $InstallRoot
                        }
                        $entry = $template.nativeMcpEntries[$ServerId]
                        $record.nativeConfig = Get-KghMcpNativeConfig -ServerId $ServerId -InstallRoot $InstallRoot -StateRoot $StateRoot -Entry $entry -Management $management -Record $record -State $state
                        $record.active = $true
                        $record.activeVersion = $record.version
                    } catch {
                        if ($record.active) {
                            $record.active = $false
                            $record.activeVersion = $null
                            $record.Remove('revocationStatus')
                            $record.Remove('revocationFailure')
                            if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                            $state.servers[$ServerId] = $record
                            $null = Write-KghMcpFailClosedOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                                -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                        }
                        throw
                    }
                } elseif ($Accion -eq 'Desactivar') {
                    $record.active = $false
                    $record.activeVersion = $null
                    if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                } else {
                    if (-not $record.previous) {
                        if ($record.restoredFromVersion) {
                            return [pscustomobject]@{ status = 'ALREADY_RESTORED'; serverId = $ServerId; version = $record.version; active = [bool]$record.active }
                        }
                        throw 'KGH_MCP_NO_RESTORE_TARGET'
                    }
                    if ($management.kind -eq 'remote') { throw 'KGH_MCP_REMOTE_HAS_NO_VERSIONED_RESTORE' }
                    $restored = $record.previous
                    try { $null = Test-KghMcpInstalledRecord -Management $management -Record $restored -ServerId $ServerId -InstallRoot $InstallRoot }
                    catch { throw 'KGH_MCP_RESTORE_TARGET_INVALID' }
                    $restored.restoredFromVersion = $record.version
                    $restored.previous = $null
                    if ($restored.active) {
                        $catalogTime = if ($restored.catalogCapturedAt) { [DateTimeOffset]::Parse([string]$restored.catalogCapturedAt).ToUniversalTime() } else { [DateTimeOffset]::MinValue }
                        if ($restored.catalogStatus -ne 'OBSERVED_FROM_EVIDENCE' -or $restored.permissionStatus -ne 'OBSERVED_EFFECTIVE' -or
                            $catalogTime -lt [DateTimeOffset]::UtcNow.AddHours(-24) -or $catalogTime -gt [DateTimeOffset]::UtcNow.AddMinutes(5)) {
                            $restored.active = $false
                            $restored.activeVersion = $null
                            if ($restored.nativeConfig) { $restored.nativeConfig.enabled = $false }
                            $operationStatus = 'RESTORED_DISABLED_STALE_CATALOG'
                        }
                    }
                    $state.servers[$ServerId] = $restored
                    $record = $restored
                }
                if ($previousRecord.active -and -not $record.active) {
                    $null = Write-KghMcpFailClosedOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                        -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                } else {
                    $null = Write-KghMcpOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                        -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
                }
                return [pscustomobject]@{ status = $operationStatus; serverId = $ServerId; active = [bool]$record.active }
            }
        } finally { $lock.Dispose() }
    }
    if ($Accion -eq 'Desinstalar') {
        Initialize-KghMcpState -Path $StateRoot -TestOnly:$TestOnly
        if (Test-Path -LiteralPath $InstallRoot -PathType Container) {
            Assert-KghMcpPrivateRoot -Path $InstallRoot -TestOnly:$TestOnly
        }
        $lockPath = Join-Path $StateRoot 'manager.lock'
        $lock = $null
        for ($attempt = 0; $attempt -lt 50; $attempt++) {
            try {
                $lock = [IO.File]::Open($lockPath, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
                break
            } catch [IO.IOException] {
                if (($_.Exception.HResult -band 0xFFFF) -notin @(32, 33) -or $attempt -eq 49) { throw }
                Start-Sleep -Milliseconds 100
            }
        }
        try {
            $statePath = Join-Path $StateRoot 'mcp-tools.json'
            $state = Get-KghMcpState -Path $statePath -InstallRoot ([IO.Path]::GetFullPath($InstallRoot)) -TestOnly:$TestOnly
            $null = Resolve-KghMcpPendingOverlay -State $state -StatePath $statePath -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
            if (-not $state.servers.ContainsKey($ServerId)) { throw 'KGH_MCP_NOT_INSTALLED' }
            $record = $state.servers[$ServerId]
            $management = $template.toolManagement[$ServerId]
            $wasActive = [bool]$record.active

            if ($wasActive) {
                $previousRecord = ConvertTo-Json -InputObject $record -Depth 30 | ConvertFrom-Json -AsHashtable
                $record.active = $false
                $record.activeVersion = $null
                if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                $null = Write-KghMcpFailClosedOverlay -State $state -StatePath $statePath -ServerId $ServerId -PreviousRecord $previousRecord `
                    -GlobalConfigRoot $GlobalConfigRoot -Template $template -TestOnly:$TestOnly -TestFailurePoint $TestFailurePoint
            }

            if (-not $wasActive) { Assert-KghMcpOverlayOwnership -State $state -GlobalConfigRoot $GlobalConfigRoot }
            if ($management.kind -eq 'remote') {
                $state.servers.Remove($ServerId)
                Save-KghMcpState -Path $statePath -State $state
                return [pscustomobject]@{ status = 'UNINSTALLED'; serverId = $ServerId; removedPath = $null }
            }

            $installedPath = [IO.Path]::GetFullPath($record.installedPath)
            $expectedRoot = [IO.Path]::GetFullPath((Join-Path (Join-Path $InstallRoot 'packages') $ServerId)).TrimEnd([char[]]@('\', '/')) + '\'
            if (-not $installedPath.StartsWith($expectedRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'KGH_MCP_INSTALLED_PATH_INVALID' }
            $serverPackageRoot = [IO.Path]::GetFullPath((Join-Path (Join-Path $InstallRoot 'packages') $ServerId))
            if (Test-Path -LiteralPath $serverPackageRoot -PathType Container) {
                try { Assert-KghMcpPath $serverPackageRoot | Out-Null; Remove-Item -LiteralPath $serverPackageRoot -Recurse -Force }
                catch { throw 'KGH_MCP_UNINSTALL_FAILED' }
            }
            if ($TestOnly -and $TestFailurePoint -eq 'AfterUninstallRemoval') { throw 'KGH_TEST_FAIL_AFTER_UNINSTALL_REMOVAL' }
            $state.servers.Remove($ServerId)
            Save-KghMcpState -Path $statePath -State $state
            return [pscustomobject]@{ status = 'UNINSTALLED'; serverId = $ServerId; removedPath = $serverPackageRoot }
        } finally { if ($lock) { $lock.Dispose() } }
    }
    if ($Accion -eq 'Verificar') { throw 'KGH_MCP_NOT_INSTALLED' }
    (Get-KghMcpToolStatus -TemplatePath $TemplatePath -LockRoot $LockRoot -InstallRoot $InstallRoot -StateRoot $StateRoot -GlobalConfigRoot $GlobalConfigRoot -TestOnly:$TestOnly | Where-Object id -eq $ServerId)
}

Export-ModuleMember -Function Get-KghMcpToolStatus, Invoke-KghMcpAdmin
