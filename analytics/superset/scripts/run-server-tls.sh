#!/bin/bash
set -eu
TLS_DIR="/tmp/dataplatform-tls"
CERT="${TLS_DIR}/platform.crt"
KEY="${TLS_DIR}/platform.key"

exec gunicorn \
    --bind "0.0.0.0:8088" \
    --certfile "${CERT}" \
    --keyfile "${KEY}" \
    --access-logfile "${ACCESS_LOG_FILE:--}" \
    --error-logfile "${ERROR_LOG_FILE:--}" \
    --workers "${SERVER_WORKER_AMOUNT:-4}" \
    --worker-class "${SERVER_WORKER_CLASS:-gthread}" \
    --threads "${SERVER_THREADS_AMOUNT:-20}" \
    --timeout "${GUNICORN_TIMEOUT:-300}" \
    --keep-alive "${GUNICORN_KEEPALIVE:-2}" \
    "superset.app:create_app()"
