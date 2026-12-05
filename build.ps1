$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$assetsDir = Join-Path $root 'assets'
$distDir = Join-Path $root 'dist'
$icoPath = Join-Path $assetsDir 'FrameGuard.ico'
$manifestPath = Join-Path $assetsDir 'app.manifest'
$exePath = Join-Path $distDir 'FrameGuard.exe'
$csc = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$fxDir = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319'
$wpfDir = Join-Path $fxDir 'WPF'

if (-not (Test-Path $distDir)) { New-Item -ItemType Directory -Force -Path $distDir | Out-Null }

# 1. Generate crisp 64x64 rounded-square Jiqimao ICO from assets/jiqimao_portrait.jpg
Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap(64, 64)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.Clear([System.Drawing.Color]::Transparent)

$clipRect = New-Object System.Drawing.Rectangle(2, 2, 60, 60)
$clipPath = New-Object System.Drawing.Drawing2D.GraphicsPath
$r = 14
$clipPath.AddArc($clipRect.X, $clipRect.Y, $r, $r, 180, 90)
$clipPath.AddArc($clipRect.Right - $r, $clipRect.Y, $r, $r, 270, 90)
$clipPath.AddArc($clipRect.Right - $r, $clipRect.Bottom - $r, $r, $r, 0, 90)
$clipPath.AddArc($clipRect.X, $clipRect.Bottom - $r, $r, $r, 90, 90)
$clipPath.CloseFigure()

$jiqimaoSrc = Join-Path $assetsDir 'jiqimao_portrait.jpg'
if (Test-Path $jiqimaoSrc) {
    $srcImg = [System.Drawing.Image]::FromFile($jiqimaoSrc)
    $g.SetClip($clipPath)
    # Center-top square crop focused on Jiqimao's face, cat ears & star hairclip
    $side = [Math]::Min($srcImg.Width, $srcImg.Height)
    $cropX = [int](($srcImg.Width - $side) / 2)
    $cropY = 0
    $srcRect = New-Object System.Drawing.Rectangle($cropX, $cropY, $side, $side)
    $g.DrawImage($srcImg, $clipRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)
    $g.ResetClip()
    $srcImg.Dispose()
    $borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 167, 139, 250), 2.5)
    $g.DrawPath($borderPen, $clipPath)
    $borderPen.Dispose()
} else {
    $fallbackBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 167, 139, 250))
    $g.FillPath($fallbackBrush, $clipPath)
}
$g.Dispose()

# Save as PNG-encoded ICO file (supported natively since Windows Vista/10/11)
$pngStream = New-Object System.IO.MemoryStream
$bmp.Save($pngStream, [System.Drawing.Imaging.ImageFormat]::Png)
$pngBytes = $pngStream.ToArray()
$pngStream.Dispose()
$bmp.Dispose()

$icoStream = [System.IO.File]::Open($icoPath, [System.IO.FileMode]::Create)
$bw = New-Object System.IO.BinaryWriter($icoStream)
$bw.Write([UInt16]0)   # Reserved
$bw.Write([UInt16]1)   # Type: Icon
$bw.Write([UInt16]1)   # Count: 1 image
$bw.Write([Byte]64)    # Width
$bw.Write([Byte]64)    # Height
$bw.Write([Byte]0)     # Color count
$bw.Write([Byte]0)     # Reserved
$bw.Write([UInt16]1)   # Planes
$bw.Write([UInt16]32)  # BitCount
$bw.Write([UInt32]$pngBytes.Length)
$bw.Write([UInt32]22)  # Offset to image data
$bw.Write($pngBytes)
$bw.Flush()
$bw.Close()
$icoStream.Close()

try {
    Get-Process -Name 'FrameGuard' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 300
} catch {}
try {
    Copy-Item $icoPath (Join-Path $distDir 'FrameGuard.ico') -Force -ErrorAction SilentlyContinue
} catch {}

# 2. Collect all C# source files under src/
$sources = Get-ChildItem (Join-Path $root 'src') -Recurse -Filter '*.cs' | Select-Object -ExpandProperty FullName
Write-Output ("Compiling {0} source files -> {1}" -f $sources.Count, $exePath)

$refs = @(
    "$fxDir\System.dll",
    "$fxDir\System.Core.dll",
    "$fxDir\System.Drawing.dll",
    "$fxDir\System.Windows.Forms.dll",
    "$fxDir\System.Web.Extensions.dll",
    "$fxDir\System.Xaml.dll",
    "$wpfDir\WindowsBase.dll",
    "$wpfDir\PresentationCore.dll",
    "$wpfDir\PresentationFramework.dll"
)

$cscArgs = @(
    '/nologo',
    '/target:winexe',
    '/platform:x64',
    '/optimize+',
    '/utf8output',
    "/out:$exePath",
    "/win32icon:$icoPath",
    "/win32manifest:$manifestPath"
)
foreach ($r in $refs) { $cscArgs += "/r:$r" }

# Embed ALL AI avatars, Jiqimao chibi switches, mascots, and FrameGuard.ico directly inside FrameGuard.exe!
$embedFiles = @(
    'FrameGuard.ico',
    'jiqimao_portrait.jpg',
    'jiqimao_chibi.jpg',
    'jiqimao_switch_on.png',
    'jiqimao_switch_off.png',
    'ai_deepseek.png',
    'ai_deepseek_mascot.png',
    'ai_gpt.png',
    'ai_claude.png',
    'ai_doubao.png',
    'ai_grok.png',
    'ai_grok_mascot.png'
)
foreach ($ef in $embedFiles) {
    $fp = Join-Path $assetsDir $ef
    if (Test-Path $fp) {
        $cscArgs += "/resource:$fp,$ef"
    }
}

foreach ($s in $sources) { $cscArgs += $s }

try {
    Get-ChildItem $distDir -Filter 'FrameGuard.old*.exe' -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue
    if (Test-Path $exePath) {
        $oldName = "FrameGuard.old_" + [DateTime]::Now.ToString("HHmmss") + ".exe"
        Rename-Item -Path $exePath -NewName $oldName -Force -ErrorAction SilentlyContinue
    }
} catch {}

& $csc @cscArgs
if ($LASTEXITCODE -ne 0) {
    throw "csc.exe failed with exit code $LASTEXITCODE"
}

$fi = Get-Item $exePath
Write-Output ("BUILD SUCCEEDED: {0} ({1:N0} bytes)" -f $fi.FullName, $fi.Length)
