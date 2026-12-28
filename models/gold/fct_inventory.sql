select 
    INVENTORY_ID
    ,VEHICLE_ID
    ,SHOWROOM_CITY
    ,STOCK_QUANTITY
    ,STATUS
    ,LAST_UPDATED
from {{ ref('stg_inventory') }}