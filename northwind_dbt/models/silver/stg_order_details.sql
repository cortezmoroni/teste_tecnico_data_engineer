{{ config(materialized='table') }}

SELECT
    CAST(order_id AS INTEGER) AS order_id,
    CAST(product_id AS INTEGER) AS product_id,
    CAST(unit_price AS NUMERIC(12,2)) AS unit_price,
    CAST(quantity AS INTEGER) AS quantity,
    CAST(discount AS NUMERIC(9,6)) AS discount_rate

FROM {{ source('bronze', 'raw_order_details') }}