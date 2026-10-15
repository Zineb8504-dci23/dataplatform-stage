{# Résolution centralisée Medallion : Spark/MinIO (S3A) ou PostgreSQL (schema.table) #}

{% macro medallion_bucket(layer) -%}
  {{ return(var('lake_' ~ layer ~ '_bucket')) }}
{%- endmacro %}

{% macro relational_path(layer, entity) -%}
  {{ return(layer ~ '.' ~ entity) }}
{%- endmacro %}

{% macro medallion_path(layer, entity) -%}
  {% if target.type == 'postgres' %}
    {{ return(relational_path(layer, entity)) }}
  {% else %}
    {{ return('s3a://' ~ medallion_bucket(layer) ~ '/' ~ entity) }}
  {% endif %}
{%- endmacro %}

{% macro bronze_path(entity) -%}
  {{ return(medallion_path('bronze', entity)) }}
{%- endmacro %}

{% macro silver_path(entity) -%}
  {{ return(medallion_path('silver', entity)) }}
{%- endmacro %}

{% macro gold_path(entity) -%}
  {{ return(medallion_path('gold', entity)) }}
{%- endmacro %}

{% macro sandbox_path(entity) -%}
  {{ return(medallion_path('sandbox', entity)) }}
{%- endmacro %}

{% macro staging_path(entity) -%}
  {{ return(medallion_path('staging', entity)) }}
{%- endmacro %}

{% macro read_parquet(layer, entity) -%}
  {% if target.type == 'postgres' %}
    {{ relational_path(layer, entity) }}
  {% else %}
    parquet.`{{ medallion_path(layer, entity) }}`
  {% endif %}
{%- endmacro %}

{% macro read_staging(entity) -%}
  {% if target.type == 'postgres' %}
    {{ relational_path('app', entity) }}
  {% else %}
    parquet.`{{ medallion_path('staging', entity) }}`
  {% endif %}
{%- endmacro %}

{% macro table_location(layer, entity) -%}
  {{ return(medallion_path(layer, entity)) }}
{%- endmacro %}

{% macro table_storage_options(layer, entity) -%}
  {% if target.type == 'spark' %}
    {{ return({'path': table_location(layer, entity)}) }}
  {% else %}
    {{ return({}) }}
  {% endif %}
{%- endmacro %}
