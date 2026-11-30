$ProjectRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

$CommonOutputDir = Join-Path $ProjectRoot "common/out"
$ClientOutputDir = Join-Path $ProjectRoot "client/out"

$InterfaceFile = Join-Path $ProjectRoot "common/src/CalculatorInterface.java"
$ClientSource = Join-Path $ProjectRoot "client/src"

Write-Host "Building RMI Client..." -ForegroundColor Cyan

# Create output directories
New-Item -ItemType Directory -Force -Path $CommonOutputDir | Out-Null
New-Item -ItemType Directory -Force -Path $ClientOutputDir | Out-Null

# Compile Common Interface
Write-Host "Compiling Common Interface..." -ForegroundColor Yellow

& javac -d $CommonOutputDir $InterfaceFile

if ($LASTEXITCODE -ne 0) {
    Write-Host "Common Build Failed!" -ForegroundColor Red
    exit 1
}

# Compile Client using Common Interface
Write-Host "Compiling Client..." -ForegroundColor Yellow

$ClientFiles = Get-ChildItem -Path $ClientSource -Filter "*.java" -File |
    Select-Object -ExpandProperty FullName

& javac -cp $CommonOutputDir -d $ClientOutputDir $ClientFiles

if ($LASTEXITCODE -ne 0) {
    Write-Host "Client Build Failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Client Build Successful!" -ForegroundColor Green