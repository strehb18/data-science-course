-- Day 14: creating and changing tables (YT2 to YT6, Q13 to Q15)
-- Safe to run from top to bottom more than once: each section drops its own tables first.
-- Run day14_setup.sql once before this file, because it creates pool_flat.

-- ---------- Your Turn: split pool_flat into players and picks ----------

-- Drop the child (picks) before the parent (players)
DROP TABLE IF EXISTS picks;
DROP TABLE IF EXISTS players;

-- YT2
CREATE TABLE players (
    player_id  INTEGER PRIMARY KEY,
    player     TEXT NOT NULL UNIQUE,
    email      TEXT NOT NULL
);

-- YT3
INSERT INTO players (player, email)
VALUES ('Ann', 'ann@example.com'),
       ('Ben', 'ben@example.com'),
       ('Cara', 'cara@example.com');

-- YT4
CREATE TABLE picks (
    pick_id    INTEGER PRIMARY KEY,
    game_date  TEXT NOT NULL,
    player_id  INTEGER NOT NULL REFERENCES players(player_id),
    team_id    TEXT NOT NULL REFERENCES teams(team_id),
    result     TEXT CHECK (result IN ('W', 'L'))
);

-- YT5 (19 rows)
INSERT INTO picks (pick_id, game_date, player_id, team_id, result)
SELECT f.pick_id, f.game_date, p.player_id, f.team_id, f.result
FROM pool_flat f
JOIN players p ON f.player = p.player;

-- YT6: ungraded picks count as losses (3 rows)
UPDATE picks
SET result = 'L'
WHERE result IS NULL;

-- ---------- Practice: change season_copy ----------

-- Start from a fresh copy (same statement as day14_setup.sql)
DROP TABLE IF EXISTS season_copy;

CREATE TABLE season_copy AS
SELECT s.team_id, t.conference, t.division, s.wins, s.losses, s.ties,
       s.points_for, s.points_against, s.clinched
FROM standings s
JOIN teams t ON s.team_id = t.team_id;

-- Q13 (no = 18, yes = 14)
ALTER TABLE season_copy ADD COLUMN made_playoffs TEXT;

UPDATE season_copy
SET made_playoffs = CASE WHEN clinched IS NOT NULL THEN 'yes'
                         ELSE 'no'
                    END;

-- Q14 (5 rows removed, 27 left)
DELETE FROM season_copy
WHERE wins < 5;

-- ---------- Practice: team_ratings ----------

-- Q15
DROP TABLE IF EXISTS team_ratings;

CREATE TABLE team_ratings (
    rating_id  INTEGER PRIMARY KEY,
    team_id    TEXT NOT NULL REFERENCES teams(team_id),
    rating     INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 100),
    rated_on   TEXT NOT NULL
);

INSERT INTO team_ratings (team_id, rating, rated_on)
VALUES ('SEA', 95, '2026-12-15'),
       ('NYJ', 40, '2026-12-15');

-- This one fails on purpose: CHECK constraint failed: rating BETWEEN 1 AND 100
-- INSERT INTO team_ratings (team_id, rating, rated_on)
-- VALUES ('KC', 120, '2026-12-15');

-- ---------- Check ----------
-- Expect 3, 19, 27, 2
SELECT (SELECT COUNT(*) FROM players)      AS players,
       (SELECT COUNT(*) FROM picks)        AS picks,
       (SELECT COUNT(*) FROM season_copy)  AS season_copy,
       (SELECT COUNT(*) FROM team_ratings) AS team_ratings;