# dbt — Transformations Medallion (Bronze → Silver → Gold)

## Macros de paths

Les chemins sont centralisés dans `dbt_project/macros/paths.sql` et s'adaptent au **target** :

| Target | Résolution | Exemple |
|--------|------------|---------|
| `dev` (Spark) | MinIO / S3A | `s3a://bronze/customers` |
| `postgres` | schema.table | `bronze.customers` |

| Macro | Spark | PostgreSQL |
|-------|-------|------------|
| `bronze_path('customers')` | `s3a://bronze/customers` | `bronze.customers` |
| `read_bronze('customers')` | `parquet.\`s3a://...\`` | `bronze.customers` |
| `table_location('silver', 'int_customers')` | chemin S3A | `silver.int_customers` |
| `table_storage_options(...)` | `{'path': 's3a://...'}` | `{}` |

## Models

```
models/
├── bronze/     # vues staging (lecture Parquet MinIO)
├── silver/     # tables intermédiaires nettoyées
└── gold/       # dimensions / faits BI-ready
```

## Commandes

```powershell
docker exec dbt /entrypoint.sh debug
docker exec dbt /entrypoint.sh build
docker exec dbt /entrypoint.sh test
```

## Prérequis

Spark cluster actif + données bronze (`spark/jobs`).
