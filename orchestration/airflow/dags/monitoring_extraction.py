"""Extraction périodique des données de monitoring Airflow."""
from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "dataplatform",
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="monitoring_extraction",
    default_args=default_args,
    description="Extraction des runs Airflow via API vers PostgreSQL",
    schedule="@hourly",
    start_date=datetime(2026, 1, 1),
    catchup=False,
    tags=["monitoring", "airflow-api"],
) as dag:

    extract_monitoring = BashOperator(
        task_id="extract_dag_monitoring",
        bash_command="python /opt/airflow/scripts/extract_dag_monitoring.py",
    )