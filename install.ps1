param([string]$StPath = "")
$ErrorActionPreference = "Stop"
if (-not $StPath) {
    $candidates = @(
        "$env:USERPROFILE\SillyTavern",
        "$env:USERPROFILE\SillyTavern-Launcher\SillyTavern",
        "C:\SillyTavern"
    )
    $StPath = $candidates | Where-Object { Test-Path (Join-Path $_ "data\default-user") } | Select-Object -First 1
}
if (-not $StPath -or -not (Test-Path $StPath)) { Write-Error "找不到 SillyTavern，请用 -StPath 指定"; exit 1 }
$dest = Join-Path $StPath "data\default-user\extensions\dsh-web"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $PSScriptRoot "extensions\dsh-web\*") $dest -Force
Write-Host "已安装到 $dest" -ForegroundColor Green
Write-Host "下一步：双击 start-bridge.cmd（或 node bridge\server.mjs），再 Ctrl+F5 刷新酒馆。" -ForegroundColor Cyan
