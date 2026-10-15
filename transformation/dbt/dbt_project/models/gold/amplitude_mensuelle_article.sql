{{ config(tags=['gold']) }}

with mensuel_article as (
    select
        c.annee,
        c.mois,
        f.article_id,
        sum(f.forecast_qty) as forecast_mensuel
    from {{ ref('fct_forecasts') }} f
    join {{ ref('dim_calendrier') }} c on f.date_id = c.date_id
    group by c.annee, c.mois, f.article_id
)

select
    article_id,
    max(forecast_mensuel) as forecast_max,
    min(forecast_mensuel) as forecast_min,
    max(forecast_mensuel) - min(forecast_mensuel) as amplitude
from mensuel_article
group by article_id
order by amplitude desc