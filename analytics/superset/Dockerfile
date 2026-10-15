FROM apache/superset:4.0.2

USER root

COPY requirements.txt /app/requirements-local.txt
RUN pip install --no-cache-dir -r /app/requirements-local.txt \
    && rm /app/requirements-local.txt

COPY scripts/run-server-tls.sh /app/scripts/run-server-tls.sh
COPY scripts/configure_trino_database.py /app/scripts/configure_trino_database.py
RUN sed -i 's/\r$//' /app/scripts/run-server-tls.sh /app/scripts/configure_trino_database.py \
    && chmod +x /app/scripts/run-server-tls.sh

USER superset
