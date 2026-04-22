with int_tripdata_unioned as (
    select * from {{ref('int_tripdata_unioned')}}
), vendor as(
select distinct 
vendor_id,
{{get_vendor_name('vendor_id')}} as vendor_name 
from int_tripdata_unioned)
select * from vendor