# Pomodoro Timer Launcher
# Opens pomodoro.html in Chrome/Edge --app mode (no browser chrome, native window feel)

$htmlPath = Join-Path $PSScriptRoot "pomodoro.html"
$fileUrl = "file:///" + ($htmlPath -replace '\\', '/')

# Try Chrome first, fall back to Edge
$chromePaths = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
)
$edgePaths = @(
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
)

$browser = $null
foreach ($p in $chromePaths) { if (Test-Path $p) { $browser = $p; break } }
if (-not $browser) {
    foreach ($p in $edgePaths) { if (Test-Path $p) { $browser = $p; break } }
}

if (-not $browser) {
    Write-Host "No supported browser found. Install Chrome or Edge."
    Write-Host "You can also open pomodoro.html manually in any browser."
    Start-Sleep 3
    exit 1
}

Start-Process -FilePath $browser -ArgumentList "--app=$fileUrl", "--window-size=420,620", "--disable-sync", "--no-first-run"
