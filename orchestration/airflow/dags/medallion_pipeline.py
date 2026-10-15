"""Pipeline Medallion : Spark ingestion → dbt transformation."""
from datetime import datetime, timedelta

from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "dataplatform",
    "depends_on_past": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="medallion_pipeline",
    default_args=default_args,
    description="Spark bronze → dbt silver/gold",
    schedule="@daily",
    start_date=datetime(2026, 1, 1),
    catchup=False,
    tags=["medallion", "spark", "dbt"],
) as dag:

    spark_postgres_bronze = BashOperator(
        task_id="spark_postgres_to_bronze",
        bash_command=(
            "docker exec spark-master "
            "/opt/spark/scripts/submit-job.sh postgres_to_bronze.py"
        ),
    )

    dbt_transform = BashOperator(
        task_id="dbt_build",
        bash_command="docker exec dbt /entrypoint.sh build",
    )

    spark_postgres_bronze >> dbt_transform
