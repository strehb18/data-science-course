-- Day 14 practice tables. Run this whole file in DB Browser AFTER the Day 6, 10 and 13 setup files.
-- It adds two tables and leaves teams, standings, preseason_picks and pickem_log alone.
-- You can run it again any time to reset both tables to their starting state.
-- season_copy: a copy of the real 2025 standings that is safe to change.
-- pool_flat: the cleaned Day 13 pick'em entries (MADE-UP), with emails and team names repeated on purpose.

DROP TABLE IF EXISTS season_copy;

CREATE TABLE season_copy AS
SELECT s.team_id, t.conference, t.division, s.wins, s.losses, s.ties,
       s.points_for, s.points_against, s.clinched
FROM standings s
JOIN teams t ON s.team_id = t.team_id;

DROP TABLE IF EXISTS pool_flat;

CREATE TABLE pool_flat (
    pick_id       INTEGER PRIMARY KEY,
    game_date     TEXT,
    player        TEXT,
    player_email  TEXT,
    team_id       TEXT,
    team_name     TEXT,
    result        TEXT        -- 'W', 'L' or NULL (not graded yet)
);

INSERT INTO pool_flat VALUES (1, '2025-09-07', 'Ann', 'ann@example.com', 'KC', 'Kansas City Chiefs', 'L');
INSERT INTO pool_flat VALUES (2, '2025-09-07', 'Ben', 'ben@example.com', 'BUF', 'Buffalo Bills', 'W');
INSERT INTO pool_flat VALUES (3, '2025-09-07', 'Cara', 'cara@example.com', 'PHI', 'Philadelphia Eagles', 'W');
INSERT INTO pool_flat VALUES (4, '2025-09-14', 'Ann', 'ann@example.com', 'DEN', 'Denver Broncos', 'W');
INSERT INTO pool_flat VALUES (5, '2025-09-14', 'Ben', 'ben@old.example.com', 'BUF', 'Buffalo Bills', 'W');
INSERT INTO pool_flat VALUES (6, '2025-09-14', 'Cara', 'cara@example.com', 'JAX', 'Jacksonville Jaguars', 'W');
INSERT INTO pool_flat VALUES (7, '2025-09-21', 'Ann', 'ann@example.com', 'SEA', 'Seattle Seahawks', 'W');
INSERT INTO pool_flat VALUES (8, '2025-09-21', 'Ben', 'ben@example.com', 'NYJ', 'New York Jets', 'L');
INSERT INTO pool_flat VALUES (9, '2025-09-21', 'Cara', 'cara@example.com', 'DET', 'Detroit Lions', 'W');
INSERT INTO pool_flat VALUES (10, '2025-09-28', 'Ann', 'ann@example.com', 'NE', 'New England Patriots', 'W');
INSERT INTO pool_flat VALUES (11, '2025-09-28', 'Ben', 'ben@example.com', 'KC', 'Kansas City Chiefs', 'L');
INSERT INTO pool_flat VALUES (12, '2025-09-28', 'Cara', 'cara@example.com', 'LAR', 'Los Angeles Rams', NULL);
INSERT INTO pool_flat VALUES (13, '2025-10-05', 'Ann', 'ann@example.com', 'HOU', 'Houston Texans', NULL);
INSERT INTO pool_flat VALUES (14, '2025-10-05', 'Ben', 'ben@example.com', 'SEA', 'Seattle Seahawks', 'W');
INSERT INTO pool_flat VALUES (15, '2025-10-05', 'Cara', 'cara@example.com', 'PHI', 'Philadelphia Eagles', 'L');
INSERT INTO pool_flat VALUES (16, '2025-10-12', 'Ann', 'ann@example.com', 'CHI', 'Chicago Bears', 'W');
INSERT INTO pool_flat VALUES (17, '2025-10-12', 'Ben', 'ben@example.com', 'DEN', 'Denver Broncos', 'W');
INSERT INTO pool_flat VALUES (18, '2025-10-12', 'Cara', 'cara@example.com', 'JAX', 'Jacksonville Jaguars', 'W');
INSERT INTO pool_flat VALUES (19, '2025-10-12', 'Ben', 'ben@example.com', 'GB', 'Green Bay Packers', NULL);

SELECT (SELECT COUNT(*) FROM season_copy) AS season_rows, (SELECT COUNT(*) FROM pool_flat) AS pool_rows;
-- Expect 32 and 19