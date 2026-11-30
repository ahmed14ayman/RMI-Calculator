$ProjectRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

$CommonOutputDir = Join-Path $ProjectRoot "common/out"
$ServerOutputDir = Join-Path $ProjectRoot "server/out"

$InterfaceFile = Join-Path $ProjectRoot "common/src/CalculatorInterface.java"
$ServerSource = Join-Path $ProjectRoot "server/src"

Write-Host "Building RMI Server..." -ForegroundColor Cyan

# Create output directories
New-Item -ItemType Directory -Force -Path $CommonOutputDir | Out-Null
New-Item -ItemType Directory -Force -Path $ServerOutputDir | Out-Null

# Compile Common Interface
Write-Host "Compiling Common Interface..." -ForegroundColor Yellow

& javac -d $CommonOutputDir $InterfaceFile

if ($LASTEXITCODE -ne 0) {
    Write-Host "Common Build Failed!" -ForegroundColor Red
    exit 1
}

# Compile Server using Common Interface
Write-Host "Compiling Server..." -ForegroundColor Yellow

$ServerFiles = Get-ChildItem -Path $ServerSource -Filter "*.java" -File |
    Select-Object -ExpandProperty FullName

& javac -cp $CommonOutputDir -d $ServerOutputDir $ServerFiles

if ($LASTEXITCODE -ne 0) {
    Write-Host "Server Build Failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Server Build Successful!" -ForegroundColor Green