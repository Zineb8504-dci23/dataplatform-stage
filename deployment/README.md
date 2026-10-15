# Data Platform — Ordre de démarrage

> **Nouvelle machine** : voir le guide complet dans [`install/README.md`](../install/README.md)  
> Installation automatisée : `.\install\install.ps1`

```powershell
# 1. Réseau
docker compose -f shared/network/docker-compose.yaml up -d

# 2. Fondations
docker compose -f minio/docker-compose.yaml up -d
docker compose -f postgresql/docker-compose.yaml up -d

# 3. Bases applicatives (une fois)
Get-Content orchestration/airflow/scripts/init_airflow_db.sql | docker exec -i postgres psql -U postgres
Get-Content analytics/superset/scripts/init_superset_db.sql | docker exec -i postgres psql -U postgres

# 4. Compute & Transformation
docker compose -f spark/docker-compose.yaml up -d
docker compose -f transformation/dbt/docker-compose.yaml up -d
docker compose -f compute/trino/docker-compose.yaml up -d
docker compose -f compute/dremio/docker-compose.yaml up -d

# 5. Orchestration & Analytics
docker compose -f orchestration/airflow/docker-compose.yaml up -d --build
docker compose -f analytics/superset/docker-compose.yaml up -d

# 6. Monitoring
docker compose -f monitoring/docker-compose.yaml up -d

# 7. Gouvernance (OpenMetadata)
Get-Content governance/openmetadata/scripts/init_openmetadata_db.sql | docker exec -i postgres psql -U postgres
docker compose -f governance/openmetadata/docker-compose.yaml -f governance/openmetadata/docker-compose.plain.yaml up -d
```

## URLs

| Service | URL | Credentials |
|---------|-----|-------------|
| MinIO Console | http://localhost:9001 | minio / .env |
| Spark Master | http://localhost:8080 | — |
| Spark History | http://localhost:18080 | — |
| Trino | http://localhost:8088 | trino / trino2026 |
| Dremio | http://localhost:9047 | setup at first login |
| Airflow | http://localhost:8085 | admin / admin |
| Superset | http://localhost:8089 | admin / admin |
| OpenMetadata | http://localhost:8585 | admin@open-metadata.org / admin (premier login) |
| Prometheus | http://localhost:9090 | — |
| Grafana | http://localhost:3000 | admin / admin |

## TLS (production-like)

```powershell
.\security\scripts\deploy-tls.ps1
```

| Service | URL HTTPS |
|---------|-----------|
| OpenMetadata | https://localhost:8585 |
| Trino | https://localhost:8088 |
| Superset | https://localhost:8089 |
| Airflow | https://localhost:8085 |

## Tests clés

```powershell
docker exec spark-master /opt/spark/scripts/submit-job.sh create_test_table.py
docker exec dbt /entrypoint.sh build
docker exec trino trino --execute "SELECT COUNT(*) FROM minio.gold.dim_customers"
docker exec trino trino --execute "SELECT COUNT(*) FROM postgres.app.customers"
```
