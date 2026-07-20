{{ config(
    materialized='table',
    schema='STAGING'
) }}


select
    customer_id,
    product_id
from {{ source('raw', 'customer_product') }}