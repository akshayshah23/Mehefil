param([int]$StartPort = 8080)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$listener = New-Object System.Net.HttpListener
$Port = $null

for ($p = $StartPort; $p -le ($StartPort + 10); $p++) {
    try {
        $listener.Prefixes.Clear()
        $listener.Prefixes.Add("http://127.0.0.1:$p/")
        $listener.Start()
        $Port = $p
        break
    } catch {
        # Try the next port if this one is already in use.
    }
}

if ($null -eq $Port) {
    Write-Host ""
    Write-Host "Could not find a free local port from $StartPort to $($StartPort + 10)." -ForegroundColor Red
    Write-Host "Close any old Daru Wala server windows and try again." -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Yellow
Write-Host "        DARU WALA - MEHFIL v6" -ForegroundColor Yellow
Write-Host "============================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Server running at:" -ForegroundColor Cyan
Write-Host "http://127.0.0.1:$Port/" -ForegroundColor Green
Write-Host ""
Write-Host "If 8080 was busy, v6 automatically selected port $Port."
Write-Host "Keep this window open while using the website."
Write-Host "Press Ctrl+C to stop."
Write-Host ""

Start-Process "http://127.0.0.1:$Port/"

$mime = @{
  ".html" = "text/html; charset=utf-8"
  ".css"  = "text/css; charset=utf-8"
  ".js"   = "application/javascript; charset=utf-8"
  ".json" = "application/json; charset=utf-8"
  ".png"  = "image/png"
  ".jpg"  = "image/jpeg"
  ".jpeg" = "image/jpeg"
  ".svg"  = "image/svg+xml"
  ".ico"  = "image/x-icon"
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        try {
            $path = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath)
            if ($path -eq "/") { $path = "/index.html" }

            $relative = $path.TrimStart("/") -replace "/", "\"
            $file = Join-Path $Root $relative

            $rootFull = [IO.Path]::GetFullPath($Root)
            $fileFull = [IO.Path]::GetFullPath($file)

            if ((Test-Path $fileFull -PathType Leaf) -and
                $fileFull.StartsWith($rootFull, [StringComparison]::OrdinalIgnoreCase)) {

                $bytes = [IO.File]::ReadAllBytes($fileFull)
                $ext = [IO.Path]::GetExtension($fileFull).ToLower()

                if ($mime.ContainsKey($ext)) {
                    $context.Response.ContentType = $mime[$ext]
                } else {
                    $context.Response.ContentType = "application/octet-stream"
                }

                $context.Response.StatusCode = 200
                $context.Response.ContentLength64 = $bytes.Length
                $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
            } else {
                $body = [Text.Encoding]::UTF8.GetBytes("404 - Not Found")
                $context.Response.StatusCode = 404
                $context.Response.ContentLength64 = $body.Length
                $context.Response.OutputStream.Write($body, 0, $body.Length)
            }
        } catch {
            $body = [Text.Encoding]::UTF8.GetBytes("500 - Server Error")
            $context.Response.StatusCode = 500
            $context.Response.ContentLength64 = $body.Length
            $context.Response.OutputStream.Write($body, 0, $body.Length)
        } finally {
            $context.Response.OutputStream.Close()
        }
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
