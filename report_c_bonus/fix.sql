-- Report C: "Your Recent Listening"
-- Show one listener's 50 most recent plays
-- Replaced the composite index from Report A with a covering index.
-- Added track_id using INCLUDE to enable an Index Only Scan.

SET search_path TO music_streaming;

CREATE INDEX IF NOT EXISTS idx_plays_user_played_at_covering
ON plays (user_id, played_at)
INCLUDE (track_id);

DROP INDEX IF EXISTS idx_plays_user_played_at;

ANALYZE plays;

EXPLAIN (ANALYZE, BUFFERS)
SELECT p.played_at, s.title
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
ORDER BY p.played_at DESC
LIMIT 50;
