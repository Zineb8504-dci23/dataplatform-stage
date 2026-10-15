{{ config(tags=['silver']) }}

select distinct
    forecast_date as date_id,
    extract(year from forecast_date)::int as annee,
    extract(month from forecast_date)::int as mois,
    extract(quarter from forecast_date)::int as trimestre,
    extract(day from forecast_date)::int as jour,
    trim(to_char(forecast_date, 'Day')) as jour_semaine,
    trim(to_char(forecast_date, 'Month')) as nom_mois
from {{ ref('stg_forecasts') }}