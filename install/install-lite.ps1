#Requires -Version 5.1
<#
.SYNOPSIS
  Installation minimale : PostgreSQL, Spark, Superset, dbt.

.EXAMPLE
  .\install\install-lite.ps1
  .\install\install-lite.ps1 -PlainHttp
#>
param(
    [switch]$PlainHttp
)

$ErrorActionPreference = "Stop"
$installDir = $PSScriptRoot
$root = Split-Path $installDir -Parent

Write-Host "========================================"
Write-Host " Data Platform — Installation LITE"
Write-Host " Stack : PostgreSQL, Spark, Superset, dbt"
Write-Host " Racine : $root"
Write-Host "========================================"
Write-Host ""

& "$installDir\scripts\01-foundation-lite.ps1" -Root $root
& "$installDir\scripts\02-init-databases-lite.ps1" -Root $root

if ($PlainHttp) {
    & "$installDir\scripts\03-deploy-lite.ps1" -Root $root -PlainHttp
} else {
    & "$installDir\scripts\03-deploy-lite.ps1" -Root $root
}

Write-Host ""
Write-Host "========================================"
Write-Host " Installation LITE terminée."
if (-not $PlainHttp) {
    Write-Host " Importer le CA : $root\security\tls\certs\ca.crt"
}
Write-Host " Voir install\README.md (section Installation LITE)."
Write-Host "========================================"
