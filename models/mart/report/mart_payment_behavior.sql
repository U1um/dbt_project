with trips as (
    select * from {{ref('fact_trips')}}
),
payment_dim as (
    select * from {{ref('dim_payment')}}
)
select
p.description as payment_method,
count(t.trip_id) as total_trips,
round(avg(t.fare_amount), 2) as avg_fare_amount,
round(avg(t.tip_amount), 2) as avg_tip_amount,
round(100*avg(t.tip_amount) / nullif(avg(t.fare_amount), 0), 2) as avg_tip_percentage,
round(sum(t.total_amount), 2) as total_revenue,
round(avg(t.total_amount), 2) as avg_transaction_value

from trips as t left join payment_dim as p
on t.payment_type_id = p.payment_type
group by 1
ORDER BY 2 DESC