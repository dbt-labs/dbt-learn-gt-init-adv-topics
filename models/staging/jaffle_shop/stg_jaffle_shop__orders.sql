with 

source as (

    select * from {{ source('jaffle_shop', 'orders') }}

),

renamed as (

    select
        id as order_id,
        user_id as customer_id,
        order_date,
        status,
        status as order_status,
        status in ('returned', 'return_pending') as is_returned,

        _etl_loaded_at

    from source

)

select * from renamed
