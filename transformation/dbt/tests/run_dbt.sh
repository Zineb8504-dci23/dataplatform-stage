#!/usr/bin/env bash
set -euo pipefail
docker exec dbt /entrypoint.sh debug
docker exec dbt /entrypoint.sh build
