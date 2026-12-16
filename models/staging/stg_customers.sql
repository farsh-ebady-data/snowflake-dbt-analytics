select
    customer_id::string     as customer_id,
    trim(email)             as email,
    upper(trim(country))    as country,
    created_at::timestamp_ntz as created_at,
    _loaded_at
from {{ source('raw', 'customers') }}
