# Schema Recommendation

I would recommend Option 2 (Normalization) by creating a `regions` table with a region code, display name, and parent region, and adding a `region_id` to each listener.

Since the `plays` table already contains over 3 million rows and receives a new row for every play, storing a region code in every play would increase storage and write costs.

The downside is that the regional report would require additional joins between regions, listeners, and plays, which could increase query execution time.

However, indexing `region_id` in the listeners table would avoid the need for a potentially much larger region index on millions of play records.

In Report A, I learned that choosing an index based on the query's filtering conditions and required columns can make a significant difference, 
as the execution time decreased from 298.883 ms to 3.126 ms after the final covering index was applied.

I would apply the same approach to the regional report by using appropriate indexes and checking the actual join costs with `EXPLAIN (ANALYZE, BUFFERS)` before considering denormalization.
