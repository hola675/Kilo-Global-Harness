# Version: 0.1.1 | Fecha: 2026-12-07
# Resolucion segura del workspace y estado privado para MCP globales.
Set-StrictMode -Version Latest

function ConvertTo-KghCanonicalPath {
    param([Parameter(Mandatory)][string]$Path)

    $fullPath = [IO.Path]::GetFullPath($Path)
    $trimmed = $fullPath.TrimEnd([char[]]@('\', '/'))
    $root = [IO.Path]::GetPathRoot($fullPath).TrimEnd([char[]]@('\', '/'))
    if ($trimmed.Length -eq 2 -and $trimmed[1] -eq ':') {
        return $trimmed + '\'
    }
    if ($trimmed -ieq $root -and $root.Length -gt 0) {
        return $root + '\'
    }
    return $trimmed
}

function Assert-KghPathHasNoReparsePoints {
    param([Parameter(Mandatory)][string]$Path)

    if (-not [IO.Path]::IsPathFullyQualified($Path)) {
        throw 'KGH_PATH_NOT_ABSOLUTE'
    }
    $fullPath = [IO.Path]::GetFullPath($Path)
    $pathRoot = [IO.Path]::GetPathRoot($fullPath)
    $segments = $fullPath.Substring($pathRoot.Length).Trim([char[]]@('\', '/')) -split '[\\/]'
    $current = $pathRoot
    foreach ($segment in $segments) {
        if ([string]::IsNullOrWhiteSpace($segment)) { continue }
        $current = Join-Path -Path $current -ChildPath $segment
        $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw 'KGH_PATH_REPARSE_POINT'
        }
    }
}

function Resolve-KghActiveProjectRoot {
    [CmdletBinding()]
    param([string]$WorkingDirectory = (Get-Location).ProviderPath)

    if ([string]::IsNullOrWhiteSpace($WorkingDirectory)) {
        throw 'KGH_WORKSPACE_UNAVAILABLE'
    }

    try {
        $resolvedPath = (Resolve-Path -LiteralPath $WorkingDirectory -ErrorAction Stop).ProviderPath
        $item = Get-Item -LiteralPath $resolvedPath -Force -ErrorAction Stop
    } catch {
        throw 'KGH_WORKSPACE_UNAVAILABLE'
    }
    if (-not $item.PSIsContainer -or $item.PSProvider.Name -ne 'FileSystem') {
        throw 'KGH_WORKSPACE_INVALID'
    }

    $canonicalRoot = ConvertTo-KghCanonicalPath -Path $item.FullName
    $volumeRoot = ConvertTo-KghCanonicalPath -Path ([IO.Path]::GetPathRoot($canonicalRoot))
    if ($canonicalRoot -ieq $volumeRoot) {
        throw 'KGH_WORKSPACE_TOO_BROAD'
    }

    $blockedRoots = @(
        $HOME,
        $env:USERPROFILE
    ) | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    $blockedTrees = @(
        $env:WINDIR,
        $env:PROGRAMDATA,
        $env:ProgramFiles,
        [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
    ) | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    if ($env:USERPROFILE) {
        $blockedRoots += Split-Path -Path $env:USERPROFILE -Parent
    }
    foreach ($blockedRoot in $blockedRoots) {
        if ($canonicalRoot -ieq (ConvertTo-KghCanonicalPath -Path $blockedRoot)) {
            throw 'KGH_WORKSPACE_SENSITIVE_ROOT'
        }
    }
    foreach ($blockedTree in $blockedTrees) {
        $canonicalTree = ConvertTo-KghCanonicalPath -Path $blockedTree
        $treePrefix = $canonicalTree.TrimEnd([char[]]@('\', '/')) + '\'
        if ($canonicalRoot -ieq $canonicalTree -or
            $canonicalRoot.StartsWith($treePrefix, [StringComparison]::OrdinalIgnoreCase)) {
            throw 'KGH_WORKSPACE_SENSITIVE_ROOT'
        }
    }

    $sensitiveNames = @('.ssh', '.aws', '.gnupg', '.kube', '.docker', '.netrc', '.git-credentials', '.password-store', 'keychains')
    $pathParts = $canonicalRoot.Trim([char[]]@('\', '/')) -split '[\\/]'
    if ($pathParts | Where-Object { $sensitiveNames -contains $_ }) {
        throw 'KGH_WORKSPACE_SENSITIVE_PATH'
    }

    try {
        Assert-KghPathHasNoReparsePoints -Path $canonicalRoot
    } catch {
        throw 'KGH_WORKSPACE_REPARSE_OR_UNVERIFIABLE'
    }

    return $canonicalRoot
}

function Get-KghProjectKey {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$ProjectRoot)

    $canonicalRoot = ConvertTo-KghCanonicalPath -Path $ProjectRoot
    # Preserve case so case-sensitive NTFS directories cannot share a state key.
    $bytes = [Text.Encoding]::UTF8.GetBytes($canonicalRoot)
    $sha256 = [Security.Cryptography.SHA256]::Create()
    try { $digest = $sha256.ComputeHash($bytes) } finally { $sha256.Dispose() }
    return ([BitConverter]::ToString($digest).Replace('-', '').ToLowerInvariant())
}

function Get-KghProjectStateLayout {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$StateRoot,
        [Parameter(Mandatory)][ValidatePattern('^[0-9a-f]{64}$')][string]$ProjectKey
    )

    [pscustomobject]@{
        SerenaHome = Join-Path $StateRoot "serena\$ProjectKey"
        CodebaseMemoryCache = Join-Path $StateRoot "codebase-memory\$ProjectKey\cache"
        CodebaseMemoryRuntime = Join-Path $StateRoot "codebase-memory\$ProjectKey\runtime"
    }
}

# Require the complete mask, not any overlapping right.
function Test-KghFullControlRights {
    param([Parameter(Mandatory)][System.Security.AccessControl.FileSystemRights]$Rights)
    $full = [System.Security.AccessControl.FileSystemRights]::FullControl
    return (($Rights -band $full) -eq $full)
}

# Composite Write/Modify/FullControl can overlap read/synchronize.
function Test-KghMutationRights {
    param([Parameter(Mandatory)][System.Security.AccessControl.FileSystemRights]$Rights)
    $mask = [System.Security.AccessControl.FileSystemRights]::WriteData -bor
        [System.Security.AccessControl.FileSystemRights]::AppendData -bor
        [System.Security.AccessControl.FileSystemRights]::WriteExtendedAttributes -bor
        [System.Security.AccessControl.FileSystemRights]::WriteAttributes -bor
        [System.Security.AccessControl.FileSystemRights]::DeleteSubdirectoriesAndFiles -bor
        [System.Security.AccessControl.FileSystemRights]::Delete -bor
        [System.Security.AccessControl.FileSystemRights]::ChangePermissions -bor
        [System.Security.AccessControl.FileSystemRights]::TakeOwnership
    return (($Rights -band $mask) -ne 0)
}

function Test-KghRuleAppliesHere {
    param([Parameter(Mandatory)][System.Security.AccessControl.PropagationFlags]$PropagationFlags)
    return (($PropagationFlags -band [System.Security.AccessControl.PropagationFlags]::InheritOnly) -eq 0)
}

function Assert-KghPrivateStateRoot {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$StateRoot)

    try {
        if (-not [IO.Path]::IsPathFullyQualified($StateRoot)) { throw 'KGH_STATE_NOT_ABSOLUTE' }
        $canonicalRoot = ConvertTo-KghCanonicalPath -Path $StateRoot
        $item = Get-Item -LiteralPath $canonicalRoot -Force -ErrorAction Stop
        if (-not $item.PSIsContainer) { throw 'KGH_STATE_NOT_DIRECTORY' }
        Assert-KghPathHasNoReparsePoints -Path $canonicalRoot
        $acl = Get-Acl -LiteralPath $canonicalRoot -ErrorAction Stop
        $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
        $ownerSid = ([System.Security.Principal.NTAccount]::new($acl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
        if ($ownerSid -ne $currentSid -or -not $acl.AreAccessRulesProtected) {
            throw 'KGH_STATE_ACL_UNSAFE'
        }

        $trustedSids = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
        $rules = $acl.GetAccessRules($true, $false, [System.Security.Principal.SecurityIdentifier])
        $hasUserFullControl = $false
        foreach ($rule in $rules) {
            if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
                $rule.IdentityReference.Value -notin $trustedSids) {
                throw 'KGH_STATE_ACL_UNSAFE'
            }
            if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
                $rule.IdentityReference.Value -eq $currentSid -and
                (Test-KghRuleAppliesHere -PropagationFlags $rule.PropagationFlags) -and
                (Test-KghFullControlRights -Rights $rule.FileSystemRights)) {
                $hasUserFullControl = $true
            }
        }
        if (-not $hasUserFullControl) {
            throw 'KGH_STATE_ACL_UNSAFE'
        }

        $parent = Split-Path -Path $canonicalRoot -Parent
        while ($parent) {
            $parentItem = Get-Item -LiteralPath $parent -Force -ErrorAction Stop
            if ($parentItem.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_STATE_PARENT_REPARSE' }
            $parentAcl = Get-Acl -LiteralPath $parent -ErrorAction Stop
            $parentOwner = ([System.Security.Principal.NTAccount]::new($parentAcl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
            if ($parentOwner -notin $trustedSids) { throw 'KGH_STATE_ANCESTRY_OWNER_UNTRUSTED' }
            $parentTrustedSids = $trustedSids
            $parentRules = $parentAcl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])
            foreach ($parentRule in $parentRules) {
                if ($parentRule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
                    $parentRule.IdentityReference.Value -notin $parentTrustedSids -and
                    (Test-KghRuleAppliesHere -PropagationFlags $parentRule.PropagationFlags) -and
                    (Test-KghMutationRights -Rights $parentRule.FileSystemRights)) {
                    throw 'KGH_STATE_ANCESTRY_ACL_UNSAFE'
                }
            }
            $nextParent = Split-Path -Path $parent -Parent
            if ($nextParent -eq $parent) { break }
            $parent = $nextParent
        }
        return $canonicalRoot
    } catch {
        throw 'KGH_STATE_ROOT_UNSAFE_OR_UNAVAILABLE'
    }
}

function Assert-KghPrivateStateChild {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$StateRoot,
        [Parameter(Mandatory)][string]$ChildPath
    )

    try {
        $root = ConvertTo-KghCanonicalPath -Path $StateRoot
        $child = ConvertTo-KghCanonicalPath -Path $ChildPath
        $prefix = $root.TrimEnd([char[]]@('\', '/')) + '\'
        if (-not $child.StartsWith($prefix, [StringComparison]::Ordinal)) {
            throw 'KGH_STATE_CHILD_OUTSIDE_ROOT'
        }

        $current = $root
        $relative = $child.Substring($prefix.Length)
        foreach ($segment in ($relative -split '[\\/]')) {
            if ([string]::IsNullOrWhiteSpace($segment)) { continue }
            $current = Join-Path -Path $current -ChildPath $segment
            if (-not (Test-Path -LiteralPath $current -ErrorAction Stop)) { break }
            $item = Get-Item -LiteralPath $current -Force -ErrorAction Stop
            if (-not $item.PSIsContainer -or $item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'KGH_STATE_CHILD_REPARSE' }
            $acl = Get-Acl -LiteralPath $current -ErrorAction Stop
            $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
            $ownerSid = ([System.Security.Principal.NTAccount]::new($acl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
            $trustedSids = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
            if ($ownerSid -notin $trustedSids) { throw 'KGH_STATE_CHILD_OWNER_UNTRUSTED' }
            $rules = $acl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])
            foreach ($rule in $rules) {
                if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
                    $rule.IdentityReference.Value -notin $trustedSids) {
                    throw 'KGH_STATE_CHILD_ACL_UNSAFE'
                }
            }
        }
        return $child
    } catch {
        throw 'KGH_STATE_CHILD_UNSAFE_OR_UNAVAILABLE'
    }
}

function Resolve-KghInstalledExecutable {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$EnvironmentVariable,
        [Parameter(Mandatory)][string]$ExpectedHashVariable
    )

    $installRootValue = $env:KGH_MCP_INSTALL_ROOT
    $executableValue = [Environment]::GetEnvironmentVariable($EnvironmentVariable)
    $expectedHash = [Environment]::GetEnvironmentVariable($ExpectedHashVariable)
    if ([string]::IsNullOrWhiteSpace($installRootValue) -or [string]::IsNullOrWhiteSpace($executableValue) -or
        -not [IO.Path]::IsPathFullyQualified($installRootValue) -or -not [IO.Path]::IsPathFullyQualified($executableValue) -or
        $expectedHash -notmatch '^[0-9a-fA-F]{64}$') {
        throw 'KGH_TOOLCHAIN_UNAVAILABLE'
    }

    try {
        $installRoot = ConvertTo-KghCanonicalPath -Path $installRootValue
        $executable = ConvertTo-KghCanonicalPath -Path $executableValue
        $rootItem = Get-Item -LiteralPath $installRoot -Force -ErrorAction Stop
        $exeItem = Get-Item -LiteralPath $executable -Force -ErrorAction Stop
        if (-not $rootItem.PSIsContainer -or $exeItem.PSIsContainer -or
            $exeItem.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw 'KGH_TOOLCHAIN_INVALID'
        }
        $prefix = $installRoot.TrimEnd([char[]]@('\', '/')) + '\'
        if (-not $executable.StartsWith($prefix, [StringComparison]::Ordinal)) {
            throw 'KGH_TOOLCHAIN_OUTSIDE_INSTALL_ROOT'
        }
        Assert-KghPathHasNoReparsePoints -Path $executable
        Assert-KghPrivateStateRoot -StateRoot $installRoot | Out-Null
        $actualHash = (Get-FileHash -LiteralPath $executable -Algorithm SHA256 -ErrorAction Stop).Hash
        if ($actualHash -ine $expectedHash) { throw 'KGH_TOOLCHAIN_HASH_MISMATCH' }
        return $executable
    } catch {
        throw 'KGH_TOOLCHAIN_UNSAFE_OR_UNAVAILABLE'
    }
}

Export-ModuleMember -Function Resolve-KghActiveProjectRoot, Get-KghProjectKey, Get-KghProjectStateLayout, Assert-KghPrivateStateRoot, Assert-KghPrivateStateChild, Resolve-KghInstalledExecutable
