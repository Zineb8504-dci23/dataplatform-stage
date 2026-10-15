# Superset + Trino

## Problème `TrinoEngineSpec`

L'image officielle `apache/superset` **n'inclut pas** le driver Trino.
L'image custom `dataplatform/superset:4.0.2` installe :

- `sqlalchemy-trino`
- `trino`

```powershell
cd analytics/superset
docker compose build
docker compose up -d
```

## URIs — ne pas confondre

| Usage | URI |
|-------|-----|
| Métadonnées Superset (interne) | `postgresql+psycopg2://superset:superset123@postgres:5432/superset` |
| **Trino dans Superset UI** | `trino://trino:8080/minio/gold` |
| Trino depuis l'hôte (DBeaver, CLI) | `trino://localhost:8088/minio/gold` |

> **Important** : dans Settings → Database, Superset exécute les requêtes **depuis le conteneur**.
> `localhost:8088` ne fonctionne **pas** — utiliser `trino:8080`.

## Connexion pré-configurée

Au démarrage, la connexion **Trino MinIO Gold** est créée automatiquement.

Vérification :

```powershell
docker exec superset superset set-database-uri -d "Trino MinIO Gold" -u "trino://trino:8080/minio/gold" -s
```

## UI

- Superset : http://localhost:8089 — admin / admin
- SQL Lab → Database : **Trino MinIO Gold**
- Exemple : `SELECT * FROM dim_customers`
