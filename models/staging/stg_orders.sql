-- Staging: 1:1 with source, rename + cast only. No business logic here.
select
    order_id::string        as order_id,
    customer_id::string     as customer_id,
    order_ts::timestamp_ntz as order_ts,
    quantity::int           as quantity,
    amount::number(18, 2)   as amount,
    upper(trim(status))     as status,
    _loaded_at
from {{ source('raw', 'orders') }}
