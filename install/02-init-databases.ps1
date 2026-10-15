#Requires -Version 5.1
# Étape 2 — Création des bases applicatives PostgreSQL (à exécuter une fois)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent

Write-Host "==> [2/5] Init bases PostgreSQL (Airflow, Superset, OpenMetadata)"

if (-not (docker ps --filter "name=postgres" --format "{{.Names}}" 2>$null)) {
    Write-Error "Conteneur postgres absent. Lancer d'abord .\install\01-fondations.ps1"
}

Get-Content "$root\orchestration\airflow\scripts\init_airflow_db.sql" | docker exec -i postgres psql -U postgres
Get-Content "$root\analytics\superset\scripts\init_superset_db.sql" | docker exec -i postgres psql -U postgres
Get-Content "$root\governance\openmetadata\scripts\init_openmetadata_db.sql" | docker exec -i postgres psql -U postgres

Write-Host ""
Write-Host "Bases applicatives OK. Enchaîner avec : .\install\03-deploy-tls.ps1"
