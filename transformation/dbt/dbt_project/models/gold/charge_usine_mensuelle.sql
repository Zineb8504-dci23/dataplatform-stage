{{ config(tags=['gold']) }}

with mensuel_usine as (
    select
        c.annee,
        c.mois,
        f.usine_id,
        sum(f.forecast_qty) as forecast_usine
    from {{ ref('fct_forecasts') }} f
    join {{ ref('dim_calendrier') }} c on f.date_id = c.date_id
    group by c.annee, c.mois, f.usine_id
),

total_mensuel as (
    select
        annee,
        mois,
        sum(forecast_usine) as forecast_total
    from mensuel_usine
    group by annee, mois
)

select
    m.annee,
    m.mois,
    m.usine_id,
    m.forecast_usine,
    t.forecast_total,
    round(100.0 * m.forecast_usine / nullif(t.forecast_total, 0), 2) as pct_du_total
from mensuel_usine m
join total_mensuel t
    on m.annee = t.annee and m.mois = t.mois
order by m.annee, m.mois, m.usine_id