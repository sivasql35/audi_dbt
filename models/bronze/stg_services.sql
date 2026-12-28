with 

source as (

    select * from {{ source('audi', 'raw_service_records') }}

),

renamed as (

    select
        TRIM(SERVICE_ID) AS SERVICE_ID,
        TRIM(CUSTOMER_ID) AS CUSTOMER_ID,
        TRIM(vehicle_id) AS vehicle_id,
        TRY_TO_DATE(SERVICE_DATE, 'DD-MM-YY') AS SERVICE_DATE,
        INITCAP(TRIM(SERVICE_TYPE))    AS SERVICE_TYPE,
        COALESCE(SERVICE_COST, 0) AS SERVICE_COST,
        INITCAP(TRIM(SERVICE_CENTER)) SERVICE_CENTER,
        UPPER(TRIM(STATUS)) AS STATUS,
        CURRENT_TIMESTAMP() LOADED_AT,
        CURRENT_USER() LOADED_BY
    from source
    where SERVICE_ID is not null 
      and CUSTOMER_ID is not null
      and vehicle_id is not null
      and TRY_TO_DATE(SERVICE_DATE, 'DD-MM-YY') is not null

),
dedup as (
    select * from renamed
    qualify row_number() over(partition by SERVICE_ID order by service_date desc) =1
)
select * from dedup