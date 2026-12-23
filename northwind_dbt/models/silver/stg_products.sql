{{ config(materialized='table') }}

SELECT
    CAST(product_id AS INTEGER) AS product_id,
    NULLIF(TRIM(product_name), '') AS product_name,
    CAST(supplier_id AS INTEGER) AS supplier_id,
    CAST(category_id AS INTEGER) AS category_id,
    NULLIF(TRIM(quantity_per_unit), '') AS package_description,
    CAST(unit_price AS NUMERIC(12,2)) AS catalog_unit_price,
    CAST(units_in_stock AS INTEGER) AS stock_quantity,
    CAST(units_on_order AS INTEGER) AS units_on_order,
    CAST(reorder_level AS INTEGER) AS reorder_level,

    CASE
        WHEN discontinued = 1 THEN TRUE
        WHEN discontinued = 0 THEN FALSE
        ELSE NULL
    END AS is_discontinued

FROM {{ source('bronze', 'raw_products') }}