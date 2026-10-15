"""Pipeline Forecasts : ingestion CSV → dbt transformation (Bronze/Silver/Gold)."""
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
    dag_id="forecasts_pipeline",
    default_args=default_args,
    description="Ingestion CSV → dbt bronze/silver/gold forecasts",
    schedule="@daily",
    start_date=datetime(2026, 1, 1),
    catchup=False,
    tags=["forecasts", "dbt", "medallion"],
) as dag:

    ingest_csv = BashOperator(
    task_id="ingest_csv_to_bronze",
    bash_command=(
        "docker exec postgres psql -U postgres -d dataplatform -c "
        "'TRUNCATE bronze.raw_forecasts;' && "
        "docker exec postgres psql -U postgres -d dataplatform -c "
        "\"\\copy bronze.raw_forecasts FROM '/tmp/complete_df_daily.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');\""
    ),
)

    dbt_build = BashOperator(
        task_id="dbt_build_forecasts",
        bash_command="docker exec dbt /entrypoint.sh build --select stg_forecasts+",
    )

    ingest_csv >> dbt_build