-- The v2 schema rename must preserve every customer and value from v1.
with v1 as (
    select
        customer_id, first_name, last_name, first_order_date,
        most_recent_order_date, number_of_orders as order_count, lifetime_value
    from {{ ref('dim_customers', version=1) }}
),
v2 as (
    select
        customer_id, first_name, last_name, first_order_date,
        most_recent_order_date, order_count, lifetime_value
    from {{ ref('dim_customers', version=2) }}
),
only_v1 as (
    select * from v1
    except
    select * from v2
),
only_v2 as (
    select * from v2
    except
    select * from v1
)
select * from only_v1
union all
select * from only_v2
