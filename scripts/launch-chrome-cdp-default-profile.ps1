# Launch Google Chrome with remote debugging on your DEFAULT profile (saved logins).
# Requires ALL Chrome windows to be closed first — Chrome locks the profile otherwise.

$ErrorActionPreference = "Stop"
$exe = ${env:CHROME_PATH}
if (-not $exe) { $exe = "C:\Program Files\Google\Chrome\Application\chrome.exe" }
if (-not (Test-Path $exe)) { throw "Chrome not found at $exe" }

$running = @(Get-Process chrome -ErrorAction SilentlyContinue).Count
if ($running -gt 0) {
  Write-Host "Chrome is still running ($running processes). Quit Chrome completely (tray too), then rerun this script."
  exit 1
}

$port = if ($env:FRAMEPARSE_CDP_PORT) { $env:FRAMEPARSE_CDP_PORT } else { "9333" }
$userData = "$env:LOCALAPPDATA\Google\Chrome\User Data"

Write-Host "Starting Chrome on port $port (default profile — omit user-data-dir when Chrome was fully quit)"
Start-Process -FilePath $exe -ArgumentList @(
  "--remote-debugging-port=$port",
  "--remote-allow-origins=*",
  "--remote-debugging-address=127.0.0.1",
  "about:blank"
)

Write-Host "Waiting for CDP..."
$deadline = (Get-Date).AddSeconds(20)
$ok = $false
while ((Get-Date) -lt $deadline) {
  try {
    $r = Invoke-RestMethod -Uri "http://127.0.0.1:$port/json/version" -TimeoutSec 2
    Write-Host "CDP ready: $($r.Browser)"
    $ok = $true
    break
  } catch {
    Start-Sleep -Milliseconds 400
  }
}
if (-not $ok) { throw "CDP did not start on port $port" }
Write-Host "Connect FrameParse: frame_browser({ action: 'connect', browserURL: 'http://127.0.0.1:$port' })"