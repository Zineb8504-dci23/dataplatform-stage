#Requires -Version 5.1
<#
.SYNOPSIS
  Installation complète de la Data Platform sur une nouvelle machine.

.EXAMPLE
  .\install\install.ps1
  .\install\install.ps1 -SkipOptional
  .\install\install.ps1 -PlainHttp
#>
param(
    [switch]$SkipOptional,
    [switch]$PlainHttp
)

$ErrorActionPreference = "Stop"
$installDir = $PSScriptRoot
$root = Split-Path $installDir -Parent

Write-Host "========================================"
Write-Host " Data Platform — Installation"
Write-Host " Racine : $root"
Write-Host "========================================"
Write-Host ""

& "$installDir\scripts\01-foundation.ps1" -Root $root
& "$installDir\scripts\02-init-databases.ps1" -Root $root

if ($PlainHttp) {
    & "$installDir\scripts\03-deploy.ps1" -Root $root -PlainHttp
} else {
    & "$installDir\scripts\03-deploy.ps1" -Root $root
}

if (-not $SkipOptional) {
    & "$installDir\scripts\04-optional-services.ps1" -Root $root
}

Write-Host ""
Write-Host "==> Post-install : tables Trino (Medallion)"
& "$installDir\scripts\05-register-trino-tables.ps1" -Root $root

Write-Host ""
Write-Host "========================================"
Write-Host " Installation terminée."
if (-not $PlainHttp) {
    Write-Host " Importer le CA : $root\security\tls\certs\ca.crt"
}
Write-Host " Voir install\README.md pour les URLs et identifiants."
Write-Host "========================================"
