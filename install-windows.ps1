$ErrorActionPreference = "Stop"

$SourceDir = Join-Path $PSScriptRoot "muelsyse"
$SourceManifest = Join-Path $SourceDir "pet.json"
$SourceSpritesheet = Join-Path $SourceDir "spritesheet.webp"

if (-not (Test-Path -LiteralPath $SourceManifest -PathType Leaf) -or
    -not (Test-Path -LiteralPath $SourceSpritesheet -PathType Leaf)) {
    throw "Installation failed: the complete muelsyse folder must be next to this script. Extract the whole archive and try again."
}

$CodexRoot = if ([string]::IsNullOrWhiteSpace($env:CODEX_HOME)) {
    Join-Path $HOME ".codex"
} else {
    $env:CODEX_HOME
}

$TargetDir = Join-Path (Join-Path $CodexRoot "pets") "muelsyse"
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Copy-Item -LiteralPath $SourceManifest -Destination (Join-Path $TargetDir "pet.json") -Force
Copy-Item -LiteralPath $SourceSpritesheet -Destination (Join-Path $TargetDir "spritesheet.webp") -Force

Write-Host ""
Write-Host "Muelsyse pet files installed to:" -ForegroundColor Green
Write-Host "  $TargetDir"
Write-Host ""
Write-Host "Next: open Codex Settings > Pets > Custom pets, select Refresh, then choose Muelsyse."
Write-Host "This script did not change any other Codex settings."
