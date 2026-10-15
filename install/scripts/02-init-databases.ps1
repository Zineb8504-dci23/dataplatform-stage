#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Stop"

Write-Host "==> [2/5] Base Airflow"
Get-Content "$Root\orchestration\airflow\scripts\init_airflow_db.sql" | docker exec -i postgres psql -U postgres

Write-Host "==> [2/5] Base Superset"
Get-Content "$Root\analytics\superset\scripts\init_superset_db.sql" | docker exec -i postgres psql -U postgres

Write-Host "==> [2/5] Bases OpenMetadata"
Get-Content "$Root\governance\openmetadata\scripts\init_openmetadata_db.sql" | docker exec -i postgres psql -U postgres

Write-Host "==> [2/5] Bases applicatives initialisées."
