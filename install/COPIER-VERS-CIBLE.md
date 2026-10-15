# Checklist — Copie vers machine cible

## Avant la copie (machine source)

- [ ] Vérifier que les `.env` contiennent les bons mots de passe
- [ ] Exclure logs et certificats (voir ci-dessous)

## Copie

**Option A — Git (recommandé)**

```powershell
git clone <url-repo> D:\dataplatform
cd D:\dataplatform
```

**Option B — Robocopy**

```powershell
robocopy D:\SandBox\dataplatform \\MACHINE\C$\dataplatform /MIR `
  /XD .git compute\trino\logs orchestration\airflow\logs security\tls\certs
```

**Option C — Archive zip**

```powershell
# Exclure manuellement logs/ et security/tls/certs/ avant compression
Compress-Archive -Path D:\SandBox\dataplatform -DestinationPath dataplatform.zip
```

## Sur la machine cible

- [ ] Installer Docker Desktop
- [ ] Ouvrir PowerShell en administrateur (recommandé)
- [ ] `cd D:\dataplatform`
- [ ] `.\install\install-all.ps1`
- [ ] Importer `security\tls\certs\ca.crt` dans le navigateur
- [ ] Tester les URLs (voir `install\README.md`)

## Fichiers sensibles à revoir

| Fichier | Contenu |
|---------|---------|
| `postgresql/.env` | Mot de passe Postgres |
| `minio/.env` | Root MinIO |
| `compute/trino/.env` | User Trino |
| `analytics/superset/.env` | Admin Superset |
| `governance/openmetadata/.env` | DB OpenMetadata |
