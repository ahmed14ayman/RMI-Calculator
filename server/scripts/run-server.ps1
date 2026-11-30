$ProjectRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

$BuildScript = Join-Path $PSScriptRoot "build-server.ps1"

$ServerOutputDir = Join-Path $ProjectRoot "server/out"
$CommonOutputDir = Join-Path $ProjectRoot "common/out"

Write-Host "Starting Server..." -ForegroundColor Cyan

& $BuildScript

if ($LASTEXITCODE -ne 0) {
    Write-Host "Cannot Start Server: Build Failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Launching RMI Server..." -ForegroundColor Green

$ClassPath = "$ServerOutputDir;$CommonOutputDir"

& java -cp $ClassPath server.src.Server