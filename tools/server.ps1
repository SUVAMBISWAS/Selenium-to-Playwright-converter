param (
    [int]$Port = 8080,
    [string]$Directory = "e:\AI testing academy project\selenium to playwright converter\ui"
)

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()

Write-Host "[INFO] Server is live at http://localhost:$Port/"
Write-Host "[INFO] Serving files from: $Directory"

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $localPath = $request.Url.LocalPath
        if ($localPath -eq "/") { $localPath = "/index.html" }
        
        $trimmedPath = $localPath.TrimStart("/")
        $filePath = Join-Path $Directory $trimmedPath
        
        if (Test-Path $filePath -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $extension = [System.IO.Path]::GetExtension($filePath).ToLower()
            
            if ($extension -eq ".html") { $response.ContentType = "text/html" }
            elseif ($extension -eq ".css") { $response.ContentType = "text/css" }
            elseif ($extension -eq ".js") { $response.ContentType = "application/javascript" }
            else { $response.ContentType = "text/plain" }
            
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
        }
        else {
            $response.StatusCode = 404
        }
        $response.Close()
    }
}
finally {
    $listener.Stop()
}
