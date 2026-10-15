#!/usr/bin/env bash
set -euo pipefail

mkdir -p /root/.dbt
# profiles.yml is bind-mounted from config/profiles.yml — edits apply on next dbt command

JARS="/opt/dbt/jars/hadoop-aws-3.3.4.jar,/opt/dbt/jars/aws-java-sdk-bundle-1.11.1026.jar"
export PYSPARK_SUBMIT_ARGS="--jars ${JARS} pyspark-shell"

cd "${DBT_DIR}/dbt_project"

case "${1:-idle}" in
  debug)
    exec dbt debug --profiles-dir /root/.dbt
    ;;
  run)
    shift
    exec dbt run --profiles-dir /root/.dbt "$@"
    ;;
  test)
    shift
    exec dbt test --profiles-dir /root/.dbt "$@"
    ;;
  build)
    shift
    exec dbt build --profiles-dir /root/.dbt "$@"
    ;;
  docs)
    shift
    exec dbt docs generate --profiles-dir /root/.dbt "$@"
    ;;
  idle)
    exec tail -f /dev/null
    ;;
  *)
    exec "$@"
    ;;
esac
