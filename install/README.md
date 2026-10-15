# Installation Data Platform sur une nouvelle machine

Guide pour déployer la plateforme sur une machine disposant de l'espace disque et de la RAM nécessaires.

## Prérequis machine cible

| Ressource | Minimum | Recommandé |
|-----------|---------|------------|
| RAM | 16 Go | 32 Go |
| Disque libre | 80 Go | 150 Go+ |
| CPU | 4 cœurs | 8 cœurs |
| OS | Windows 10/11 ou Windows Server | — |
| Logiciels | Docker Desktop + Docker Compose v2 | PowerShell 5.1+ |

### Ports à libérer

`5432`, `8080`, `8085`, `8088`, `8089`, `8585`, `9000`, `9001`, `9047`, `9090`, `3000`, `18080`, `7077`

---

## Quoi copier sur la machine cible ?

Copier **tout le dossier `dataplatform`** (git clone ou zip), **sauf** :

| Exclure | Raison |
|---------|--------|
| `compute/trino/logs/` | Logs runtime |
| `orchestration/airflow/logs/` | Logs runtime |
| `security/tls/certs/*` | Régénérés à l'install |
| Fichiers temporaires (`cookies.txt`, etc.) | Inutiles |

Conserver tous les `docker-compose*.yaml`, `.env`, configs et scripts SQL.

> Vérifier / modifier les mots de passe dans les fichiers `.env` avant un déploiement production.

---

## Installation rapide (tout-en-un)

Depuis la racine du projet :

```powershell
cd D:\dataplatform
.\install\install.ps1
```

Options :

```powershell
# Sans les services optionnels (dbt, dremio, monitoring)
.\install\install.ps1 -SkipOptional

# HTTP plain au lieu de HTTPS
.\install\install.ps1 -PlainHttp
```

Durée estimée : **15–45 min** (téléchargement des images Docker).

---

## Installation LITE (stack minimal)

PostgreSQL, Spark, Superset et dbt uniquement (sans Trino, Airflow, OpenMetadata, Dremio, monitoring).

MinIO est démarré automatiquement : dépendance requise pour Spark et la cible dbt `dev` (lake S3).

```powershell
cd D:\dataplatform
.\install\install-lite.ps1

# HTTP plain
.\install\install-lite.ps1 -PlainHttp
```

Durée estimée : **10–25 min**.

| Étape | Script | Description |
|-------|--------|-------------|
| 1 | `scripts\01-foundation-lite.ps1` | Réseau + PostgreSQL + MinIO |
| 2 | `scripts\02-init-databases-lite.ps1` | Base Superset + base dbt (`dp_dataplatform`) |
| 3 | `scripts\03-deploy-lite.ps1` | Spark + Superset + dbt (HTTPS ou HTTP) |

### URLs stack LITE

| Service | HTTPS | HTTP plain | Login | Mot de passe |
|---------|-------|------------|-------|--------------|
| Superset | https://localhost:8089 | http://localhost:8089 | admin | admin |
| Spark Master | http://localhost:8080 | idem | — | — |
| Spark History | http://localhost:18080 | idem | — | — |
| MinIO Console | https://localhost:9001 | http://localhost:9001 | minio | voir `minio/.env` |
| PostgreSQL | localhost:5432 | idem | postgres | voir `postgresql/.env` |

### dbt (stack LITE)

```powershell
# Cible Spark + lake MinIO (défaut)
docker exec -it dbt dbt run --target dev

# Cible PostgreSQL
docker exec -it dbt dbt run --target postgres
```

Reconstruire l'image dbt après modification de `requirements.txt` ou du `Dockerfile` :

```powershell
cd transformation\dbt
docker compose build dbt
docker compose up -d --force-recreate dbt
```

Le profil dbt se configure dans `config/profiles.yml` (monté dans le conteneur). Les modifications sont prises en compte au prochain `dbt run` sans rebuild.

---

## Installation pas à pas

| Étape | Script | Description |
|-------|--------|-------------|
| 1 | `scripts\01-foundation.ps1` | Réseau Docker + PostgreSQL + MinIO |
| 2 | `scripts\02-init-databases.ps1` | Bases Airflow, Superset, OpenMetadata |
| 3 | `scripts\03-deploy.ps1` | TLS + stack principale (ou HTTP plain) |
| 4 | `scripts\04-optional-services.ps1` | dbt, Dremio, Grafana/Prometheus |
| 5 | Manuel | Certificat CA + tables Trino |

### Étape 1 — Fondations

```powershell
.\install\scripts\01-foundation.ps1
```

### Étape 2 — Bases applicatives (une seule fois)

```powershell
.\install\scripts\02-init-databases.ps1
```

### Étape 3 — Déploiement principal

```powershell
# HTTPS (recommandé)
.\install\scripts\03-deploy.ps1

# ou HTTP plain
.\install\scripts\03-deploy.ps1 -PlainHttp
```

### Étape 4 — Services optionnels

```powershell
.\install\scripts\04-optional-services.ps1
```

### Étape 5 — Post-install

1. **Certificat TLS** (mode HTTPS) : importer `security/tls/certs/ca.crt` dans le navigateur (Autorités racines de confiance).

2. **Tables Trino** (Medallion) :

```powershell
.\install\scripts\05-register-trino-tables.ps1
```

---

## URLs après installation

### Mode HTTPS (défaut)

| Service | URL | Login | Mot de passe |
|---------|-----|-------|--------------|
| OpenMetadata | https://localhost:8585 | admin@open-metadata.org | admin |
| Superset | https://localhost:8089 | admin | admin |
| Airflow | https://localhost:8085 | admin | admin |
| Trino | https://localhost:8088 | trino | trino2026 |
| MinIO Console | https://localhost:9001 | minio | voir `minio/.env` |
| Grafana | http://localhost:3000 | admin | admin |
| Prometheus | http://localhost:9090 | — | — |
| Spark Master | http://localhost:8080 | — | — |
| Dremio | http://localhost:9047 | — | 1er login |

### Mode HTTP plain

Remplacer `https` par `http` sur les ports ci-dessus (8085, 8088, 8089, 8585, 9000, 9001).

---

## Copie sans git (robocopy)

Sur la machine source :

```powershell
robocopy D:\SandBox\dataplatform \\MACHINE_CIBLE\C$\dataplatform /MIR /XD .git compute\trino\logs orchestration\airflow\logs security\tls\certs
```

Puis lancer `.\install\install.ps1` sur la cible.

---

## Dépannage

| Problème | Action |
|----------|--------|
| `dataplatform_network` introuvable | Relancer `01-foundation.ps1` |
| OpenMetadata search error | ES doit être 9.3+ — relancer stack OpenMetadata |
| Certificat navigateur | Importer `security/tls/certs/ca.crt` |
| Reset OpenMetadata | `governance\openmetadata\scripts\reset_openmetadata.ps1` |

Voir aussi : `deployment/README.md`, `security/README.md`.
