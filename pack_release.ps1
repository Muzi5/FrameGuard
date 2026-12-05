$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$distDir = Join-Path $root 'dist'
$assetsDir = Join-Path $root 'assets'
$installerDir = Join-Path $root 'installer'
$releaseDir = Join-Path $root 'release'
$version = 'v4.1'
$portableName = "FrameGuard_${version}_Portable"
$portableDir = Join-Path $releaseDir $portableName
$zipPath = Join-Path $releaseDir "${portableName}.zip"
$setupExePath = Join-Path $releaseDir "FrameGuard_Setup_${version}.exe"

$csc = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$fxDir = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319'
$wpfDir = Join-Path $fxDir 'WPF'

Write-Output '=== [1/4] Building latest single-file FrameGuard.exe ==='
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'build.ps1')
if ($LASTEXITCODE -ne 0) { throw "build.ps1 failed with exit code $LASTEXITCODE" }

$builtExe = Join-Path $distDir 'FrameGuard.exe'
$icoPath = Join-Path $assetsDir 'FrameGuard.ico'
$portraitPath = Join-Path $assetsDir 'jiqimao_portrait.jpg'
if (-not (Test-Path $builtExe)) { throw "Missing built exe: $builtExe" }

Write-Output '=== [2/4] Assembling complete root Portable folder ==='
if (-not (Test-Path $releaseDir)) { New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null }
if (Test-Path $portableDir) { Remove-Item $portableDir -Recurse -Force }
New-Item -ItemType Directory -Force -Path $portableDir | Out-Null

Copy-Item $builtExe (Join-Path $portableDir 'FrameGuard.exe') -Force
Copy-Item $icoPath (Join-Path $portableDir 'FrameGuard.ico') -Force

$adminBatContent = @"
@echo off
chcp 65001 >nul
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~dp0FrameGuard.exe' -Verb RunAs"
"@
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $portableDir '以管理员运行_FrameGuard.bat'), $adminBatContent, $utf8NoBom)

$readmeContent = @"
============================================================
  FrameGuard 稳帧卫士 v4.0 AI-DOCK — 使用说明（群友开箱即用版）
============================================================

一、顶部 6 位 AI 娘头像 = 6 大专属面板（点谁切谁的主题与页面！）
1. 极琪猫（性能简介）：专注打游戏 / 边玩边看画中画 / 主播开直播三大场景一键切。
2. 大肥鱼（EZ 模式）：一键深度稳帧体检 + 95+ 热门游戏库自动守护。
3. GPT白龙（延迟总控）：HUD 悬浮窗、10 分钟巡检、抓帧/鼠标/显卡监控总控开关（最低后台）。
4. Claude（详情面板）：28 项稳帧与低延迟开关百科（含中英双语 ON/OFF 原理详解）。
5. 豆包（日志还原）：系统基线快照、操作审计日志与一键全部无损还原。
6. Grok（更新配置）：版本更新地址配置、常用网页快捷直达、语言与托盘休眠偏好。

二、三大专属场景模式（打开首页直接一键切换）
1. ★ 专注打游戏 · 电竞专用
   - 想专心冲分/打 FPS 时点它：全套 0.5ms 高精度时钟、备用内存自动清理、
     1:1 鼠标去加速、窗口化独立翻转优化、显卡 MSI 模式、游戏吃 P 大核并
     压制闲杂后台。

2. ▶ 边玩边看 · 视频画中画双全
   - 专治“边打游戏边开浏览器看视频/看直播画中画掉帧、不满帧”！
   - 自动关闭 HAGS（防止前台游戏饿死后台画中画渲染）、禁用 DWM MPO、
     开启窗口化独立翻转优化，绝不压制浏览器，主动解除 Chrome/Edge 的
     Win11 效率模式小绿叶限频，并在大小核 CPU 上把游戏放 P 核、浏览器
     放 E 核各干各的。
   - 小技巧：如果显卡 3D 占用顶死 99%，建议游戏内稍微限一点帧，留 10%
     显卡余量给画中画，立刻丝滑满帧！

3. ● 主播推流 · 开直播专用
   - 面向 OBS / B站直播姬 / 抖音直播伴侣 / 斗鱼 / 虎牙等直播软件：
     关闭 HAGS 与 Windows Game DVR（防止偷占 NVENC 硬件编码通道），
     自动给推流软件提权并免疫小绿叶限频，同时关闭网络多媒体限流、
     延长显卡 TDR 稳定时间，防止推流掉帧与断播。

4. ↺ 一键全部还原
   - 任何时候觉得不需要，点一下即可按原始快照无损回滚所有设置。

三、最低后台占用设计
- 点左侧【延迟与帧率实测】顶部的“监控传感器总控台”，可一键单独开关：
  HUD 悬浮窗 / 10 分钟定时巡检 / DXGI ETW 抓帧 / 鼠标输入延迟 / NVML 显卡轮询 / 托盘休眠模式。
- 默认仅保留轻量巡检，缩到右下角托盘后接近 0% CPU 占用。

四、如何运行
- 普通使用：直接双击 FrameGuard.exe（全部头像、Q 版开关贴纸已内置，无需额外文件）。
- 完整权限（修改系统注册表/开启 DXGI 零注入抓帧）：双击【以管理员运行_FrameGuard.bat】，
  或在软件右上角点“以管理员重启”。
"@
$readmePath = Join-Path $portableDir '使用说明_README.txt'
[System.IO.File]::WriteAllText($readmePath, $readmeContent, $utf8NoBom)

Write-Output '=== [3/4] Zipping complete root folder for group sharing ==='
Add-Type -AssemblyName System.IO.Compression.FileSystem
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
[System.IO.Compression.ZipFile]::CreateFromDirectory($portableDir, $zipPath, [System.IO.Compression.CompressionLevel]::Optimal, $true)

Write-Output "=== [4/4] Compiling standalone graphical installer FrameGuard_Setup_${version}.exe ==="
$setupSrc = Join-Path $installerDir 'FrameGuardSetup.cs'
$setupManifest = Join-Path $installerDir 'setup.manifest'

if (Test-Path $setupExePath) { Remove-Item $setupExePath -Force }

$setupRefs = @(
    "$fxDir\System.dll",
    "$fxDir\System.Core.dll",
    "$fxDir\System.Drawing.dll",
    "$fxDir\System.Windows.Forms.dll",
    "$fxDir\System.Xaml.dll",
    "$wpfDir\WindowsBase.dll",
    "$wpfDir\PresentationCore.dll",
    "$wpfDir\PresentationFramework.dll"
)

$setupArgs = @(
    '/nologo',
    '/target:winexe',
    '/platform:x64',
    '/optimize+',
    '/utf8output',
    "/out:$setupExePath",
    "/win32icon:$icoPath",
    "/win32manifest:$setupManifest",
    "/resource:$builtExe,FrameGuard.exe",
    "/resource:$icoPath,FrameGuard.ico",
    "/resource:$portraitPath,jiqimao_portrait.jpg",
    "/resource:$readmePath,README.txt"
)
foreach ($r in $setupRefs) { $setupArgs += "/r:$r" }
$setupArgs += $setupSrc

& $csc @setupArgs
if ($LASTEXITCODE -ne 0) { throw "Setup compiler failed with exit code $LASTEXITCODE" }

Write-Output ''
Write-Output '=== RELEASE ARTIFACTS READY ==='
foreach ($p in @($setupExePath, $zipPath)) {
    $fi = Get-Item $p
    $h = (Get-FileHash $p -Algorithm SHA256).Hash.Substring(0, 16)
    Write-Output ("  {0}  |  {1:N0} bytes ({2:F2} MB)  |  SHA256:{3}..." -f $fi.Name, $fi.Length, ($fi.Length / 1MB), $h)
}
Write-Output ("  Portable Root Folder: {0}" -f $portableDir)
