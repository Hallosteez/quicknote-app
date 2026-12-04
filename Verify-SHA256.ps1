param(
    [Parameter(Mandatory = $true)]
    [string]$FilePath,
    [Parameter(Mandatory = $true)]
    [string]$ManifestPath
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $FilePath -PathType Leaf)) {
    throw "File not found: $FilePath"
}
if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
    throw "Checksum manifest not found: $ManifestPath"
}

$fileName = [System.IO.Path]::GetFileName($FilePath)
$match = Get-Content -LiteralPath $ManifestPath | Where-Object {
    $_ -match '^([A-Fa-f0-9]{64})\s+\*?(.+)$' -and $Matches[2].Trim() -eq $fileName
} | Select-Object -First 1

if (-not $match) {
    throw "No SHA-256 entry for '$fileName' was found in '$ManifestPath'."
}
$expected = [regex]::Match($match, '^([A-Fa-f0-9]{64})').Groups[1].Value.ToLowerInvariant()
$actual = (Get-FileHash -LiteralPath $FilePath -Algorithm SHA256).Hash.ToLowerInvariant()

Write-Host "Expected: $expected"
Write-Host "Actual:   $actual"
if ($expected -ne $actual) {
    throw 'SHA-256 MISMATCH. Do not install or run this file.'
}
Write-Host 'SHA-256 OK — file matches the supplied checksum manifest.' -ForegroundColor Green
