{{ config(materialized='table') }}

SELECT
    NULLIF(TRIM(customer_id), '') AS customer_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(contact_name), '') AS contact_name,
    NULLIF(TRIM(contact_title), '') AS contact_job_title,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(TRIM(region), '') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(phone), '') AS phone_number,
    NULLIF(TRIM(fax), '') AS fax_number
FROM {{ source('bronze', 'raw_customers') }}