select 
    i.inventory_id,
    i.showroom_city,
    i.stock_quantity,
    i.STATUS,
    i.LAST_UPDATED,
    v.vehicle_id,
    v.model_name,
    v.model_year,
    v.FUEL_TYPE,
    v.ex_showroom_price,

from {{ ref('stg_inventory') }} i
left join {{ ref('stg_vehicles') }} v on i.vehicle_id = v.vehicle_id
