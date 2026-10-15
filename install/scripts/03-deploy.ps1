#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent),
    [switch]$PlainHttp
)

$ErrorActionPreference = "Stop"

if ($PlainHttp) {
    Write-Host "==> [3/5] Déploiement HTTP plain"
    & "$Root\security\scripts\deploy-plain.ps1"
} else {
    Write-Host "==> [3/5] Déploiement HTTPS (certificats + stack principale)"
    Write-Host "     Durée estimée : 15-45 min (pull images Docker)"
    & "$Root\security\scripts\deploy-tls.ps1"
}

Write-Host "==> [3/5] Déploiement principal terminé."
