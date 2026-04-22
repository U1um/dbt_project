{{ config(
    materialized='table',
    pre_hook="PRAGMA max_temp_directory_size='100GiB'"
) }}
with tripdata_unioned as(
select * 
from {{ref('int_tripdata_unioned')}}
), 
fact_trips as (select 
    {{dbt_utils.generate_surrogate_key([
        'vendor_id',
        'pickup_location_id',
        'dropoff_location_id',
        'payment_type',
        'pickup_datetime',
        'dropoff_datetime',
        'trip_distance',
        'passenger_count',
        'trip_distance',
        'fare_amount',
        'extra',
        'mta_tax',
        'tip_amount',
        'tolls_amount',
        'improvement_surcharge',
        'total_amount'])}} as trip_id,
    vendor_id,
    pickup_location_id,
    dropoff_location_id,
    payment_type,
    pickup_datetime,
    dropoff_datetime,
    passenger_count,
    trip_distance,
    fare_amount,
    extra,
    mta_tax,
    tip_amount,
    tolls_amount,
    improvement_surcharge,
    total_amount
from tripdata_unioned
)
select * from fact_trips
where pickup_datetime >= '2019-01-01' and pickup_datetime < '2021-01-01'
qualify row_number() over (
    partition by
    vendor_id,
    pickup_location_id,
    dropoff_location_id,
    payment_type,
    pickup_datetime,
    dropoff_datetime,
    passenger_count,
    trip_distance,
    fare_amount,
    extra,
    mta_tax,
    tip_amount,
    tolls_amount,
    improvement_surcharge,
    total_amount
) = 1