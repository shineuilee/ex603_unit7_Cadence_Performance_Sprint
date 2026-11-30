# ex603_unit7_Cadence_Performance_Sprint
EX603 Unit 7 Cadence Performance Sprint

## Team Information

- Name: Shin Eui Lee
- Team Member: Individual (Solo Sprint)

## Project Overview

The purpose of this sprint was to analyze and improve SQL query performance using PostgreSQL indexes and `EXPLAIN (ANALYZE, BUFFERS)`.

The `plays` table contained 3,000,226 rows. I used PostgreSQL and DataGrip to test each report before and after optimization.

## Report A: Your Top Songs This Year

- [Before Plan](report_a/before_plan.txt)
- [Optimized SQL](report_a/fix.sql)
- [After Plan](report_a/after_plan.txt)
- [Final Plan](report_a/final_plan.txt)

The original query used a Parallel Sequential Scan. I created a composite index on `user_id` and `played_at` to support the filtering conditions.

The execution time decreased from 298.883 ms to 233.894 ms.

After completing Bonus Report C, I tested Report A again using the new covering index. The execution time decreased further to 3.126 ms, with an Index Only Scan and zero heap fetches.

## Report B: Top Listeners This Month

- [Before Plan](report_b/before_plan.txt)
- [Optimized SQL](report_b/fix.sql)
- [After Plan](report_b/after_plan.txt)

The original query applied `DATE()` to `played_at`, which prevented direct use of the existing index for the date range condition.

I replaced it with a timestamp range condition without creating a new index.

The execution plan changed from a Parallel Sequential Scan to a Bitmap Heap Scan using the existing `idx_plays_played_at` index.

Although the estimated cost and total shared buffer accesses decreased, the actual execution time increased from 380.613 ms to 536.891 ms.

The query accessed 21,906 out of 21,973 heap pages, and the correlation of `played_at` was close to zero. 
The loss of parallel execution may also have contributed to the slower performance.

This showed me that using an index does not always make a query faster.

## Bonus Report C: Your Recent Listening

- [Before Plan](report_c_bonus/before_plan.txt)
- [Optimized SQL](report_c_bonus/fix.sql)
- [After Plan](report_c_bonus/after_plan.txt)

I replaced the composite index from Report A with a covering index by adding `INCLUDE (track_id)`.

The execution plan changed from an Index Scan Backward to an Index Only Scan Backward, with zero heap fetches.

The execution time decreased from 0.368 ms to 0.094 ms.

The original composite index was removed to avoid overlapping indexes.

## Performance Summary

| Report | Before (ms) | After (ms) | Change |
| --- | ---: | ---: | --- |
| A | 298.883 | 233.894 | 21.74% decrease |
| A (Final) | 298.883 | 3.126 | 98.95% decrease |
| B | 380.613 | 536.891 | 41.06% increase |
| C (Bonus) | 0.368 | 0.094 | 74.46% decrease |

Execution times may vary depending on cache conditions and database activity.

## Final Indexes

- [Final Index Definitions](indexes.sql)

The final performance indexes are:

- `idx_plays_played_at`
- `idx_plays_user_played_at_covering`

The existing primary key index was also retained.

## Execution Order

The reports were tested in the following order:

1. Report A
2. Report B
3. Bonus Report C
4. Report A final verification

The SQL files should be executed in this order after the initial database setup to reproduce the index changes.

## Schema Recommendation

- [Schema Recommendation](schema_recommendation.md)

I selected normalization for the proposed "Top songs in your region" feature.

## Conclusion

This sprint helped me understand that query optimization is not simply about adding indexes.

Report A and Bonus Report C showed the benefits of composite and covering indexes, while Report B showed that an index scan can still be slower than a sequential scan.

I learned the importance of checking actual execution plans, buffer usage, and execution times before deciding whether a change is effective.
