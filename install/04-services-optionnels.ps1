#Requires -Version 5.1
# Étape 4 — dbt, Dremio, Monitoring (optionnel)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent

Write-Host "==> [4/5] Services optionnels : dbt, Dremio, Prometheus/Grafana"
Set-Location $root

docker compose -f transformation/dbt/docker-compose.yaml up -d
docker compose -f compute/dremio/docker-compose.yaml up -d
docker compose -f monitoring/docker-compose.yaml up -d

Write-Host ""
Write-Host "Services optionnels OK."
Write-Host "Enchaîner avec : .\install\05-register-trino-tables.ps1 (optionnel)"
