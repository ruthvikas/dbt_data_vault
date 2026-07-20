{{ config(
    materialized='table',
    schema='DATAVAULT'
) }}

select

    md5(product_id::varchar) as product_hk,

    product_id as product_bk,

    product_name,

    category,

    current_timestamp() as load_date,

    'RAW' as record_source

from {{ ref('stg_products') }}