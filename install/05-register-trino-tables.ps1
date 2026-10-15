#Requires -Version 5.1
# Étape 5 — Enregistrement des tables externes Medallion dans Trino (optionnel)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent

Write-Host "==> [5/5] Enregistrement tables Trino (minio bronze/silver/gold)"

if (-not (docker ps --filter "name=trino" --format "{{.Names}}" 2>$null)) {
    Write-Error "Conteneur trino absent. Lancer d'abord .\install\03-deploy-tls.ps1"
}

# Via API HTTPS Trino (auth basic)
$sql = Get-Content "$root\compute\trino\scripts\register_tables.sql" -Raw
$statements = $sql -split ';' | Where-Object { $_.Trim() -and $_ -notmatch '^\s*--' }

foreach ($stmt in $statements) {
    $q = $stmt.Trim()
    if ($q.Length -lt 5) { continue }
    Write-Host "  -> $($q.Substring(0, [Math]::Min(60, $q.Length)))..."
    curl.exe -sk -u "trino:trino2026" `
        -H "Content-Type: text/plain" `
        -X POST "https://localhost:8088/v1/statement" `
        -d $q 2>$null | Out-Null
    Start-Sleep -Seconds 2
}

Write-Host ""
Write-Host "Tables Trino enregistrées. Vérifier : https://localhost:8088"
