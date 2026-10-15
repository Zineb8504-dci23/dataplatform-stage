import os
from urllib.parse import quote_plus

SECRET_KEY = os.environ.get("SUPERSET_SECRET_KEY", "change_me")

# --- Métadonnées Superset (PostgreSQL interne) ---
_user = os.environ.get("POSTGRES_USER", "postgres")
_password = quote_plus(os.environ.get("POSTGRES_PASSWORD", "postgres"))
_host = os.environ.get("POSTGRES_HOST", "postgres")
_port = os.environ.get("POSTGRES_PORT", "5432")
_db = os.environ.get("SUPERSET_DB", "superset")

SQLALCHEMY_DATABASE_URI = os.environ.get(
    "SQLALCHEMY_DATABASE_URI",
    f"postgresql+psycopg2://{_user}:{_password}@{_host}:{_port}/{_db}",
)

FEATURE_FLAGS = {
    "ENABLE_TEMPLATE_PROCESSING": True,
}

WTF_CSRF_ENABLED = True

# --- Trino (source de données) ---
# IMPORTANT : Superset exécute les requêtes depuis le conteneur Docker.
# Utiliser trino:8080 (pas localhost:8088) dans l'URI.
_trino_host = os.environ.get("TRINO_HOST", "trino")
_trino_port = os.environ.get("TRINO_PORT", "8080")
_trino_catalog = os.environ.get("TRINO_CATALOG", "minio")
_trino_schema = os.environ.get("TRINO_SCHEMA", "gold")
_trino_user = os.environ.get("TRINO_USER", "")
_trino_password = quote_plus(os.environ.get("TRINO_PASSWORD", ""))

if _trino_user:
    _trino_auth = f"{quote_plus(_trino_user)}:{_trino_password}@"
else:
    _trino_auth = ""

TRINO_SQLALCHEMY_URI = os.environ.get(
    "TRINO_SQLALCHEMY_URI",
    f"trino://{_trino_auth}{_trino_host}:{_trino_port}/{_trino_catalog}/{_trino_schema}",
)

# URI affichée dans Settings → Database
TRINO_CONNECTION = {
    "display_name": "Trino MinIO Gold",
    "sqlalchemy_uri": TRINO_SQLALCHEMY_URI,
    "expose_in_sqllab": True,
    "allow_run_async": False,
    "allow_ctas": False,
    "allow_cvas": False,
}
