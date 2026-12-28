SELECT 
    S.SALE_ID,
    S.SALE_DATE,
    S.SALE_AMOUNT,
    S.DISCOUNT_PERCENT,
    S.SALES_PERSON,
    S.PAYMENT_MODE,
    C.CUSTOMER_ID,
    C.FIRST_NAME,
    C.LAST_NAME,
    C.CITY,
    C.STATE,
    C.LOYALTY_TIER,
    V.VEHICLE_ID,
    V.MODEL_NAME,
    V.MODEL_YEAR,
    V.BODY_TYPE,
    V.FUEL_TYPE
FROM {{ ref('stg_sales') }} S
LEFT JOIN {{ ref('stg_customers') }} C ON S.CUSTOMER_ID = C.CUSTOMER_ID
LEFT JOIN {{ ref('stg_vehicles') }} V ON S.VEHICLE_ID = V.VEHICLE_ID
