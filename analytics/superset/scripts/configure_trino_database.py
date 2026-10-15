"""Configure Trino database connection (HTTPS via engine connect_args)."""
import json
import os

from superset import db
from superset.app import create_app
from superset.models.core import Database

URI = os.environ.get(
    "TRINO_SQLALCHEMY_URI",
    "trino://trino:trino2026@trino:8080/minio/gold?verify=false",
)
NAME = os.environ.get("TRINO_DATABASE_NAME", "Trino MinIO Gold")
EXTRA = {
    "engine_params": {
        "connect_args": {
            "http_scheme": "https",
        }
    }
}


def main() -> None:
    app = create_app()
    with app.app_context():
        database = db.session.query(Database).filter_by(database_name=NAME).one_or_none()
        if database is None:
            database = Database(database_name=NAME)
            db.session.add(database)

        database.set_sqlalchemy_uri(URI)
        database.extra = json.dumps(EXTRA)
        db.session.commit()
        print(f"Configured {NAME}")


if __name__ == "__main__":
    main()
