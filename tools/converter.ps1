param (
    [string]$SourceCodePath,
    [string]$OutputFileName = 'converted_test.ts'
)

# Load Environment Variables
$envFile = Join-Path $PSScriptRoot '..\.env'
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        if ($_ -match '(.+)=(.+)') {
            $name = $matches[1].Trim()
            $value = $matches[2].Trim()
            Set-Item "Env:$name" $value
        }
    }
}

$baseUrl = $env:OLLAMA_API_BASE
$model = $env:OLLAMA_MODEL

if (-not $SourceCodePath) {
    Write-Host '[ERROR] Source code path not provided.'
    exit 1
}

$sourceCode = Get-Content $SourceCodePath -Raw

$fullPrompt = @"
INSTRUCTION: Convert the following Selenium Java code into Playwright TypeScript.
RULES:
1. Return ONLY the TypeScript code.
2. Use async/await.
3. Use page.locator().
4. No intro or outro.

### INPUT:
$sourceCode

### OUTPUT:
"@

Write-Host '[INFO] Converting Selenium Java to Playwright...'

$bodyObj = @{
    model  = $model
    prompt = $fullPrompt
    stream = $false
}
$bodyJson = $bodyObj | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/api/generate" -Method Post -Body $bodyJson -ContentType 'application/json' -TimeoutSec 300
    $convertedCode = $response.response

    $parentDir = Split-Path -Parent $PSScriptRoot
    $outputDir = Join-Path $parentDir 'output'
    
    if (-not (Test-Path $outputDir)) {
        New-Item -ItemType Directory -Path $outputDir | Out-Null
    }

    $outputPath = Join-Path $outputDir $OutputFileName
    $convertedCode | Out-File -FilePath $outputPath -Encoding utf8

    Write-Host '[SUCCESS] Conversion complete!'
    Write-Host "[INFO] Saved to: $outputPath"
    
}
catch {
    Write-Host "[ERROR] Conversion failed: $($_.Exception.Message)"
}
