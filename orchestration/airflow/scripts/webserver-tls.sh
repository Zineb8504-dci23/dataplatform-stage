#!/bin/bash
set -eu
TLS_DIR="/tmp/dataplatform-tls"
mkdir -p "${TLS_DIR}"
cp /certs-src/platform.crt "${TLS_DIR}/platform.crt"
cp /certs-src/platform.key "${TLS_DIR}/platform.key"
chmod a+r "${TLS_DIR}"/*
export AIRFLOW__WEBSERVER__WEB_SERVER_SSL_CERT="${TLS_DIR}/platform.crt"
export AIRFLOW__WEBSERVER__WEB_SERVER_SSL_KEY="${TLS_DIR}/platform.key"
exec /entrypoint webserver
