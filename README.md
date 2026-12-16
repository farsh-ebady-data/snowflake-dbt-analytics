# Snowflake + dbt Analytics

Sample dbt project for Snowflake showing the warehouse patterns I use in production:
layered **staging → marts** models, dimensional modeling, tests on every model,
and cost-aware Snowflake design (clustering, warehouse right-sizing, scan reduction).

## Layout
```
models/
  staging/   stg_orders.sql, stg_customers.sql   (1:1 with sources, light cleansing)
  marts/     fct_orders.sql, dim_customers.sql   (dimensional, business-ready)
macros/      generate_schema_name.sql
tests/       singular tests (revenue reconciliation)
dbt_project.yml / profiles.yml.example
```

## Practices shown
- **Sources + freshness** declared in `models/staging/sources.yml`.
- **Tests**: `unique`, `not_null`, `relationships`, accepted values — plus a singular
  reconciliation test comparing mart revenue to staging totals.
- **Incremental fact** with `merge` strategy and a late-arriving-data lookback window.
- **Clustering** on the fact's date key; notes on when clustering pays vs. costs.
- **Cost discipline**: right-sized warehouses per workload (load vs. BI), auto-suspend,
  result caching, avoiding `select *` scans.

## Run
```bash
pip install dbt-snowflake
cp profiles.yml.example ~/.dbt/profiles.yml   # fill in your account
dbt deps && dbt build
```
