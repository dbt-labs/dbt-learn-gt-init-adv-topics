{{ config(
    materialized='incremental',
    incremental_strategy='microbatch',
    event_time='order_month',
    batch_size='month',
    begin='2018-01-01',
    lookback=1,
    full_refresh=false,
    group='marketing',
    access='public'
) }}

with orders as (
    -- dbt filters this event_time-enabled parent to each monthly batch.
    select * from {{ ref('stg_jaffle_shop__orders') }}
)
select
    cast(date_trunc('month', order_date) as date) as order_month,
    count(order_id) as number_of_orders
from orders
group by 1
