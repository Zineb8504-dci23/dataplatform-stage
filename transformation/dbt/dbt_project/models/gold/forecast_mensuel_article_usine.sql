{{ config(tags=['gold']) }}

select
    c.annee,
    c.mois,
    f.article_id,
    f.usine_id,
    sum(f.forecast_qty) as forecast_mensuel
from {{ ref('fct_forecasts') }} f
join {{ ref('dim_calendrier') }} c on f.date_id = c.date_id
group by c.annee, c.mois, f.article_id, f.usine_id
order by c.annee, c.mois, f.article_id, f.usine_id