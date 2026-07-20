{{ config(
    materialized='table',
    schema='DATAVAULT'
) }}

select distinct

    md5(customer_id::varchar) as customer_hk,
    customer_id as customer_bk,
    current_timestamp() as load_date,
    'RAW' as record_source

from {{ ref('stg_customers') }}