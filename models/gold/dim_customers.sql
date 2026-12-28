SELECT DISTINCT
    CUSTOMER_ID,
    FIRST_NAME,
    LAST_NAME,
    PHONE,
    EMAIL,
    CITY,
    STATE,
    LOYALTY_TIER,
    REGISTRATION_DATE
FROM {{ ref('stg_customers') }}