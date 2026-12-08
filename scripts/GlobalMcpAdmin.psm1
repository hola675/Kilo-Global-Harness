# Version: 0.5.0 | Fecha: 2026-12-08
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
        return @{ schemaVersion = 1; installRoot = $InstallRoot; overlayPath = $null; overlayHash = $null; runtimeFiles = @{}; servers = @{} }
    }
    Assert-KghMcpPrivateRoot -Path (Split-Path -Path $Path -Parent) -TestOnly:$TestOnly
    Assert-KghMcpPath $Path | Out-Null
    $state = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    if ($state.schemaVersion -ne 1 -or $state.installRoot -ine $InstallRoot) { throw 'KGH_MCP_STATE_IDENTITY_MISMATCH' }
    if (-not $state.ContainsKey('runtimeFiles')) { $state.runtimeFiles = @{} }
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
        if ($state -and $state.overlayHash) {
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
            catalog = if ($record -and $record.catalogStatus) { $record.catalogStatus } else { 'NOT_VERIFIED' }
            overlay = $overlayStatus
        }
    }
}

function Get-KghMcpLockHash {
    param([Parameter(Mandatory)][string]$LockDirectory, [Parameter(Mandatory)][string[]]$LockFiles)
    Assert-KghMcpPath $LockDirectory | Out-Null
    $sha = [Security.Cryptography.SHA256]::Create()
    $stream = $null
    try {
        $stream = [IO.MemoryStream]::new()
        foreach ($name in $LockFiles) {
            $path = Join-Path $LockDirectory $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_LOCK_MISSING' }
            Assert-KghMcpPath $path | Out-Null
            $bytes = [IO.File]::ReadAllBytes($path)
            $nameBytes = [Text.Encoding]::UTF8.GetBytes($name + "`0")
            $stream.Write($nameBytes, 0, $nameBytes.Length)
            $stream.Write($bytes, 0, $bytes.Length)
        }
        ([BitConverter]::ToString($sha.ComputeHash($stream.ToArray()))).Replace('-', '').ToLowerInvariant()
    } finally { $sha.Dispose(); if ($stream) { $stream.Dispose() } }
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
        if ($package.Value.resolved -and $package.Value.resolved -notmatch '^https://registry\.npmjs\.org/') { throw 'KGH_MCP_LOCK_SOURCE_UNTRUSTED' }
        if ($package.Value.resolved -and -not $package.Value.integrity) { throw 'KGH_MCP_LOCK_INTEGRITY_MISSING' }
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
        $packageJson = Get-Content -LiteralPath (Join-Path $installedPackage 'package.json') -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($packageJson.version -ne $Management.version) { throw 'KGH_MCP_INSTALLED_VERSION_MISMATCH' }
        [IO.File]::WriteAllText((Join-Path $staging '.kgh-acquired.json'), (ConvertTo-Json -Compress @{ serverId = $ServerId; version = $Management.version; lockHash = $hash }), [Text.UTF8Encoding]::new($false))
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
    $stream = [IO.MemoryStream]::new()
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        foreach ($name in $files | Sort-Object -Unique) {
            if ($name -notmatch '^[A-Za-z0-9._-]+$') { throw 'KGH_MCP_ARTIFACT_PATH_INVALID' }
            $path = Join-Path $Directory $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_ARTIFACT_FILE_MISSING' }
            Assert-KghMcpPath $path | Out-Null
            $prefix = [Text.Encoding]::UTF8.GetBytes($name + "`0")
            $digest = [Convert]::FromHexString((Get-KghMcpDigest -Path $path))
            $stream.Write($prefix, 0, $prefix.Length)
            $stream.Write($digest, 0, $digest.Length)
        }
        ([BitConverter]::ToString($sha.ComputeHash($stream.ToArray()))).Replace('-', '').ToLowerInvariant()
    } finally { $sha.Dispose(); $stream.Dispose() }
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

function Install-KghMcpRuntimeScripts {
    param([string]$InstallRoot, $State)
    $names = @('GlobalMcpContext.psm1', 'Start-GlobalMcp.ps1')
    $destination = Join-Path $InstallRoot 'runtime\scripts'
    $parent = Split-Path -Path $destination -Parent
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    Assert-KghMcpPath $parent | Out-Null
    Assert-KghMcpPath $destination | Out-Null
    if (Test-Path -LiteralPath $destination -PathType Container) {
        foreach ($name in $names) {
            $target = Join-Path $destination $name
            Assert-KghMcpPath $target | Out-Null
            if (-not $State.runtimeFiles.ContainsKey($name) -or -not (Test-Path -LiteralPath $target -PathType Leaf) -or
                (Get-KghMcpDigest -Path $target) -ne $State.runtimeFiles[$name]) { throw 'KGH_MCP_RUNTIME_SCRIPT_DRIFT' }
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
            Assert-KghMcpPath $source | Out-Null
            $target = Join-Path $stage $name
            Copy-Item -LiteralPath $source -Destination $target -ErrorAction Stop
            Set-KghMcpPrivateFileAcl -Path $target
            $digests[$name] = Get-KghMcpDigest -Path $target
        }
        [IO.Directory]::Move($stage, $destination)
        $State.runtimeFiles = $digests
    } catch {
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
        throw
    }
}

function Invoke-KghMcpInstall {
    param($Management, [string]$LockRoot, [string]$InstallRoot, [string]$ServerId, $State, [string]$StatePath)
    $source = Join-Path $InstallRoot '.staging'
    $match = @(Get-ChildItem -LiteralPath $source -Directory -Filter "$ServerId-$($Management.version)-*" -ErrorAction SilentlyContinue)
    if ($match.Count -ne 1) { throw 'KGH_MCP_ACQUIRED_ARTIFACT_REQUIRED' }
    Assert-KghMcpPath $match[0].FullName | Out-Null
    $markerPath = Join-Path $match[0].FullName '.kgh-acquired.json'
    $marker = Get-Content -LiteralPath $markerPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($marker.serverId -ne $ServerId -or $marker.version -ne $Management.version) { throw 'KGH_MCP_ACQUIRED_ARTIFACT_INVALID' }
    $expectedLockHash = Get-KghMcpCatalogLockHash -Management $Management -LockRoot $LockRoot
    if ($marker.lockHash -ne $expectedLockHash) { throw 'KGH_MCP_ACQUIRED_ARTIFACT_STALE' }
    $finalRoot = Join-Path (Join-Path $InstallRoot 'packages') $ServerId
    [IO.Directory]::CreateDirectory($finalRoot) | Out-Null
    $destination = Join-Path $finalRoot ("{0}-{1}" -f $Management.version, $marker.lockHash.Substring(0, 12))
    if (Test-Path -LiteralPath $destination) { throw 'KGH_MCP_INSTALL_DESTINATION_EXISTS' }
    [IO.Directory]::Move($match[0].FullName, $destination)
    if ($ServerId -in @('kgh-serena', 'kgh-codebase-memory')) { Install-KghMcpRuntimeScripts -InstallRoot $InstallRoot -State $State }
    $previous = if ($State.servers.ContainsKey($ServerId)) { $State.servers[$ServerId] } else { $null }
    $executablePath = if ($marker.PSObject.Properties.Name -contains 'executable') { Join-Path $destination $marker.executable.Replace('/', '\') } else { $null }
    $executableHash = if ($marker.PSObject.Properties.Name -contains 'executableSha256') { $marker.executableSha256 } else { $null }
    $State.servers[$ServerId] = @{
        version = $Management.version
        lockHash = $marker.lockHash
        installedPath = $destination
        active = [bool]($previous -and $previous.active)
        activeVersion = if ($previous) { $previous.activeVersion } else { $null }
        previous = $previous
        nativeConfig = if ($previous) { $previous.nativeConfig } else { $null }
        softwareStatus = 'NOT_VERIFIED'
        catalogStatus = 'NOT_VERIFIED'
        toolNames = @()
        rolePermissions = @{}
        executablePath = $executablePath
        executableSha256 = $executableHash
    }
    Save-KghMcpState -Path $StatePath -State $State
    [pscustomobject]@{ status = 'INSTALLED'; serverId = $ServerId; version = $Management.version; installedPath = $destination }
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
    param($State, [string]$GlobalConfigRoot, $Template)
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
                foreach ($name in $server.toolNames) {
                    $permission[$name] = if ($name -in $allowed) { 'allow' } else { 'deny' }
                }
            }
        }
        $object.mcp = $mcp
        $object.agent = $agents
        if ($mcp.Count -eq 0 -and $agents.Count -eq 0) {
            if ($stream) { $stream.Dispose(); $stream = $null }
            if ($exists) {
                if ((Get-KghMcpDigest -Path $path) -ne $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
                [IO.File]::Delete($path)
                $State.overlayHash = $null
                $State.overlayPath = $null
            }
            return
        }

        $temp = "$path.$([Guid]::NewGuid().ToString('N')).tmp"
        [IO.File]::WriteAllText($temp, (ConvertTo-Json -InputObject $object -Depth 30) + "`n", [Text.UTF8Encoding]::new($false))
        Set-KghMcpPrivateFileAcl -Path $temp
        if ($stream) { $stream.Dispose(); $stream = $null }
        if ($exists -and (Get-KghMcpDigest -Path $path) -ne $State.overlayHash) { throw 'KGH_MCP_NATIVE_CONFIG_DRIFT' }
        if ($exists) { [IO.File]::Move($temp, $path, $true) } else { [IO.File]::Move($temp, $path) }
        $temp = $null
        $State.overlayHash = Get-KghMcpDigest -Path $path
        $State.overlayPath = $path
    } finally {
        if ($stream) { $stream.Dispose() }
        if ($temp -and (Test-Path -LiteralPath $temp)) { [IO.File]::Delete($temp) }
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
    $packageRoot = Join-Path (Join-Path $Record.installedPath 'node_modules') $Management.package
    Assert-KghMcpPath $packageRoot | Out-Null
    $packageJsonPath = Join-Path $packageRoot 'package.json'
    Assert-KghMcpPath $packageJsonPath | Out-Null
    $packageJson = Get-Content -LiteralPath $packageJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $bin = $packageJson.bin
    if ($bin -is [string]) { $relativeEntry = $bin }
    else {
        $bins = @($bin.PSObject.Properties)
        if ($bins.Count -ne 1) { throw 'KGH_MCP_PACKAGE_ENTRYPOINT_AMBIGUOUS' }
        $relativeEntry = $bins[0].Value
    }
    $entryPoint = [IO.Path]::GetFullPath((Join-Path $packageRoot $relativeEntry))
    $packagePrefix = [IO.Path]::GetFullPath($packageRoot).TrimEnd([char[]]@('\', '/')) + '\'
    if (-not $entryPoint.StartsWith($packagePrefix, [StringComparison]::OrdinalIgnoreCase) -or
        -not (Test-Path -LiteralPath $entryPoint -PathType Leaf)) { throw 'KGH_MCP_PACKAGE_ENTRYPOINT_INVALID' }
    Assert-KghMcpPath $entryPoint | Out-Null
    $node = (Get-KghMcpNpmToolchain).nodePath
    $config = $Entry.Clone()
    $config.command = @($node, $entryPoint)
    $config.enabled = $true
    $config
}

function Invoke-KghMcpAdmin {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateSet('Diagnostico', 'Simular', 'Adquirir', 'Instalar', 'Verificar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar')][string]$Accion,
        [string]$ServerId,
        [Parameter(Mandatory)][string]$TemplatePath,
        [Parameter(Mandatory)][string]$LockRoot,
        [Parameter(Mandatory)][string]$InstallRoot,
        [Parameter(Mandatory)][string]$StateRoot,
        [Parameter(Mandatory)][string]$GlobalConfigRoot,
        [string]$CatalogEvidencePath,
        [switch]$Offline,
        [switch]$Confirmar,
        [switch]$TestOnly
    )

    $template = Get-KghMcpAdminCatalog -TemplatePath $TemplatePath
    $ids = @($template.toolManagement.Keys)
    if ($Accion -in @('Diagnostico', 'Simular') -and -not $ServerId) {
        return ,(Get-KghMcpToolStatus -TemplatePath $TemplatePath -LockRoot $LockRoot -InstallRoot $InstallRoot -StateRoot $StateRoot -GlobalConfigRoot $GlobalConfigRoot -TestOnly:$TestOnly)
    }
    if ($ServerId -notin $ids) { throw 'KGH_MCP_SERVER_UNKNOWN' }
    if ($Accion -in @('Adquirir', 'Instalar', 'Activar', 'Desactivar', 'Actualizar', 'Restaurar') -and -not $Confirmar) {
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
        $lock = [IO.File]::Open($lockPath, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
        try {
            $statePath = Join-Path $StateRoot 'mcp-tools.json'
            $state = Get-KghMcpState -Path $statePath -InstallRoot ([IO.Path]::GetFullPath($InstallRoot)) -TestOnly:$TestOnly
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
                    return [pscustomobject]@{ status = 'UP_TO_DATE'; serverId = $ServerId; version = $management.version; lockHash = $targetHash }
                }
                $acquired = if ($management.kind -eq 'uv') { Invoke-KghUvAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline } else {
                    if ($management.kind -eq 'portable') { Invoke-KghPortableAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId }
                    else { Invoke-KghNpmAcquire -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -Offline:$Offline }
                }
                $installed = Invoke-KghMcpInstall -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -State $state -StatePath $statePath
                return [pscustomobject]@{ status = 'UPDATED_PENDING_VERIFICATION'; serverId = $ServerId; version = $installed.version; active = $state.servers[$ServerId].active; activeVersion = $state.servers[$ServerId].activeVersion; acquiredLockHash = $acquired.lockHash }
            }
            if ($Accion -eq 'Instalar') {
                if ($management.supplyChainStatus -ne 'PASS' -or $management.installScriptsReviewed -ne $true) { throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED' }
                return Invoke-KghMcpInstall -Management $management -LockRoot $LockRoot -InstallRoot $InstallRoot -ServerId $ServerId -State $state -StatePath $statePath
            }
            if ($Accion -eq 'Verificar') {
                $record = if ($state.servers.ContainsKey($ServerId)) { $state.servers[$ServerId] } else { @{ version = $management.version; active = $false; nativeConfig = $null; toolNames = @(); rolePermissions = @{} } }
                if ($management.kind -in @('npm', 'npm-cli', 'npm-mcp')) {
                    if (-not $record.installedPath -or -not (Test-Path -LiteralPath $record.installedPath -PathType Container)) { throw 'KGH_MCP_NOT_INSTALLED' }
                    Assert-KghMcpPath $record.installedPath | Out-Null
                    $installedPackage = Join-Path (Join-Path $record.installedPath 'node_modules') $management.package
                    Assert-KghMcpPath $installedPackage | Out-Null
                    $installedPackageJson = Join-Path $installedPackage 'package.json'
                    Assert-KghMcpPath $installedPackageJson | Out-Null
                    $packageJson = Get-Content -LiteralPath $installedPackageJson -Raw -Encoding UTF8 | ConvertFrom-Json
                    if ($packageJson.version -ne $management.version -or $record.version -ne $management.version) { throw 'KGH_MCP_INSTALLED_VERSION_MISMATCH' }
                    $markerPath = Join-Path $record.installedPath '.kgh-acquired.json'
                    Assert-KghMcpPath $markerPath | Out-Null
                    $marker = Get-Content -LiteralPath $markerPath -Raw -Encoding UTF8 | ConvertFrom-Json
                    $sourceHash = Get-KghMcpLockHash -LockDirectory (Join-Path $LockRoot $management.lockDirectory) -LockFiles @($management.lockFiles)
                    if ($marker.lockHash -ne $record.lockHash -or $sourceHash -ne $record.lockHash) { throw 'KGH_MCP_INSTALLED_LOCK_DRIFT' }
                    $record.softwareStatus = 'PASS'
                } elseif ($management.kind -eq 'uv') {
                    if (-not $record.installedPath -or -not (Test-Path -LiteralPath $record.installedPath -PathType Container)) { throw 'KGH_MCP_NOT_INSTALLED' }
                    Assert-KghMcpPath $record.installedPath | Out-Null
                    $python = Join-Path $record.installedPath '.venv\Scripts\python.exe'
                    $executable = Join-Path $record.installedPath '.venv\Scripts\serena.exe'
                    $metadataPath = Join-Path $record.installedPath '.venv\Lib\site-packages\serena_agent-2.1.0.dist-info\METADATA'
                    if ($record.executablePath -ine $executable) { throw 'KGH_MCP_INSTALLED_EXECUTABLE_DRIFT' }
                    foreach ($path in @($python, $executable, $metadataPath)) { Assert-KghMcpPath $path | Out-Null }
                    if (-not (Test-Path -LiteralPath $python -PathType Leaf) -or -not (Test-Path -LiteralPath $metadataPath -PathType Leaf) -or
                        -not (Test-Path -LiteralPath $executable -PathType Leaf)) { throw 'KGH_MCP_UV_RUNTIME_MISSING' }
                    $pythonVersion = (& $python --version | Select-Object -Last 1) -replace '^Python\s+', ''
                    $metadata = Get-Content -LiteralPath $metadataPath -Raw -Encoding UTF8
                    $markerPath = Join-Path $record.installedPath '.kgh-acquired.json'
                    Assert-KghMcpPath $markerPath | Out-Null
                    $marker = Get-Content -LiteralPath $markerPath -Raw -Encoding UTF8 | ConvertFrom-Json
                    $sourceHash = Get-KghMcpLockHash -LockDirectory (Join-Path $LockRoot $management.lockDirectory) -LockFiles @($management.lockFiles)
                    if ($pythonVersion -ne $management.pythonVersion -or $metadata -notmatch '(?m)^Version: 2\.1\.0$' -or
                        $marker.lockHash -ne $record.lockHash -or $sourceHash -ne $record.lockHash -or
                        (Get-KghMcpDigest -Path $executable) -ne $record.executableSha256) { throw 'KGH_MCP_INSTALLED_LOCK_DRIFT' }
                    $record.softwareStatus = 'PASS'
                } elseif ($management.kind -eq 'portable') {
                    if (-not $record.installedPath -or -not (Test-Path -LiteralPath $record.installedPath -PathType Container) -or
                        -not $record.executablePath -or -not (Test-Path -LiteralPath $record.executablePath -PathType Leaf)) { throw 'KGH_MCP_NOT_INSTALLED' }
                    Assert-KghMcpPath $record.installedPath | Out-Null
                    $expectedExecutable = [IO.Path]::GetFullPath((Join-Path $record.installedPath $management.artifactFile))
                    if ($record.executablePath -ine $expectedExecutable) { throw 'KGH_MCP_INSTALLED_EXECUTABLE_DRIFT' }
                    Assert-KghMcpPath $record.executablePath | Out-Null
                    $installedManifest = Join-Path $record.installedPath $management.artifactManifest
                    Assert-KghMcpPath $installedManifest | Out-Null
                    $descriptor = Get-Content -LiteralPath $installedManifest -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
                    $descriptor | Add-Member -NotePropertyName manifestFile -NotePropertyValue $management.artifactManifest -Force
                    $source = Join-Path $LockRoot $management.lockDirectory
                    Assert-KghMcpPath $source | Out-Null
                    $sourceManifest = Join-Path $source $management.artifactManifest
                    Assert-KghMcpPath $sourceManifest | Out-Null
                    $sourceDescriptor = Get-Content -LiteralPath $sourceManifest -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
                    $sourceDescriptor | Add-Member -NotePropertyName manifestFile -NotePropertyValue $management.artifactManifest -Force
                    $sourceHash = Get-KghPortableBundleHash -Directory $source -Descriptor $sourceDescriptor
                    $installedHash = Get-KghPortableBundleHash -Directory $record.installedPath -Descriptor $descriptor
                    $markerPath = Join-Path $record.installedPath '.kgh-acquired.json'
                    Assert-KghMcpPath $markerPath | Out-Null
                    $marker = Get-Content -LiteralPath $markerPath -Raw -Encoding UTF8 | ConvertFrom-Json
                    if ($descriptor.sha256 -ine $management.artifactSha256 -or $descriptor.version -ne $management.version -or
                        $record.version -ne $management.version -or $marker.version -ne $management.version -or $marker.lockHash -ne $record.lockHash -or
                        $sourceHash -ne $record.lockHash -or $installedHash -ne $record.lockHash -or
                        (Get-KghMcpDigest -Path $record.executablePath) -ne $record.executableSha256) {
                        throw 'KGH_MCP_INSTALLED_ARTIFACT_DRIFT'
                    }
                    $record.softwareStatus = 'PASS'
                } elseif ($management.kind -eq 'remote') {
                    $record.softwareStatus = 'NOT_APPLICABLE'
                } else { throw 'KGH_MCP_VERIFICATION_ADAPTER_UNAVAILABLE' }
                $record.catalogStatus = 'NOT_VERIFIED'
                $record.permissionStatus = 'NOT_VERIFIED'
                $record.toolNames = @()
                $record.rolePermissions = @{}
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
                        $roles[$role] = $allowed
                    }
                    if (-not $roles.Count) { throw 'KGH_MCP_ROLE_PERMISSIONS_REQUIRED' }
                    $record.catalogStatus = 'OBSERVED_FROM_EVIDENCE'
                    $record.permissionStatus = $evidence.permissionStatus
                    $record.toolNames = $toolNamesObserved
                    $record.rolePermissions = $roles
                    $record.catalogEvidenceHash = Get-KghMcpDigest -Path $evidencePath
                }
                $state.servers[$ServerId] = $record
                Save-KghMcpState -Path $statePath -State $state
                $verificationStatus = if ($record.catalogStatus -eq 'OBSERVED_FROM_EVIDENCE') { 'CATALOG_OBSERVED' } elseif ($record.softwareStatus -eq 'PASS') { 'SOFTWARE_VERIFIED' } else { 'NOT_VERIFIED' }
                return [pscustomobject]@{ status = $verificationStatus; serverId = $ServerId; version = $record.version; runtimeCatalog = $record.catalogStatus; toolNames = @($record.toolNames); rolePermissions = $record.rolePermissions }
            }
            if ($Accion -in @('Activar', 'Desactivar', 'Restaurar')) {
                if (-not $state.servers.ContainsKey($ServerId)) { throw 'KGH_MCP_NOT_INSTALLED' }
                $record = $state.servers[$ServerId]
                if ($Accion -eq 'Activar') {
                    if ($management.supplyChainStatus -notin @('PASS', 'NOT_APPLICABLE_REMOTE') -or
                        ($management.kind -ne 'remote' -and $management.installScriptsReviewed -ne $true)) {
                        throw 'KGH_MCP_SUPPLY_CHAIN_REVIEW_REQUIRED'
                    }
                    if (-not $template.nativeMcpEntries.ContainsKey($ServerId)) { throw 'KGH_MCP_CLI_HAS_NO_SERVER_ACTIVATION' }
                    if ($management.runtimeReady -ne $true -or $record.softwareStatus -notin @('PASS', 'NOT_APPLICABLE') -or
                        $record.catalogStatus -ne 'OBSERVED_FROM_EVIDENCE' -or $record.permissionStatus -ne 'OBSERVED_EFFECTIVE' -or
                        -not $record.rolePermissions.Count) {
                        throw 'KGH_MCP_ACTIVATION_GATE_PENDING'
                    }
                    $entry = $template.nativeMcpEntries[$ServerId]
                    $record.nativeConfig = Get-KghMcpNativeConfig -ServerId $ServerId -InstallRoot $InstallRoot -StateRoot $StateRoot -Entry $entry -Management $management -Record $record -State $state
                    $record.active = $true
                    $record.activeVersion = $record.version
                } elseif ($Accion -eq 'Desactivar') {
                    $record.active = $false
                    $record.activeVersion = $null
                    if ($record.nativeConfig) { $record.nativeConfig.enabled = $false }
                } else {
                    if ($record.previous -and (Test-Path -LiteralPath $record.previous.installedPath -PathType Container)) {
                        $restored = $record.previous
                        $restored.previous = $null
                        $state.servers[$ServerId] = $restored
                        $record = $restored
                    } else {
                        $record.active = $false
                        $record.activeVersion = $null
                        $record.nativeConfig = $null
                        $record.catalogStatus = 'NOT_VERIFIED'
                        $record.toolNames = @()
                        $record.rolePermissions = @{}
                    }
                }
                Write-KghMcpOverlay -State $state -GlobalConfigRoot $GlobalConfigRoot -Template $template
                Save-KghMcpState -Path $statePath -State $state
                return [pscustomobject]@{ status = $Accion.ToUpperInvariant(); serverId = $ServerId; active = [bool]$record.active }
            }
        } finally { $lock.Dispose() }
    }
    if ($Accion -eq 'Desinstalar') { throw 'KGH_MCP_ACTION_UNSUPPORTED' }
    if ($Accion -eq 'Verificar') { throw 'KGH_MCP_NOT_INSTALLED' }
    (Get-KghMcpToolStatus -TemplatePath $TemplatePath -LockRoot $LockRoot -InstallRoot $InstallRoot -StateRoot $StateRoot -GlobalConfigRoot $GlobalConfigRoot -TestOnly:$TestOnly | Where-Object id -eq $ServerId)
}

Export-ModuleMember -Function Get-KghMcpToolStatus, Invoke-KghMcpAdmin
