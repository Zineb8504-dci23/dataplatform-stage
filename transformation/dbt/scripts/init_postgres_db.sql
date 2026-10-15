-- Base et schémas pour la cible dbt-postgres
SELECT 'CREATE DATABASE dp_dataplatform'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'dp_dataplatform')\gexec

\c dp_dataplatform

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
CREATE SCHEMA IF NOT EXISTS sandbox;
