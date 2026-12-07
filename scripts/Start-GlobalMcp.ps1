# Version: 0.1.1 | Fecha: 2026-12-07
# Launcher stdio para Serena y Codebase Memory con estado por raiz activa.
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateSet('Serena', 'CodebaseMemory')]
    [string]$Server
)

$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 7) {
    [Console]::Error.WriteLine('KGH global MCP launcher requires PowerShell 7 or newer.')
    exit 2
}

function Write-KghPrivateFileOnce {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Content,
        [Parameter(Mandatory)][scriptblock]$ValidateExisting
    )

    if (-not (Test-Path -LiteralPath $Path -ErrorAction Stop)) {
        $encoding = [Text.UTF8Encoding]::new($false)
        $bytes = $encoding.GetBytes($Content)
        try {
            $stream = [IO.File]::Open($Path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
            try {
                $stream.Write($bytes, 0, $bytes.Length)
                $stream.Flush($true)
            } finally {
                $stream.Dispose()
            }
        } catch [IO.IOException] {
            if (-not (Test-Path -LiteralPath $Path)) { throw }
        }
    }

    Assert-KghPrivateFileAcl -Path $Path
    $existing = [IO.File]::ReadAllText($Path)
    if (-not (& $ValidateExisting $existing)) {
        throw 'KGH_SERENA_READONLY_CONFIG_CONFLICT'
    }
}

function Assert-KghPrivateFileAcl {
    param([Parameter(Mandatory)][string]$Path)

    $item = Get-Item -LiteralPath $Path -Force -ErrorAction Stop
    if ($item.PSIsContainer -or $item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw 'KGH_SERENA_STATE_FILE_REPARSE_OR_INVALID'
    }
    $acl = Get-Acl -LiteralPath $Path -ErrorAction Stop
    $currentSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $ownerSid = ([System.Security.Principal.NTAccount]::new($acl.Owner)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    $trustedSids = @($currentSid, 'S-1-5-18', 'S-1-5-32-544')
    if ($ownerSid -notin $trustedSids) { throw 'KGH_SERENA_STATE_OWNER_UNTRUSTED' }
    $rules = $acl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])
    foreach ($rule in $rules) {
        if ($rule.AccessControlType -eq [System.Security.AccessControl.AccessControlType]::Allow -and
            $rule.IdentityReference.Value -notin $trustedSids) {
            throw 'KGH_SERENA_STATE_ACL_UNSAFE'
        }
    }
}

function Initialize-KghSerenaReadOnlyState {
    param(
        [Parameter(Mandatory)][string]$StateRoot,
        [Parameter(Mandatory)][string]$SerenaHome
    )

    $serenaHome = Assert-KghPrivateStateChild -StateRoot $StateRoot -ChildPath $SerenaHome
    [IO.Directory]::CreateDirectory($serenaHome) | Out-Null
    $serenaHome = Assert-KghPrivateStateChild -StateRoot $StateRoot -ChildPath $serenaHome
    $dataPath = Join-Path $serenaHome 'project-data'
    [IO.Directory]::CreateDirectory($dataPath) | Out-Null
    $dataPath = Assert-KghPrivateStateChild -StateRoot $StateRoot -ChildPath $dataPath

    $yamlDataPath = $dataPath.Replace('\', '/').Replace("'", "''")
    $serenaConfig = @"
projects: []
base_modes:
  - planning
default_modes: []
agent_interface: tools
project_serena_folder_location: '$yamlDataPath'
web_dashboard: false
"@
    $serenaConfigPath = Join-Path $serenaHome 'serena_config.yml'
    Write-KghPrivateFileOnce -Path $serenaConfigPath -Content $serenaConfig -ValidateExisting {
        param($text)
        $baseModes = [regex]::Matches($text, '(?m)^base_modes:').Count -eq 1 -and
            ($text -match '(?m)^base_modes:\s*\[\s*planning\s*\]\s*$' -or
             $text -match '(?ms)^base_modes:\s*\r?\n\s*-\s*planning\s*(?=\r?\n\S|$)')
        $defaultModes = [regex]::Matches($text, '(?m)^default_modes:').Count -eq 1 -and
            $text -match '(?m)^default_modes:\s*\[\s*\]\s*$'
        $dataFolder = [regex]::Matches($text, '(?m)^project_serena_folder_location:').Count -eq 1 -and
            $text -match '(?m)^project_serena_folder_location:\s*[''\"]?' + [regex]::Escape($yamlDataPath) + '[''\"]?\s*$'
        $baseModes -and $defaultModes -and $dataFolder -and
        $text -match '(?m)^agent_interface:\s*tools\s*$' -and
        $text -match '(?m)^web_dashboard:\s*false\s*$'
    }
    Assert-KghPrivateFileAcl -Path $serenaConfigPath

    $projectConfigPath = Join-Path $dataPath 'project.yml'
    if (Test-Path -LiteralPath (Join-Path $dataPath 'project.local.yml') -ErrorAction Stop) {
        throw 'KGH_SERENA_LOCAL_OVERRIDE_UNVERIFIED'
    }
    $projectConfig = @'
project_name: KiloTeam Global Read-only
language_servers: []
read_only: true
'@
    Write-KghPrivateFileOnce -Path $projectConfigPath -Content $projectConfig -ValidateExisting {
        param($text)
        [regex]::Matches($text, '(?m)^read_only:\s*true\s*$').Count -eq 1 -and
        [regex]::Matches($text, '(?m)^language_servers:\s*\[\s*\]\s*$').Count -eq 1
    }
    Assert-KghPrivateFileAcl -Path $projectConfigPath
}

try {
    Import-Module (Join-Path $PSScriptRoot 'GlobalMcpContext.psm1') -Force
    $projectRoot = Resolve-KghActiveProjectRoot
    $stateRoot = Assert-KghPrivateStateRoot -StateRoot $env:KGH_MCP_STATE_ROOT
    $projectKey = Get-KghProjectKey -ProjectRoot $projectRoot
    $stateLayout = Get-KghProjectStateLayout -StateRoot $stateRoot -ProjectKey $projectKey

    if ($Server -eq 'Serena') {
        $stateLayout.SerenaHome = Assert-KghPrivateStateChild -StateRoot $stateRoot -ChildPath $stateLayout.SerenaHome
        $executable = Resolve-KghInstalledExecutable -EnvironmentVariable 'KGH_SERENA_EXECUTABLE' -ExpectedHashVariable 'KGH_SERENA_EXECUTABLE_SHA256'
        $env:SERENA_HOME = $stateLayout.SerenaHome
        $env:SERENA_USAGE_REPORTING = 'false'
        Initialize-KghSerenaReadOnlyState -StateRoot $stateRoot -SerenaHome $stateLayout.SerenaHome
        $arguments = @(
            'start-mcp-server',
            '--project', $projectRoot,
            '--context', 'ide',
            '--transport', 'stdio',
            '--agent-interface', 'tools',
            '--mode', 'planning',
            '--mode', 'no-onboarding',
            '--enable-web-dashboard', 'false',
            '--enable-gui-log-window', 'false',
            '--open-web-dashboard', 'false',
            '--log-level', 'WARNING'
        )
    } else {
        $stateLayout.CodebaseMemoryCache = Assert-KghPrivateStateChild -StateRoot $stateRoot -ChildPath $stateLayout.CodebaseMemoryCache
        $stateLayout.CodebaseMemoryRuntime = Assert-KghPrivateStateChild -StateRoot $stateRoot -ChildPath $stateLayout.CodebaseMemoryRuntime
        $executable = Resolve-KghInstalledExecutable -EnvironmentVariable 'KGH_CODEBASE_MEMORY_EXECUTABLE' -ExpectedHashVariable 'KGH_CODEBASE_MEMORY_EXECUTABLE_SHA256'
        $env:CBM_ALLOWED_ROOT = $projectRoot
        $env:CBM_CACHE_DIR = $stateLayout.CodebaseMemoryCache
        $env:CBM_RUNTIME_DIR = $stateLayout.CodebaseMemoryRuntime
        $arguments = @('--tool-profile', 'analysis', '--ui', 'false')
    }

    if ((Resolve-KghActiveProjectRoot) -cne $projectRoot) {
        throw 'KGH_WORKSPACE_CHANGED'
    }
    & $executable @arguments
    if ($null -eq $LASTEXITCODE) { exit 0 }
    exit $LASTEXITCODE
} catch {
    [Console]::Error.WriteLine('KGH global MCP launcher refused an unresolved root, state directory, or toolchain.')
    exit 2
}
