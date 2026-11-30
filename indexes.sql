-- Final indexes for the Cadence Performance Sprint

SET search_path TO music_streaming;

-- The existing primary key index (plays_pkey) is retained.
-- Automatically created by the primary key constraint.

-- Supports date range filtering in Report B.
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);

-- Supports user and date filtering in Report A and index-only scans in Reports A and C.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at_covering
ON plays (user_id, played_at)
INCLUDE (track_id);
