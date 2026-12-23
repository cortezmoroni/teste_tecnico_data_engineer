{{ config(materialized='table', schema='gold') }}

SELECT
    customer_id,
    company_name,
    contact_name,
    contact_job_title,
    address,
    city,
    region,
    postal_code,
    country,
    phone_number,
    fax_number
FROM {{ ref('stg_customers') }}