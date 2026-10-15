#Requires -Version 5.1
# Étape 1 — Réseau Docker + PostgreSQL + MinIO
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent

Write-Host "==> [1/5] Fondations : réseau + PostgreSQL + MinIO"
Set-Location $root

docker compose -f shared/network/docker-compose.yaml up -d
docker compose -f postgresql/docker-compose.yaml up -d
docker compose -f minio/docker-compose.yaml up -d

Write-Host ""
Write-Host "Attente PostgreSQL (30 s)..."
Start-Sleep -Seconds 30

$pgReady = docker exec postgres pg_isready -U postgres 2>&1
Write-Host "PostgreSQL : $pgReady"
Write-Host ""
Write-Host "Fondations OK. Enchaîner avec : .\install\02-init-databases.ps1"
