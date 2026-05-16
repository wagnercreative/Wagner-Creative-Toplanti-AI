# NEXUS - Yerel HTTP sunucusu (localhost:8080)
# Mikrofon izni kalıcı olsun diye file:// yerine http:// kullanmamız gerekiyor.

$port = 8080
$prefix = "http://localhost:$port/"
$root = $PSScriptRoot
if (-not $root) { $root = Split-Path -Parent $MyInvocation.MyCommand.Path }

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)

try {
    $listener.Start()
} catch {
    Write-Host "Sunucu baslatilamadi: $_" -ForegroundColor Red
    Write-Host "Port $port baska bir uygulama tarafindan kullaniliyor olabilir." -ForegroundColor Yellow
    Read-Host "Cikmak icin ENTER"
    exit 1
}

Write-Host ""
Write-Host "  NEXUS yerel sunucu calisiyor" -ForegroundColor Cyan
Write-Host "  Adres: $prefix" -ForegroundColor White
Write-Host "  Klasor: $root" -ForegroundColor DarkGray
Write-Host ""
Write-Host "  Tarayicida acmak icin tarayicini bekle..." -ForegroundColor DarkGray
Write-Host "  Durdur: bu pencereyi kapat veya Ctrl+C" -ForegroundColor DarkGray
Write-Host ""

# Tarayicida ac
Start-Process $prefix

$mimeMap = @{
    '.html' = 'text/html; charset=utf-8'
    '.htm'  = 'text/html; charset=utf-8'
    '.js'   = 'application/javascript; charset=utf-8'
    '.mjs'  = 'application/javascript; charset=utf-8'
    '.css'  = 'text/css; charset=utf-8'
    '.json' = 'application/json; charset=utf-8'
    '.svg'  = 'image/svg+xml'
    '.png'  = 'image/png'
    '.jpg'  = 'image/jpeg'
    '.jpeg' = 'image/jpeg'
    '.gif'  = 'image/gif'
    '.ico'  = 'image/x-icon'
    '.woff' = 'font/woff'
    '.woff2'= 'font/woff2'
    '.mp3'  = 'audio/mpeg'
    '.wav'  = 'audio/wav'
}

while ($listener.IsListening) {
    try {
        $ctx = $listener.GetContext()
    } catch {
        break
    }
    $req = $ctx.Request
    $res = $ctx.Response
    try {
        $path = [System.Uri]::UnescapeDataString($req.Url.AbsolutePath).TrimStart('/')
        if ([string]::IsNullOrEmpty($path)) { $path = 'index.html' }
        $file = Join-Path $root $path

        if ((Test-Path $file -PathType Leaf)) {
            $bytes = [System.IO.File]::ReadAllBytes($file)
            $ext = [System.IO.Path]::GetExtension($file).ToLower()
            $mime = if ($mimeMap.ContainsKey($ext)) { $mimeMap[$ext] } else { 'application/octet-stream' }
            $res.ContentType = $mime
            $res.ContentLength64 = $bytes.Length
            $res.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host "200 $path" -ForegroundColor DarkGreen
        } else {
            $res.StatusCode = 404
            $msg = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found: $path")
            $res.OutputStream.Write($msg, 0, $msg.Length)
            Write-Host "404 $path" -ForegroundColor DarkYellow
        }
    } catch {
        Write-Host "Hata: $_" -ForegroundColor Red
        try { $res.StatusCode = 500 } catch {}
    } finally {
        try { $res.Close() } catch {}
    }
}
