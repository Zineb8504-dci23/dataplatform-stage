#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Stop"

Write-Host "==> [4/5] dbt"
docker compose -f "$Root\transformation\dbt\docker-compose.yaml" up -d

Write-Host "==> [4/5] Dremio"
docker compose -f "$Root\compute\dremio\docker-compose.yaml" up -d

Write-Host "==> [4/5] Monitoring (Prometheus + Grafana)"
docker compose -f "$Root\monitoring\docker-compose.yaml" up -d

Write-Host "==> [4/5] Services optionnels démarrés."
