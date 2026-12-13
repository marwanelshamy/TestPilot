# Starts TestPilot AI with its fixed public link and prints the address.
# Usage (from the TestPilot folder):  powershell -ExecutionPolicy Bypass -File scripts\start-public.ps1
# "Continue": in Windows PowerShell 5.1 a native command's stderr (e.g. "docker info" while Docker is stopped)
# would otherwise abort the script. Exit codes are checked explicitly below.
$ErrorActionPreference = "Continue"
Set-Location (Split-Path $PSScriptRoot -Parent)

if (-not (Test-Path .env)) { Copy-Item .env.example .env }
$envText = Get-Content .env -Raw
$domain = if ($envText -match '(?m)^NGROK_DOMAIN=(\S+)') { $Matches[1] } else { "" }
$hasToken = $envText -match '(?m)^NGROK_AUTHTOKEN=\S+'
if (-not $domain -or -not $hasToken) {
    Write-Host "Put NGROK_AUTHTOKEN and NGROK_DOMAIN in .env first (free account at ngrok.com)." -ForegroundColor Yellow
    exit 1
}

# 1. Docker Desktop must be running
docker info *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Starting Docker Desktop..."
    Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    for ($i = 0; $i -lt 60; $i++) { Start-Sleep 3; docker info *> $null; if ($LASTEXITCODE -eq 0) { break } }
    if ($LASTEXITCODE -ne 0) { Write-Host "Docker did not start." -ForegroundColor Red; exit 1 }
}

# 2. Build and start everything, including the tunnel
docker compose --profile public up --build -d
if ($LASTEXITCODE -ne 0) { exit 1 }

# 3. Wait until the site answers through the public link
$url = "https://$domain"
Write-Host "Waiting for $url ..."
for ($i = 0; $i -lt 40; $i++) {
    try {
        $r = Invoke-WebRequest "$url/api/health" -UseBasicParsing -TimeoutSec 5 -Headers @{ "ngrok-skip-browser-warning" = "1" }
        if ($r.StatusCode -eq 200) { break }
    } catch { }
    Start-Sleep 3
}
Write-Host ""
Write-Host "TestPilot AI is live:  $url" -ForegroundColor Green
Write-Host "Local:                 http://127.0.0.1:8080"
Write-Host "Stop:                  docker compose --profile public down"
