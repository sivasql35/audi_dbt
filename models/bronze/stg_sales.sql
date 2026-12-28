
{{
    config(
        materialized='incremental',
        unique_key = 'sale_id'
    )
}}
with 

source as (

    select * from {{ source('audi', 'raw_sales') }}

),

renamed as (

    select
        TRIM(SALE_ID)               AS SALE_ID,
        TRIM(CUSTOMER_ID)           AS CUSTOMER_ID,
        TRIM(vehicle_id)            as vehicle_id,
        TRY_TO_DATE(sale_date, 'DD-MM-YY')  as sale_date,
        COALESCE(SALE_AMOUNT,0)::NUMBER(38,2)     AS SALE_AMOUNT,
        COALESCE(DISCOUNT_PCT,0)::NUMBER(3,2)    AS DISCOUNT_PERCENT,
        INITCAP(TRIM(PAYMENT_MODE)) AS PAYMENT_MODE,
        INITCAP(TRIM(SALESPERSON))  AS SALES_PERSON,

        (COALESCE(SALE_AMOUNT,0) - 
            (COALESCE(SALE_AMOUNT,0) * COALESCE(DISCOUNT_PCT,0)/100))::NUMBER(38,2)
                AS NET_SALE_AMOUNT,
        CASE 
            WHEN COALESCE(SALE_AMOUNT,0) >= 5000000 THEN 'HIGH VALUE'
            WHEN COALESCE(SALE_AMOUNT,0) >= 3000000 THEN 'MEDIUM VALUE'
            ELSE 'LOW VALUE'
        END AS SALE_CATEGORY,

        CURRENT_TIMESTAMP()         as LOADED_AT,
        CURRENT_USER()              as LOADED_BY
    from source
    where
        sale_id is not null and
        customer_id is not null and
        vehicle_id is not null and
        TRY_TO_DATE(sale_date, 'DD-MM-YY')  is not null
),

dedup as (
    select * from renamed
    qualify row_number() over(partition by sale_id order by sale_date desc) = 1
)
select * from dedup

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
   where sale_date > (select max(sale_date) from {{ this }}) 
{% endif %}