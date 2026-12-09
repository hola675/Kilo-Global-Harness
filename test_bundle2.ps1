Import-Module "D:\Proyectos\Kilo-Global-Harness-manager-clean\scripts\GlobalMcpAdmin.psm1" -Force

$d = Join-Path $env:TEMP 'testhash'
New-Item -ItemType Directory -Path $d -Force | Out-Null
Set-Content -Path (Join-Path $d 'test.exe') -Value 'test'
Set-Content -Path (Join-Path $d 'artifact.json') -Value '{}'
Set-Content -Path (Join-Path $d 'LICENSE') -Value 'test'

$descriptor = @{
    schemaVersion = 1
    serverId = 'test'
    package = 'Test'
    version = '1.0.0'
    artifactFile = 'test.exe'
    sha256 = (Get-FileHash -Path (Join-Path $d 'test.exe') -Algorithm SHA256).Hash.ToLowerInvariant()
    sourceUrl = 'https://example.com/test.exe'
    licenseFiles = @('LICENSE')
    manifestFile = 'artifact.json'
}

# Use reflection to call internal function
$scriptBlock = Get-Content "D:\Proyectos\Kilo-Global-Harness-manager-clean\scripts\GlobalMcpAdmin.psm1" -Raw
# Find the function definition
$func = $scriptBlock -match 'function Get-KghPortableBundleHash'
Write-Host "Function found: $func"