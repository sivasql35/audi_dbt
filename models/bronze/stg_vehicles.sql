with 
source as (
    select * from {{ source('audi', 'raw_vehicles') }}
),

renamed as (
    select
        TRIM(vehicle_id)            as vehicle_id,
        INITCAP(TRIM(model_name))   as model_name,
        model_year                  as model_year,
        INITCAP(TRIM(variant))      as variant,
        INITCAP(TRIM(fuel_type))    as fuel_type,
        COALESCE(ex_showroom_price,0)     as ex_showroom_price,
        INITCAP(TRIM(body_type))    as body_type,
        UPPER(TRIM(transmission))   as transmission,
        CURRENT_TIMESTAMP()         as LOADED_AT,
        CURRENT_USER()              as LOADED_BY
    from source
    where vehicle_id is not null
),

dedup as (
    select * from renamed
    qualify row_number() over(partition by vehicle_id order by vehicle_id desc) = 1
)
select * from dedup