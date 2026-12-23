{{ config(materialized='table') }}

SELECT
    CAST(order_id AS INTEGER) AS order_id,
    NULLIF(TRIM(customer_id), '') AS customer_id,
    CAST(employee_id AS INTEGER) AS employee_id,
    CAST(order_date AS DATE) AS order_date,
    CAST(required_date AS DATE) AS required_delivery_date,
    CAST(shipped_date AS DATE) AS shipped_date,
    CAST(ship_via AS INTEGER) AS shipper_id,
    CAST(freight AS NUMERIC(12,2)) AS freight_amount,
    NULLIF(TRIM(ship_name), '') AS shipping_recipient_name,
    NULLIF(TRIM(ship_address), '') AS shipping_address,
    NULLIF(TRIM(ship_city), '') AS shipping_city,
    NULLIF(TRIM(ship_region), '') AS shipping_region,
    NULLIF(TRIM(ship_postal_code), '') AS shipping_postal_code,
    NULLIF(TRIM(ship_country), '') AS shipping_country

FROM {{ source('bronze', 'raw_orders') }}