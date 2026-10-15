#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Stop"

Write-Host "==> [1/5] Vérification Docker"
docker version | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "Docker n'est pas disponible. Installez Docker Desktop puis relancez."
}

Write-Host "==> [1/5] Réseau Docker partagé"
docker compose -f "$Root\shared\network\docker-compose.yaml" up -d

Write-Host "==> [1/5] PostgreSQL"
docker compose -f "$Root\postgresql\docker-compose.yaml" up -d

Write-Host "==> [1/5] MinIO"
docker compose -f "$Root\minio\docker-compose.yaml" up -d

Write-Host "==> Attente PostgreSQL (30 s)..."
Start-Sleep -Seconds 30

$ready = docker exec postgres pg_isready -U postgres 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Warning "PostgreSQL pas encore prêt — attendre et relancer 02-init-databases.ps1 si besoin."
} else {
    Write-Host "PostgreSQL : OK"
}

Write-Host "==> [1/5] Fondations terminées."
