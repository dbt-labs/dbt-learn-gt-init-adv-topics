-- analyses/orders_by_day.sql
with orders as (
    select
        order_date,
        count(*) as orders
    from {{ ref('stg_jaffle_shop__orders') }}
    group by order_date
),
 
compared as (
    select
        order_date,
        orders,
        lag(orders) over (order by order_date) as previous_day_orders,
        orders - lag(orders) over (order by order_date) as change_vs_previous_day
    from orders
)
 
select * from compared
order by order_date
