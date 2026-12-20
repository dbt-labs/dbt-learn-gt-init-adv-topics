select order_id, sum(amount_usd) from {{ ref('stg_stripe__payment') }}
group by order_id
having sum(amount_usd) <= 0