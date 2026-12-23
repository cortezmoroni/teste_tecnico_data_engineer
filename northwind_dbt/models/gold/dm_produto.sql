{{ config(materialized='table', schema='gold') }}

SELECT
    product_id,
    product_name,
    supplier_id,
    category_id,
    package_description,
    catalog_unit_price,
    stock_quantity,
    units_on_order,
    reorder_level,
    is_discontinued

FROM {{ ref('stg_products') }}