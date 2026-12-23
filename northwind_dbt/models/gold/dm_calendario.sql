{{ config(materialized='table', schema='gold') }}

WITH date_range AS (
    SELECT
        MIN(order_date) AS start_date,
        MAX(order_date) AS end_date
    FROM {{ ref('stg_orders') }}
),

calendar AS (
    SELECT
        start_date + days.day_offset AS calendar_date
    FROM date_range
    CROSS JOIN LATERAL
        GENERATE_SERIES(0, end_date - start_date)
        AS days(day_offset)
)

SELECT
    calendar_date,
    CAST(EXTRACT(YEAR FROM calendar_date) AS INTEGER) AS year,
    CAST(EXTRACT(QUARTER FROM calendar_date) AS INTEGER) AS quarter,
    CAST(EXTRACT(MONTH FROM calendar_date) AS INTEGER) AS month,
    TO_CHAR(calendar_date, 'FMMonth') AS month_name,
    TO_CHAR(calendar_date, 'FMDay') AS day_of_week,
    EXTRACT(ISODOW FROM calendar_date) IN (6, 7) AS is_weekend

FROM calendar