"""Extraction des données de monitoring Airflow via l'API REST native,
et stockage dans PostgreSQL (schéma monitoring)."""
import sys
import requests
import psycopg2
from datetime import datetime

AIRFLOW_API_URL = "http://airflow-webserver:8080/api/v1"
AIRFLOW_USER = "admin"
AIRFLOW_PASSWORD = "admin"

PG_CONN = {
    "host": "postgres",
    "port": 5432,
    "dbname": "dataplatform",
    "user": "postgres",
    "password": "@@Azedhrp1226",
}

DAG_IDS = ["forecasts_pipeline"]


def fetch_dag_runs(dag_id: str) -> list:
    url = f"{AIRFLOW_API_URL}/dags/{dag_id}/dagRuns"
    response = requests.get(url, auth=(AIRFLOW_USER, AIRFLOW_PASSWORD))
    response.raise_for_status()
    return response.json().get("dag_runs", [])


def parse_datetime(value):
    if value is None:
        return None
    return datetime.fromisoformat(value.replace("Z", "+00:00"))


def compute_duration(start, end):
    if start is None or end is None:
        return None
    return (end - start).total_seconds()


def upsert_dag_run(cur, run: dict):
    start_date = parse_datetime(run.get("start_date"))
    end_date = parse_datetime(run.get("end_date"))
    duration = compute_duration(start_date, end_date)

    cur.execute(
        """
        INSERT INTO monitoring.airflow_dag_runs
            (dag_id, run_id, state, execution_date, start_date, end_date, duration_seconds)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        ON CONFLICT (dag_id, run_id)
        DO UPDATE SET
            state = EXCLUDED.state,
            end_date = EXCLUDED.end_date,
            duration_seconds = EXCLUDED.duration_seconds,
            extracted_at = now();
        """,
        (
            run["dag_id"],
            run["dag_run_id"],
            run["state"],
            parse_datetime(run.get("execution_date")),
            start_date,
            end_date,
            duration,
        ),
    )


def main():
    conn = psycopg2.connect(**PG_CONN)
    conn.autocommit = True
    cur = conn.cursor()

    total_inserted = 0
    for dag_id in DAG_IDS:
        runs = fetch_dag_runs(dag_id)
        for run in runs:
            upsert_dag_run(cur, run)
            total_inserted += 1
        print(f"{dag_id}: {len(runs)} runs traités")

    cur.close()
    conn.close()
    print(f"SUCCESS: {total_inserted} enregistrements traités au total")


if __name__ == "__main__":
    try:
        main()
    except Exception as exc:
        print(f"FAILED: {exc}", file=sys.stderr)
        sys.exit(1)