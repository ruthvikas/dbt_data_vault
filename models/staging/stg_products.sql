{{ config(
    materialized='table',
    schema='STAGING'
) }}


select
    product_id,
    product_name,
    category
from {{ source('raw', 'products') }}