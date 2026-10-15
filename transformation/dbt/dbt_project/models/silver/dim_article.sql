{{ config(tags=['silver']) }}

select distinct
    article_code as article_id
from {{ ref('stg_forecasts') }}