-- Dimension: conformed customer attributes for BI joins.
select
    customer_id,
    email,
    country,
    created_at,
    datediff(day, created_at, current_date()) as tenure_days
from {{ ref('stg_customers') }}
qualify row_number() over (
    partition by customer_id order by _loaded_at desc
) = 1
