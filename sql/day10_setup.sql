-- Day 10 practice table: preseason_picks (made-up predictions for practice, not real data)
-- Run this whole file in DB Browser AFTER nfl_2025_setup.sql has been run. It adds one table and leaves teams and standings alone.

DROP TABLE IF EXISTS preseason_picks;

CREATE TABLE preseason_picks (
    pick_id         INTEGER PRIMARY KEY,
    team_id         TEXT NOT NULL,      -- should match teams.team_id (one row has a typo on purpose)
    predicted_wins  INTEGER NOT NULL
);

INSERT INTO preseason_picks VALUES (1, 'KC', 12);
INSERT INTO preseason_picks VALUES (2, 'BUF', 12);
INSERT INTO preseason_picks VALUES (3, 'BAL', 12);
INSERT INTO preseason_picks VALUES (4, 'PHI', 12);
INSERT INTO preseason_picks VALUES (5, 'DET', 11);
INSERT INTO preseason_picks VALUES (6, 'SF', 11);
INSERT INTO preseason_picks VALUES (7, 'NE', 8);
INSERT INTO preseason_picks VALUES (8, 'CHI', 7);
INSERT INTO preseason_picks VALUES (9, 'NYJ', 5);
INSERT INTO preseason_picks VALUES (10, 'JAC', 6);
