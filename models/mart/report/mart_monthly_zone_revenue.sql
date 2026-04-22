with fact_trips as (
    select * from {{ref('fact_trips')}}
),
monthly_zone_revenue as (
    select 
        date_trunc('month', pickup_datetime) as month,

        pickup_location_id,

        count(trip_id) as total_trips,
        sum(fare_amount) as total_fare,
        sum(taxes_and_fees) as total_taxes_and_fees,
        sum(total_amount) as total_revenue,

        round(avg(total_amount), 2) as avg_revenue_per_trip,
        round(avg(trip_duration_seconds), 2) as avg_trip_duration_seconds

    from fact_trips
    group by 1, 2
),
location_dim as (
    select 
        location_id,
        zone
    from {{ref('dim_location')}}
)
select 
m.month,
d.zone,
m.total_trips,
m.total_fare,
m.total_taxes_and_fees,
m.total_revenue,
m.avg_revenue_per_trip,
m.avg_trip_duration_seconds
from monthly_zone_revenue m left join location_dim d
on m.pickup_location_id = d.location_id
order by m.month desc, m.total_revenue desc