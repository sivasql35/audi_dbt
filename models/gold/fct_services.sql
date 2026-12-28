{{
    config(
        materialized='incremental',
        unique_key = 'SERVICE_ID'
    )
}}
select 
    SERVICE_ID
    ,CUSTOMER_ID
    ,VEHICLE_ID
    ,SERVICE_DATE
    ,SERVICE_TYPE
    ,SERVICE_COST
    ,SERVICE_CENTER
    ,STATUS
    ,CURRENT_TIMESTAMP() AS LOADED_AT
from {{ ref('stg_services') }}

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where SERVICE_DATE > (select max(SERVICE_DATE) from {{ this }}) 
{% endif %}