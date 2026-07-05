$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $root "src"
$dist = Join-Path $root "dist"
$out = Join-Path $dist "cyut-thesis-helper.oxt"

if (-not (Test-Path $dist)) {
    New-Item -ItemType Directory -Path $dist | Out-Null
}

if (Test-Path $out) {
    Remove-Item -LiteralPath $out -Force
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($src, $out, [System.IO.Compression.CompressionLevel]::Optimal, $false)

Write-Host "Built $out"
