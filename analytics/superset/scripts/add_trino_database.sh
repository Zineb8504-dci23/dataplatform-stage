#!/bin/bash
# Enregistre la connexion Trino dans Superset après init
set -euo pipefail

URI="${TRINO_SQLALCHEMY_URI:-trino://trino:8080/minio/gold}"
NAME="${TRINO_DB_DISPLAY_NAME:-Trino MinIO Gold}"

superset set-database-uri \
  --database-name "${NAME}" \
  --uri "${URI}" \
  --force || true

echo "Trino database configured: ${NAME} -> ${URI}"
