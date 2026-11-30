{%- set payment_methods = dbt_utils.get_column_values(
    table=ref('stg_stripe__payment'),
    column='payment_method',
    order_by='payment_method',
    default=['bank_transfer', 'coupon', 'credit_card', 'gift_card']
) -%}

with payments as (
    select * from {{ ref('stg_stripe__payment') }}
),

pivoted as (
    select
        order_id
        {%- for payment_method in payment_methods %},
        sum(case when payment_method = '{{ payment_method | replace("'", "''") }}' then amount_usd else 0 end) as {{ adapter.quote(payment_method ~ '_amount') }}
        {%- endfor %}
    from payments
    group by 1
)

select * from pivoted
