select 
payment_type,
description
from {{ref('payment_type_lookup')}}