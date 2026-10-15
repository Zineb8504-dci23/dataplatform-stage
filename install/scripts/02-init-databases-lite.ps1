#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Stop"

Write-Host "==> [2/3] Base Superset"
Get-Content "$Root\analytics\superset\scripts\init_superset_db.sql" | docker exec -i postgres psql -U postgres

Write-Host "==> [2/3] Base dbt (PostgreSQL)"
Get-Content "$Root\transformation\dbt\scripts\init_dbt_postgres_db.sql" | docker exec -i postgres psql -U postgres

Write-Host "==> [2/3] Bases applicatives LITE initialisées."
