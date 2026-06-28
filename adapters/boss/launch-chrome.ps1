# Windows: 启动带远程调试端口的 Chrome 并打开 BOSS直聘
param(
    [int]$Port = 9222
)

$ProfileDir = "$env:USERPROFILE\.skill-chrome-profile"
$ChromePaths = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
)

$ChromeExe = $null
foreach ($p in $ChromePaths) {
    if (Test-Path $p) { $ChromeExe = $p; break }
}

if (-not $ChromeExe) {
    Write-Error "找不到 Chrome 安装路径。请手动以调试模式启动 Chrome：`nchrome.exe --remote-debugging-port=$Port --user-data-dir=""$ProfileDir"" https://www.zhipin.com"
    exit 1
}

if (-not (Test-Path $ProfileDir)) {
    New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null
}

Write-Host "启动 Chrome(调试端口 $Port, profile=$ProfileDir)"
Write-Host "→ 在打开的窗口里扫码登录 BOSS直聘，保持窗口开着"
Write-Host "→ 若弹滑块/安全验证，自己手动过一下"

Start-Process -FilePath $ChromeExe -ArgumentList @(
    "--remote-debugging-port=$Port",
    "--user-data-dir=$ProfileDir",
    "--no-first-run",
    "--no-default-browser-check",
    "https://www.zhipin.com"
)

Write-Host "Chrome 已启动。等待调试端口就绪..."

$maxWait = 20
for ($i = 1; $i -le $maxWait; $i++) {
    Start-Sleep -Milliseconds 500
    try {
        $r = Invoke-WebRequest -Uri "http://127.0.0.1:$Port/json/version" -UseBasicParsing -TimeoutSec 2
        Write-Host "Chrome 调试端口已就绪: 127.0.0.1:$Port"
        exit 0
    } catch { }
}

Write-Host "Chrome 已尝试启动，但 127.0.0.1:$Port 暂不可读。"
Write-Host "→ 若已有普通 Chrome 正在运行，请关闭它或换端口重试: .\launch-chrome.ps1 -Port 9223"
exit 1
