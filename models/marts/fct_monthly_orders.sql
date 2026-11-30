{{ config(
    materialized = 'incremental',
    incremental_strategy = 'microbatch',
    event_time = 'order_month',
    begin = '2018-01-01',
    batch_size = 'month',
    lookback = 1,
    group = 'marketing'
) }}

select
    date_trunc('month', order_date) as order_month,
    count(*) as order_count,
    count(distinct customer_id) as customer_count
from {{ ref('stg_jaffle_shop__orders') }}
group by 1
