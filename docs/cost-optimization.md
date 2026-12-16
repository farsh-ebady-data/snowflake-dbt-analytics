# Snowflake cost optimization — field notes

Patterns from production warehouse work (query tuning, clustering, storage design):

1. **Right-size warehouses per workload** — separate load/transform and BI warehouses,
   auto-suspend at 60s, multi-cluster only where concurrency actually queues.
2. **Cluster deliberately** — cluster large facts on the dominant filter key (usually date);
   measure pruning with `SYSTEM$CLUSTERING_INFORMATION` before/after. Clustering small
   tables just burns credits.
3. **Kill full scans** — `select *`, functions on filter columns, and implicit casts are
   the usual suspects. Check partition pruning in the query profile first.
4. **Materialized views / result cache** for repeated dashboard aggregates; keep them
   narrow and monitor maintenance cost.
5. **Storage hygiene** — transient tables for staging, sensible Time Travel retention
   per layer, `VARCHAR` lengths that match reality.
