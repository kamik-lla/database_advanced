select
    p."year" as "Год",
    p."quarter" as "Квартал",
    coalesce(round(sum(f.amount) filter (where pt.external_id = 211), 2), 0) as "Сумма наличными",
    coalesce(round(sum(f.amount) filter (where pt.external_id = 216), 2), 0) as "Сумма безналичными",
    coalesce(round(sum(f.amount) filter (where pt.external_id not in (211, 216)), 2), 0) as "Прочие суммы",
    coalesce(sum(f.ticket_count), 0) as "Количество чеков"
from fact_sales as f
inner join dim_periods as p on p.id = f.period_id
inner join dim_payment_types as pt on pt.id = f.payment_type_id
group by p."year", p."quarter"
order by p."year", p."quarter";

with monthly_sales as (
    select
        p."year",
        p."month",
        coalesce(round(sum(f.amount) filter (where pt.external_id = 211), 2), 0) as cash_amount,
        coalesce(round(sum(f.amount) filter (where pt.external_id = 216), 2), 0) as cashless_amount
    from fact_sales as f
    inner join dim_periods as p on p.id = f.period_id
    inner join dim_payment_types as pt on pt.id = f.payment_type_id
    where p."year" in (2021, 2022)
    group by p."year", p."month"
)
select
    prev."year" as "Год прошлый",
    prev."month" as "Месяц прошлый",
    curr."year" as "Код текущий",
    curr."month" as "Месяц текущий",
    prev.cash_amount as "Сумма прошлая наличными",
    prev.cashless_amount as "Сумма прошлая безналичными",
    curr.cash_amount as "Сумма текущая наличными",
    curr.cashless_amount as "Сумма текущая безналичными"
from monthly_sales as prev
inner join monthly_sales as curr on curr."month" = prev."month" and curr."year" = 2022
where prev."year" = 2021
order by prev."month";

with yearly_revenue as (
    select
        p."year",
        round(sum(f.amount - f.bank_commission), 2) as revenue
    from fact_sales as f
    inner join dim_periods as p on p.id = f.period_id
    where p."year" in (2021, 2022)
    group by p."year"
)
select
    prev."year" as "Год прошлый",
    prev.revenue as "Итоговая сумма выручки прошлая",
    curr."year" as "Год текущий",
    curr.revenue as "Итоговая сумма выручки текущая"
from yearly_revenue as prev
inner join yearly_revenue as curr on curr."year" = 2022
where prev."year" = 2021;