param(
    [string]$ServerIP = "localhost",
    [int]$RegistryPort = 1099,
    [int]$ServicePort = 1100
)

$ProjectRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

$BuildScript = Join-Path $PSScriptRoot "build-server.ps1"

$ServerOutputDir = Join-Path $ProjectRoot "server/out"
$CommonOutputDir = Join-Path $ProjectRoot "common/out"

# If -ServerIP auto is used, detect the IP of the active network adapter
if ($ServerIP -eq "auto") {
    $detectedIP = $null

    $route = Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
        Sort-Object RouteMetric | Select-Object -First 1

    if ($route) {
        $detectedIP = Get-NetIPAddress -InterfaceIndex $route.InterfaceIndex `
            -AddressFamily IPv4 -ErrorAction SilentlyContinue |
            Where-Object { $_.IPAddress -notlike "169.254*" } |
            Select-Object -ExpandProperty IPAddress -First 1
    }

    if ($detectedIP) {
        $ServerIP = $detectedIP
    }
    else {
        Write-Host "Could not detect IP, using localhost" -ForegroundColor Red
        $ServerIP = "localhost"
    }
}

Write-Host "Starting Server..." -ForegroundColor Cyan

& $BuildScript

if ($LASTEXITCODE -ne 0) {
    Write-Host "Cannot Start Server: Build Failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Launching RMI Server..." -ForegroundColor Green
Write-Host "Clients should connect to: $ServerIP (Registry Port: $RegistryPort)" -ForegroundColor Magenta

$ClassPath = "$ServerOutputDir;$CommonOutputDir"

& java -cp $ClassPath server.src.Server $ServerIP $RegistryPort $ServicePort