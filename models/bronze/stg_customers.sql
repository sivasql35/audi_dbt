with 
source as (
    select * from {{ source('audi', 'raw_customers') }}
),

renamed as (
    select 
        TRIM(CUSTOMER_ID)           AS CUSTOMER_ID,
        INITCAP(TRIM(FIRST_NAME))   AS FIRST_NAME,
        INITCAP(TRIM(LAST_NAME))    AS LAST_NAME,
        LOWER(TRIM(EMAIL))          AS EMAIL,
        REGEXP_REPLACE(PHONE, '^[0-9]','')          AS PHONE,
        INITCAP(TRIM(CITY))         AS CITY,
        UPPER(TRIM(STATE))          AS STATE,
        UPPER(TRIM(LOYALTY_TIER))   AS LOYALTY_TIER,
        TRY_TO_DATE(REGISTRATION_DATE, 'DD-MM-YY')  AS REGISTRATION_DATE,
        CURRENT_TIMESTAMP()         AS LOADED_AT,
        CURRENT_USER()              AS LOADED_BY
    from source
    where customer_id is not null
      and email is not null
),

dedup as (
    select * from renamed
    qualify row_number() over(partition by customer_id order by REGISTRATION_DATE desc) = 1
)

select * from dedup