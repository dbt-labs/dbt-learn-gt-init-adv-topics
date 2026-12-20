with cts as (
select id, first_name, last_name from {{ source('jaffle_shop', 'customers') }}
),
ords as (
select order_id, customer_id from {{ ref('stg_customers') }}
)
select cts.id, cts.first_name, cts.last_name, count(ords.order_id) as order_count
from cts
left outer join ords
on cts.id = ords.customer_id
group by cts.id, cts.first_name, cts.last_name