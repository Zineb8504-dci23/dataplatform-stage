{{ config(tags=['silver']) }}

select
    unique_id,
    forecast_date as date_id,
    article_code as article_id,
    usine_code as usine_id,
    forecast_qty
from {{ ref('stg_forecasts') }}