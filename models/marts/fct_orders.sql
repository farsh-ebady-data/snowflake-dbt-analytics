{{ config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge',
    cluster_by=['order_date']
) }}

-- Fact: one row per order. Incremental merge with a 3-day lookback
-- so late-arriving updates are captured without a full rebuild.
select
    order_id,
    customer_id,
    date(order_ts)              as order_date,
    quantity,
    amount,
    quantity * amount           as line_total,
    status
from {{ ref('stg_orders') }}
where status <> 'CANCELLED'
{% if is_incremental() %}
  and order_ts >= (select dateadd(day, -3, max(order_ts)) from {{ this }})
{% endif %}
