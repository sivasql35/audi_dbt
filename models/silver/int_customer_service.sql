select 
    sv.SERVICE_ID
,   sv.SERVICE_DATE
,   sv.SERVICE_TYPE
,   sv.SERVICE_COST
,   sv.SERVICE_CENTER
,   sv.STATUS
,   c.CUSTOMER_ID
,   c.FIRST_NAME
,   c.LAST_NAME
,   c.LOYALTY_TIER
,   v.VEHICLE_ID
,   v.model_name
,   v.model_year
from {{ ref('stg_services') }} sv
left join {{ ref('stg_customers') }} c on sv.customer_id = c.customer_id
left join {{ ref('stg_vehicles') }} v on sv.vehicle_id = v.vehicle_id