"""Healthcheck des services de la Data Platform."""
from datetime import datetime, timedelta

from airflow import DAG
from airflow.operators.bash import BashOperator

with DAG(
    dag_id="platform_healthcheck",
    start_date=datetime(2026, 1, 1),
    schedule="@hourly",
    catchup=False,
    tags=["monitoring"],
) as dag:

    check_minio = BashOperator(
        task_id="check_minio",
        bash_command="curl -sf http://minio:9000/minio/health/live",
    )

    check_trino = BashOperator(
        task_id="check_trino",
        bash_command="curl -sf http://trino:8080/v1/info",
    )

    check_spark = BashOperator(
        task_id="check_spark",
        bash_command="curl -sf http://spark-master:8080",
    )

    [check_minio, check_trino, check_spark]
