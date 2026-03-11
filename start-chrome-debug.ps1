# Chrome DevTools MCP Wrapper for WSL2
# Ensures Chrome is running with remote debugging, then starts MCP server

$ChromePort = 9222
$ChromeDataDir = "$env:TEMP\chrome-debug"
$ChromeExe = "C:\Program Files\Google\Chrome\Application\chrome.exe"

# Check if port is already listening
$portListening = netstat -ano | Select-String ":$ChromePort\s+.*LISTENING"

if (-not $portListening) {
    Write-Host "Starting Chrome with remote debugging on port $ChromePort..." -ForegroundColor Cyan
    Start-Process $ChromeExe -ArgumentList @(
        "--remote-debugging-port=$ChromePort",
        "--user-data-dir=$ChromeDataDir",
        "--no-first-run",
        "--remote-allow-origins=*"
    )
    Start-Sleep -Seconds 4
}

# Start MCP server connecting to the running Chrome instance
npx -y chrome-devtools-mcp@latest --browserUrl "http://127.0.0.1:$ChromePort"
