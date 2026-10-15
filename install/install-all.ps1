#Requires -Version 5.1
# Installation complète Data Platform (HTTPS)
$ErrorActionPreference = "Stop"
$installDir = $PSScriptRoot

Write-Host "========================================"
Write-Host "  Data Platform — Installation complète"
Write-Host "========================================"
Write-Host ""

& "$installDir\01-fondations.ps1"
& "$installDir\02-init-databases.ps1"
& "$installDir\03-deploy-tls.ps1"
& "$installDir\04-services-optionnels.ps1"
& "$installDir\05-register-trino-tables.ps1"

Write-Host ""
Write-Host "========================================"
Write-Host "  Installation terminée"
Write-Host "========================================"
Write-Host ""
Write-Host "URLs HTTPS :"
Write-Host "  OpenMetadata : https://localhost:8585"
Write-Host "  Superset     : https://localhost:8089"
Write-Host "  Airflow      : https://localhost:8085"
Write-Host "  Trino        : https://localhost:8088"
Write-Host "  MinIO        : https://localhost:9001"
Write-Host ""
Write-Host "Importer le CA : $(Split-Path $installDir -Parent)\security\tls\certs\ca.crt"
