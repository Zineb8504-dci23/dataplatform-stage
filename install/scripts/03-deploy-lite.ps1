#Requires -Version 5.1
param(
    [string]$Root = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent),
    [switch]$PlainHttp
)

$ErrorActionPreference = "Stop"

if ($PlainHttp) {
    Write-Host "==> [3/3] Déploiement LITE HTTP plain"
    & "$Root\security\scripts\deploy-plain-lite.ps1"
} else {
    Write-Host "==> [3/3] Déploiement LITE HTTPS"
    Write-Host "     Durée estimée : 10-25 min (pull images Docker)"
    & "$Root\security\scripts\deploy-tls-lite.ps1"
}

Write-Host "==> [3/3] Déploiement LITE terminé."
