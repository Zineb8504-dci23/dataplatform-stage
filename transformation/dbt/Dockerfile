FROM python:3.11-slim-bookworm

ARG HADOOP_AWS_VERSION=3.3.4
ARG AWS_SDK_BUNDLE_VERSION=1.11.1026

ENV DEBIAN_FRONTEND=noninteractive \
    DBT_DIR=/usr/app \
    JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 \
    PATH="${JAVA_HOME}/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        openjdk-17-jre-headless \
        curl \
        git \
        gettext-base \
    && mkdir -p /opt/dbt/jars \
    && curl -fsSL -o /opt/dbt/jars/hadoop-aws-${HADOOP_AWS_VERSION}.jar \
         "https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/${HADOOP_AWS_VERSION}/hadoop-aws-${HADOOP_AWS_VERSION}.jar" \
    && curl -fsSL -o /opt/dbt/jars/aws-java-sdk-bundle-${AWS_SDK_BUNDLE_VERSION}.jar \
         "https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/${AWS_SDK_BUNDLE_VERSION}/aws-java-sdk-bundle-${AWS_SDK_BUNDLE_VERSION}.jar" \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR ${DBT_DIR}

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY scripts/entrypoint.sh /entrypoint.sh
COPY config/profiles.yml.template /root/.dbt/profiles.yml.template
COPY dbt_project/ ./dbt_project/

RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["idle"]
