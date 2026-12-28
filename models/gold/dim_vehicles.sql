SELECT DISTINCT
    VEHICLE_ID
    ,MODEL_NAME
    ,MODEL_YEAR
    ,VARIANT
    ,FUEL_TYPE
    ,EX_SHOWROOM_PRICE
    ,BODY_TYPE
    ,TRANSMISSION
FROM {{ ref('stg_vehicles') }}

