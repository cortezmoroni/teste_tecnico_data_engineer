SELECT
    order_id,
    product_id,
    COUNT(1) AS total
FROM {{ ref('stg_order_details') }}
GROUP BY
    order_id,
    product_id
HAVING COUNT(1) > 1