CREATE TABLE IF NOT EXISTS apoya_leaderboard (
  id BIGSERIAL PRIMARY KEY,
  run_id UUID NOT NULL UNIQUE,
  player_name VARCHAR(16) NOT NULL,
  score INTEGER NOT NULL CHECK (score >= 0 AND score <= 1000000),
  hits INTEGER NOT NULL CHECK (hits > 0 AND hits <= 5000),
  best_combo INTEGER NOT NULL DEFAULT 1 CHECK (best_combo >= 1 AND best_combo <= 40),
  game_mode VARCHAR(20) NOT NULL,
  player_level INTEGER NOT NULL DEFAULT 1 CHECK (player_level >= 1 AND player_level <= 10000),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS apoya_leaderboard_score_idx ON apoya_leaderboard (score DESC, created_at ASC);
CREATE INDEX IF NOT EXISTS apoya_leaderboard_created_idx ON apoya_leaderboard (created_at DESC);
CREATE TABLE IF NOT EXISTS apoya_leaderboard_rate (
  player_key VARCHAR(16) PRIMARY KEY,
  window_started TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  attempts INTEGER NOT NULL DEFAULT 0
);
