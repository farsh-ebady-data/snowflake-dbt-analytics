-- Singular test: mart revenue must reconcile to staging (non-cancelled).
with staging as (
    select sum(quantity * amount) as total
    from {{ ref('stg_orders') }} where status <> 'CANCELLED'
),
mart as (
    select sum(line_total) as total from {{ ref('fct_orders') }}
)
select * from staging cross join mart
where abs(staging.total - mart.total) > 0.01
