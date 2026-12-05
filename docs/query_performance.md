
# Query Performance Optimisation

## Objective

Evaluate the impact of a partial covering B-tree index
on completed-order date-range queries in PostgreSQL 19.0.

## Optimisation Strategy

The index was designed to:

- Restrict indexed records to delivered orders.
- Support efficient timestamp range filtering.
- Eliminate the need for a separate sorting operation.
- Enable index-only scans through included columns.

## Benchmark Results

| Metric | Baseline | Indexed |
|---|---:|---:|
| Execution time (Run 1) | 5.559 ms | 0.407 ms |
| Execution time (Run 2) | 4.540 ms | 0.382 ms |
| Mean execution time | 5.0495 ms | 0.3945 ms |
| Shared buffers accessed | 1,840 | 22 |
| Rows returned | 1,382 | 1,382 |

## Performance Improvements

- Mean execution time reduction: 92.19%.
- Mean execution speedup: 12.80x.
- Shared buffer access reduction: 98.80%.
- Sequential scan replaced by an index-only scan.
- Separate sorting operation eliminated.
- Zero heap fetches in both indexed runs.

## Execution Plan Comparison

### Before Indexing

Sequential Scan -> Sort

### After Indexing

Index Only Scan

## Reproduction

Execute the following scripts in order:

1. `sql/optimisation/01_baseline_performance.sql`
2. `sql/optimisation/02_indexed_performance.sql`

Both scripts use EXPLAIN (ANALYZE, BUFFERS).

## Limitations

- Results are based on two local benchmark runs.
- Execution times depend on hardware, caching and database
  configuration.
- Planning time is excluded from execution time comparisons.
- Indexes introduce storage and write-maintenance overhead.
- Improvements apply to the specific query tested and should
  not be generalised to every database operation.

## Conclusion

A targeted partial covering index substantially improved
the tested query's execution performance while preserving
the result row count.
