$d = Join-Path $env:TEMP 'testhash'
New-Item -ItemType Directory -Path $d -Force | Out-Null
Set-Content -Path (Join-Path $d 'test.exe') -Value 'test'
Set-Content -Path (Join-Path $d 'artifact.json') -Value '{}'
Set-Content -Path (Join-Path $d 'LICENSE') -Value 'test'
$h = (Get-FileHash -Path (Join-Path $d 'test.exe') -Algorithm SHA256).Hash.ToLowerInvariant()
Write-Host "Type: $($h.GetType().Name)"
Write-Host "Hash: $h"