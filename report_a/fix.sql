-- Report A: "Your Top Songs This Year"
-- Shows one listener's 20 most-played songs for 2025.
-- Fix: Add a composite index on user_id and played_at.

SET search_path TO music_streaming;

CREATE INDEX IF NOT EXISTS idx_plays_user_played_at
ON plays (user_id, played_at);

ANALYZE plays;

-- Run the original query again to verify the improvement.
EXPLAIN (ANALYZE, BUFFERS)
SELECT s.song_id, s.title, COUNT(*) AS play_count
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
  AND p.played_at >= '2025-01-01'
  AND p.played_at < '2026-01-01'
GROUP BY s.song_id, s.title
ORDER BY play_count DESC, s.song_id ASC
LIMIT 20;
