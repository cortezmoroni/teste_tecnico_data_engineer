WITH invalid_grain AS (
    SELECT
        order_id,
        product_id
    FROM {{ ref('ft_vendas') }}
    GROUP BY order_id, product_id
    HAVING COUNT(1) > 1
)

SELECT
    order_id,
    product_id
FROM invalid_grain

UNION ALL

SELECT
    order_id,
    product_id
FROM {{ ref('ft_vendas') }}
WHERE quantity <= 0
   OR unit_price < 0
   OR discount_rate NOT BETWEEN 0 AND 1
   OR gross_amount <> quantity * unit_price
   OR discount_amount <> ROUND(gross_amount * discount_rate, 2)
   OR net_amount <> gross_amount - discount_amount