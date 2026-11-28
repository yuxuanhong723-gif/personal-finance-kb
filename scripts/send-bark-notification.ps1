param(
    [ValidateSet("configure", "send")]
    [string]$Mode = "send",
    [string]$Endpoint,
    [string]$Title = "Financial Morning Brief",
    [string]$Body,
    [string]$ReportPath
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$configDirectory = Join-Path $PSScriptRoot "..\config"
$credentialPath = Join-Path $configDirectory "bark-endpoint.txt"

if ($Mode -eq "configure") {
    if ([string]::IsNullOrWhiteSpace($Endpoint)) {
        throw "Endpoint is required in configure mode."
    }

    $endpointUri = [Uri]$Endpoint
    if ($endpointUri.Scheme -ne "https" -or $endpointUri.Host -ne "api.day.app") {
        throw "Only an HTTPS api.day.app endpoint is accepted."
    }

    New-Item -ItemType Directory -Path $configDirectory -Force | Out-Null
    Set-Content -LiteralPath $credentialPath -Value $Endpoint -Encoding UTF8 -NoNewline
    Write-Output "Bark endpoint configured in the local project config."
    exit 0
}

if (-not (Test-Path -LiteralPath $credentialPath)) {
    throw "Bark endpoint is not configured."
}

if ([string]::IsNullOrWhiteSpace($Body) -and -not [string]::IsNullOrWhiteSpace($ReportPath)) {
    $report = Get-Content -LiteralPath $ReportPath -Raw -Encoding UTF8
    $summaryMatch = [regex]::Match(
        $report,
        '(?ms)^##\s+.*?\r?\n(?<summary>.*?)(?=^##\s|\z)'
    )

    if ($summaryMatch.Success) {
        $Body = $summaryMatch.Groups["summary"].Value.Trim()
    }
    else {
        $Body = $report.Trim()
    }
}

if ([string]::IsNullOrWhiteSpace($Body)) {
    throw "Body or ReportPath is required in send mode."
}

$maximumBodyLength = 1800
if ($Body.Length -gt $maximumBodyLength) {
    $Body = $Body.Substring(0, $maximumBodyLength).TrimEnd() + "`n`nOpen the Codex task for the complete report."
}

$resolvedEndpoint = (Get-Content -LiteralPath $credentialPath -Raw -Encoding UTF8).Trim()

$payload = @{
    title     = $Title
    body      = $Body
    group     = "financial-morning-brief"
    level     = "active"
    isArchive = "1"
} | ConvertTo-Json -Compress

$response = Invoke-RestMethod `
    -Uri $resolvedEndpoint `
    -Method Post `
    -ContentType "application/json; charset=utf-8" `
    -Body $payload

if ($null -ne $response.code -and [int]$response.code -ne 200) {
    throw "Bark returned code $($response.code)."
}

Write-Output "Bark notification sent successfully."
