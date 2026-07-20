{{ config(
    materialized='table',
    schema='DATAVAULT'
) }}

select distinct

    md5(customer_id::varchar) as customer_hk,
    md5(product_id::varchar) as product_hk,

    customer_id as customer_bk,
    product_id as product_bk,

    md5(
        customer_id::varchar || '-' ||
        product_id::varchar
    ) as customer_product_link_hk,

    current_timestamp() as load_date,

    'RAW' as record_source

from {{ ref('stg_customer_product') }}