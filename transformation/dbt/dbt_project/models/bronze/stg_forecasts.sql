{{
  config(
    tags=['bronze']
  )
}}

select
    trim(unique_id) as unique_id,
    to_date(trim(ds), 'DD/MM/YYYY') as forecast_date,
    cast(forecast as numeric) as forecast_qty,
    trim(code_article) as article_code,
    trim(usines_source) as usine_code
from {{ source('raw', 'raw_forecasts') }}