-- Unpinned refs follow latest_version, currently v2 with order_count.
select
    customer_id,
    first_name,
    last_name,
    first_order_date,
    most_recent_order_date,
    order_count,
    lifetime_value
from {{ ref('dim_customers') }}
