param(
    [string]$ServerIP = "localhost",
    [int]$RegistryPort = 1099
)

$ProjectRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

$BuildScript = Join-Path $PSScriptRoot "build-client.ps1"

$ClientOutputDir = Join-Path $ProjectRoot "client/out"
$CommonOutputDir = Join-Path $ProjectRoot "common/out"

Write-Host "Starting Client..." -ForegroundColor Cyan

& $BuildScript

if ($LASTEXITCODE -ne 0) {
    Write-Host "Cannot Start Client: Build Failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Launching RMI Client..." -ForegroundColor Green

$ClassPath = "$ClientOutputDir;$CommonOutputDir"

& java -cp $ClassPath client.src.Client $ServerIP $RegistryPort