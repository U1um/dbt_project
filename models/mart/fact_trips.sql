with cleantrips as(
    SELECT 
    trip_id,
    vendor_id,
    pickup_location_id,
    dropoff_location_id,
    payment_type as payment_type_id,

    pickup_datetime,
    dropoff_datetime,

    date_diff('second', pickup_datetime, dropoff_datetime) as trip_duration_seconds,
    passenger_count,

    trip_distance,
    fare_amount,
    (extra + mta_tax + improvement_surcharge) as taxes_and_fees,
    tip_amount,
    tolls_amount,
    total_amount,

    FROM {{ ref('int_tripdata_cleaned') }}
)select * from cleantrips