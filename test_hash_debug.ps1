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

$files = @($descriptor.artifactFile, $descriptor.manifestFile) + @($descriptor.licenseFiles)
$sha = [Security.Cryptography.SHA256]::Create()
try {
    foreach ($name in $files | Sort-Object -Unique) {
        if ($name -notmatch '^[A-Za-z0-9._-]+$') { throw 'KGH_MCP_ARTIFACT_PATH_INVALID' }
        $path = Join-Path $d $name
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'KGH_MCP_ARTIFACT_FILE_MISSING' }
        $prefix = [Text.Encoding]::UTF8.GetBytes($name + "`0")
        $digest = [Convert]::FromHexString((Get-FileHash -Path $path -Algorithm SHA256).Hash.ToLowerInvariant())
        $result1 = $sha.TransformBlock($prefix, 0, $prefix.Length, $null, 0)
        $result2 = $sha.TransformBlock($digest, 0, $digest.Length, $null, 0)
        Write-Host "TransformBlock prefix: $result1"
        Write-Host "TransformBlock digest: $result2"
    }
    $result3 = $sha.TransformFinalBlock([byte[]]::new(0), 0, 0)
    Write-Host "TransformFinalBlock: $result3"
    Write-Host "Hash type: $($sha.Hash.GetType().Name)"
    Write-Host "Hash length: $($sha.Hash.Length)"
    $hashString = ([BitConverter]::ToString($sha.Hash)).Replace('-', '').ToLowerInvariant()
    Write-Host "Hash string type: $($hashString.GetType().Name)"
    Write-Host "Hash string: $hashString"
} finally { $sha.Dispose() }