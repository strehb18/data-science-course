-- Day 6 practice database: 2025 NFL regular season
-- Source: Pro-Football-Reference, 2025 standings (pro-football-reference.com/years/2025/)
-- Run this whole file in DB Browser for SQLite: Execute SQL tab, then the play button (or Ctrl+Return).

DROP TABLE IF EXISTS standings;
DROP TABLE IF EXISTS teams;

CREATE TABLE teams (
    team_id     TEXT PRIMARY KEY,   -- short code, e.g. 'KC'
    team_name   TEXT NOT NULL,
    conference  TEXT NOT NULL,      -- 'AFC' or 'NFC'
    division    TEXT NOT NULL       -- e.g. 'AFC West'
);

CREATE TABLE standings (
    standing_id     INTEGER PRIMARY KEY,
    season          INTEGER NOT NULL,
    team_id         TEXT NOT NULL REFERENCES teams(team_id),
    wins            INTEGER NOT NULL,
    losses          INTEGER NOT NULL,
    ties            INTEGER NOT NULL,
    points_for      INTEGER NOT NULL,
    points_against  INTEGER NOT NULL,
    clinched        TEXT                -- 'division', 'wild card', or NULL (missed the playoffs)
);

INSERT INTO teams VALUES ('NE', 'New England Patriots', 'AFC', 'AFC East');
INSERT INTO teams VALUES ('BUF', 'Buffalo Bills', 'AFC', 'AFC East');
INSERT INTO teams VALUES ('MIA', 'Miami Dolphins', 'AFC', 'AFC East');
INSERT INTO teams VALUES ('NYJ', 'New York Jets', 'AFC', 'AFC East');
INSERT INTO teams VALUES ('PIT', 'Pittsburgh Steelers', 'AFC', 'AFC North');
INSERT INTO teams VALUES ('BAL', 'Baltimore Ravens', 'AFC', 'AFC North');
INSERT INTO teams VALUES ('CIN', 'Cincinnati Bengals', 'AFC', 'AFC North');
INSERT INTO teams VALUES ('CLE', 'Cleveland Browns', 'AFC', 'AFC North');
INSERT INTO teams VALUES ('JAX', 'Jacksonville Jaguars', 'AFC', 'AFC South');
INSERT INTO teams VALUES ('HOU', 'Houston Texans', 'AFC', 'AFC South');
INSERT INTO teams VALUES ('IND', 'Indianapolis Colts', 'AFC', 'AFC South');
INSERT INTO teams VALUES ('TEN', 'Tennessee Titans', 'AFC', 'AFC South');
INSERT INTO teams VALUES ('DEN', 'Denver Broncos', 'AFC', 'AFC West');
INSERT INTO teams VALUES ('LAC', 'Los Angeles Chargers', 'AFC', 'AFC West');
INSERT INTO teams VALUES ('KC', 'Kansas City Chiefs', 'AFC', 'AFC West');
INSERT INTO teams VALUES ('LV', 'Las Vegas Raiders', 'AFC', 'AFC West');
INSERT INTO teams VALUES ('PHI', 'Philadelphia Eagles', 'NFC', 'NFC East');
INSERT INTO teams VALUES ('DAL', 'Dallas Cowboys', 'NFC', 'NFC East');
INSERT INTO teams VALUES ('WAS', 'Washington Commanders', 'NFC', 'NFC East');
INSERT INTO teams VALUES ('NYG', 'New York Giants', 'NFC', 'NFC East');
INSERT INTO teams VALUES ('CHI', 'Chicago Bears', 'NFC', 'NFC North');
INSERT INTO teams VALUES ('GB', 'Green Bay Packers', 'NFC', 'NFC North');
INSERT INTO teams VALUES ('MIN', 'Minnesota Vikings', 'NFC', 'NFC North');
INSERT INTO teams VALUES ('DET', 'Detroit Lions', 'NFC', 'NFC North');
INSERT INTO teams VALUES ('CAR', 'Carolina Panthers', 'NFC', 'NFC South');
INSERT INTO teams VALUES ('TB', 'Tampa Bay Buccaneers', 'NFC', 'NFC South');
INSERT INTO teams VALUES ('ATL', 'Atlanta Falcons', 'NFC', 'NFC South');
INSERT INTO teams VALUES ('NO', 'New Orleans Saints', 'NFC', 'NFC South');
INSERT INTO teams VALUES ('SEA', 'Seattle Seahawks', 'NFC', 'NFC West');
INSERT INTO teams VALUES ('LAR', 'Los Angeles Rams', 'NFC', 'NFC West');
INSERT INTO teams VALUES ('SF', 'San Francisco 49ers', 'NFC', 'NFC West');
INSERT INTO teams VALUES ('ARI', 'Arizona Cardinals', 'NFC', 'NFC West');

INSERT INTO standings VALUES (1, 2025, 'NE', 14, 3, 0, 490, 320, 'division');
INSERT INTO standings VALUES (2, 2025, 'BUF', 12, 5, 0, 481, 365, 'wild card');
INSERT INTO standings VALUES (3, 2025, 'MIA', 7, 10, 0, 347, 424, NULL);
INSERT INTO standings VALUES (4, 2025, 'NYJ', 3, 14, 0, 300, 503, NULL);
INSERT INTO standings VALUES (5, 2025, 'PIT', 10, 7, 0, 397, 387, 'division');
INSERT INTO standings VALUES (6, 2025, 'BAL', 8, 9, 0, 424, 398, NULL);
INSERT INTO standings VALUES (7, 2025, 'CIN', 6, 11, 0, 414, 492, NULL);
INSERT INTO standings VALUES (8, 2025, 'CLE', 5, 12, 0, 279, 379, NULL);
INSERT INTO standings VALUES (9, 2025, 'JAX', 13, 4, 0, 474, 336, 'division');
INSERT INTO standings VALUES (10, 2025, 'HOU', 12, 5, 0, 404, 295, 'wild card');
INSERT INTO standings VALUES (11, 2025, 'IND', 8, 9, 0, 466, 412, NULL);
INSERT INTO standings VALUES (12, 2025, 'TEN', 3, 14, 0, 284, 478, NULL);
INSERT INTO standings VALUES (13, 2025, 'DEN', 14, 3, 0, 401, 311, 'division');
INSERT INTO standings VALUES (14, 2025, 'LAC', 11, 6, 0, 368, 340, 'wild card');
INSERT INTO standings VALUES (15, 2025, 'KC', 6, 11, 0, 362, 328, NULL);
INSERT INTO standings VALUES (16, 2025, 'LV', 3, 14, 0, 241, 432, NULL);
INSERT INTO standings VALUES (17, 2025, 'PHI', 11, 6, 0, 379, 325, 'division');
INSERT INTO standings VALUES (18, 2025, 'DAL', 7, 9, 1, 471, 511, NULL);
INSERT INTO standings VALUES (19, 2025, 'WAS', 5, 12, 0, 356, 451, NULL);
INSERT INTO standings VALUES (20, 2025, 'NYG', 4, 13, 0, 381, 439, NULL);
INSERT INTO standings VALUES (21, 2025, 'CHI', 11, 6, 0, 441, 415, 'division');
INSERT INTO standings VALUES (22, 2025, 'GB', 9, 7, 1, 391, 360, 'wild card');
INSERT INTO standings VALUES (23, 2025, 'MIN', 9, 8, 0, 344, 333, NULL);
INSERT INTO standings VALUES (24, 2025, 'DET', 9, 8, 0, 481, 413, NULL);
INSERT INTO standings VALUES (25, 2025, 'CAR', 8, 9, 0, 311, 380, 'division');
INSERT INTO standings VALUES (26, 2025, 'TB', 8, 9, 0, 380, 411, NULL);
INSERT INTO standings VALUES (27, 2025, 'ATL', 8, 9, 0, 353, 401, NULL);
INSERT INTO standings VALUES (28, 2025, 'NO', 6, 11, 0, 306, 383, NULL);
INSERT INTO standings VALUES (29, 2025, 'SEA', 14, 3, 0, 483, 292, 'division');
INSERT INTO standings VALUES (30, 2025, 'LAR', 12, 5, 0, 518, 346, 'wild card');
INSERT INTO standings VALUES (31, 2025, 'SF', 12, 5, 0, 437, 371, 'wild card');
INSERT INTO standings VALUES (32, 2025, 'ARI', 3, 14, 0, 355, 488, NULL);
