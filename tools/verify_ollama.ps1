$baseUrl = "http://localhost:11434"
$model = "gemma3:1b"

Write-Host "Connecting to Ollama at $baseUrl with model $model..."

try {
    $body = @{
        model = $model
        prompt = "Hello! Reply with 'OLLAMA_OK' if you can hear me."
        stream = $false
    } | ConvertTo-Json

    $response = Invoke-RestMethod -Uri "$baseUrl/api/generate" -Method Post -Body $body -ContentType "application/json" -TimeoutSec 20
    
    if ($response.response -match "OLLAMA_OK") {
        Write-Host "✅ Handshake successful: Ollama is responding correctly."
        exit 0
    } else {
        Write-Host "⚠️ Unexpected response: $($response.response)"
        exit 1
    }
} catch {
    Write-Host "❌ Connection error: $_"
    exit 1
}
