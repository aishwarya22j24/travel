param(
    [ValidateRange(1, 65535)]
    [int]$Port = 8080,
    [string]$WebRoot = (Join-Path $PSScriptRoot '..\build\web')
)

$webRoot = [System.IO.Path]::GetFullPath($WebRoot)

if (-not (Test-Path -LiteralPath (Join-Path $webRoot 'index.html'))) {
    throw 'Web build not found. Run "flutter build web" from Source-Code first.'
}

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://127.0.0.1:$Port/")
$listener.Start()
Write-Host "Serving Altitude Pack at http://127.0.0.1:$Port/ (Ctrl+C to stop)"

$contentTypes = @{
    '.css'      = 'text/css; charset=utf-8'
    '.html'     = 'text/html; charset=utf-8'
    '.ico'      = 'image/x-icon'
    '.js'       = 'application/javascript'
    '.json'     = 'application/json; charset=utf-8'
    '.map'      = 'application/json'
    '.mjs'      = 'application/javascript'
    '.png'      = 'image/png'
    '.svg'      = 'image/svg+xml'
    '.txt'      = 'text/plain; charset=utf-8'
    '.wasm'     = 'application/wasm'
    '.webmanifest' = 'application/manifest+json'
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()

        if ($context.Request.HttpMethod -notin @('GET', 'HEAD')) {
            $context.Response.StatusCode = 405
            $context.Response.Headers.Add('Allow', 'GET, HEAD')
            $context.Response.Close()
            continue
        }

        $relativePath = [Uri]::UnescapeDataString(
            $context.Request.Url.AbsolutePath.TrimStart('/')
        )
        if ([string]::IsNullOrWhiteSpace($relativePath)) {
            $relativePath = 'index.html'
        }

        $filePath = [System.IO.Path]::GetFullPath(
            (Join-Path $webRoot $relativePath)
        )
        $rootPrefix = $webRoot.TrimEnd(
            [System.IO.Path]::DirectorySeparatorChar
        ) + [System.IO.Path]::DirectorySeparatorChar

        if (-not $filePath.StartsWith(
            $rootPrefix,
            [System.StringComparison]::OrdinalIgnoreCase
        )) {
            $context.Response.StatusCode = 403
            $context.Response.Close()
            continue
        }

        if (-not (Test-Path -LiteralPath $filePath -PathType Leaf)) {
            $context.Response.StatusCode = 404
            $context.Response.Close()
            continue
        }

        $extension = [System.IO.Path]::GetExtension($filePath).ToLowerInvariant()
        if ($contentTypes.ContainsKey($extension)) {
            $context.Response.ContentType = $contentTypes[$extension]
        }
        else {
            $context.Response.ContentType = 'application/octet-stream'
        }

        $stream = [System.IO.File]::OpenRead($filePath)
        try {
            $context.Response.ContentLength64 = $stream.Length
            if ($context.Request.HttpMethod -eq 'GET') {
                $stream.CopyTo($context.Response.OutputStream)
            }
        }
        finally {
            $stream.Dispose()
            $context.Response.Close()
        }
    }
}
finally {
    $listener.Stop()
    $listener.Close()
}
