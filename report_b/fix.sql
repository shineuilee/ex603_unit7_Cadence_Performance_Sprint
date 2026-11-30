-- Report B: "Top Listeners This Month"
-- Lists the 20 listeners with the most minutes played in December 2025
-- Removed DATE() from played_at to make the WHERE clause SARGable.
-- Uses the existing idx_plays_played_at index.

SET search_path TO music_streaming;

EXPLAIN (ANALYZE, BUFFERS)
SELECT a.account_id, a.name,
       ROUND(SUM(p.play_duration_seconds) / 60.0, 1) AS minutes
FROM accounts a
JOIN plays p ON p.user_id = a.account_id
WHERE p.played_at >= '2025-12-01'
  AND p.played_at < '2026-01-01'
GROUP BY a.account_id, a.name
ORDER BY minutes DESC NULLS LAST, a.account_id ASC
LIMIT 20;
