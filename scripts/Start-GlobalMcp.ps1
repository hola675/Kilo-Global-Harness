# Version: 0.1.0 | Fecha: 2026-12-07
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
        $arguments = @(
            'start-mcp-server',
            '--project', $projectRoot,
            '--context', 'ide',
            '--transport', 'stdio',
            '--agent-interface', 'tools',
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
