{{ config(tags=['silver']) }}

select distinct
    usine_code as usine_id
from {{ ref('stg_forecasts') }}