#Requires -Version 5.1
# Étape 3 — Déploiement TLS + stack principale (MinIO, Trino, Superset, Airflow, Spark, OpenMetadata)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent

Write-Host "==> [3/5] Déploiement HTTPS (deploy-tls.ps1)"
Write-Host "    Durée estimée : 15–45 min (pull images Docker)"
Write-Host ""

& "$root\security\scripts\deploy-tls.ps1"

Write-Host ""
Write-Host "Stack principale OK."
Write-Host "Importer le CA : $root\security\tls\certs\ca.crt"
Write-Host "Enchaîner avec : .\install\04-services-optionnels.ps1"
