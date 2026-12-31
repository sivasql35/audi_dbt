with 

source as (

    select * from {{ source('audi', 'raw_inventory') }}

),

renamed as (

    select
        TRIM(inventory_id)              as inventory_id ,
        TRIM(vehicle_id)                as vehicle_id,
        INITCAP(TRIM(showroom_city))    as showroom_city,
        COALESCE(stock_qty,0)           as stock_quantity,
        UPPER(TRIM(STATUS))             AS STATUS,
        TRY_TO_DATE(LAST_UPDATED, 'DD-MM-YYYY')       AS LAST_UPDATED,
        CURRENT_TIMESTAMP()             as LOADED_AT,
        CURRENT_USER()                  as LOADED_BY
    from source
    where inventory_id is not null
      and vehicle_id is not null
),

dedup as (
    select * from renamed
    qualify row_number() over(partition by inventory_id order by LAST_UPDATED desc) = 1
)
select * from dedup