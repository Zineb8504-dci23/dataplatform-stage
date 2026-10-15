#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Continue"

Write-Host "==> [5/5] Enregistrement tables Medallion dans Trino"

$sqlFile = "$Root\compute\trino\scripts\register_tables.sql"
if (-not (Test-Path $sqlFile)) {
    Write-Warning "Fichier introuvable : $sqlFile"
    return
}

$running = docker ps --filter "name=trino" --format "{{.Names}}" 2>$null
if (-not $running) {
    Write-Warning "Conteneur trino non démarré — ignorer ou relancer après deploy."
    return
}

# Trino CLI dans le conteneur (HTTP interne ou HTTPS selon config)
$result = docker exec trino trino --execute "SHOW SCHEMAS FROM minio" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Warning "Trino pas encore prêt. Relancer manuellement :"
    Write-Host "  Get-Content compute\trino\scripts\register_tables.sql | docker exec -i trino trino"
    return
}

Get-Content $sqlFile | docker exec -i trino trino 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "==> Tables minio.bronze / silver / gold enregistrées."
} else {
    Write-Warning "Enregistrement partiel ou échoué — vérifier les buckets MinIO et relancer."
}
