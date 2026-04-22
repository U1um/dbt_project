with yellowtrip as(
    select * from {{ ref('stg_yellow_tripdata') }}
),
greentrip as(
    select * from {{ ref('stg_green_tripdata') }}
),
unioned as(
    select * from yellowtrip
    union all
    select * from greentrip
)select * from unioned