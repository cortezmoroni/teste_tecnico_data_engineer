{{ config(materialized='table', schema='gold') }}

WITH sales AS (
    SELECT
        d.order_id,
        o.customer_id,
        d.product_id,
        o.order_date,
        d.quantity,
        d.unit_price,
        d.discount_rate,

        CAST(
            d.quantity * d.unit_price
            AS NUMERIC(18,2)
        ) AS gross_amount,

        CAST(
            ROUND(d.quantity * d.unit_price * d.discount_rate, 2)
            AS NUMERIC(18,2)
        ) AS discount_amount

    FROM {{ ref('stg_order_details') }} d

    LEFT JOIN {{ ref('stg_orders') }} o
        ON d.order_id = o.order_id
)

SELECT
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    unit_price,
    discount_rate,
    gross_amount,
    discount_amount,

    CAST(
        gross_amount - discount_amount
        AS NUMERIC(18,2)
    ) AS net_amount

FROM sales