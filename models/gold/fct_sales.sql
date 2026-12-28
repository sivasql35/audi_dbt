{{
    config(
        materialized='incremental',
        unique_key = 'SALE_ID'
    )
}}
select 
    SALE_ID
    ,CUSTOMER_ID
    ,VEHICLE_ID
    ,SALE_DATE
    ,SALE_AMOUNT
    ,DISCOUNT_PERCENT
    ,PAYMENT_MODE
    ,SALES_PERSON
    ,NET_SALE_AMOUNT
    ,CURRENT_TIMESTAMP() AS LOADED_AT
from {{ ref('stg_sales') }}

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where SALE_DATE > (select max(SALE_DATE) from {{ this }}) 
{% endif %}