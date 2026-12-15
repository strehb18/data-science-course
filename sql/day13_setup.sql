
-- Day 13 practice table: pickem_log (MADE-UP office pick'em entries for practice, not real data)
-- The mess is on purpose: mixed date formats, extra spaces, mixed case, a team-code typo,
-- blank and NULL results, and one entry typed in twice.
-- Run this whole file in DB Browser AFTER nfl_2025_setup.sql (and day10_setup.sql).
-- It adds one table and leaves teams, standings and preseason_picks alone.
 
DROP TABLE IF EXISTS pickem_log;
 
CREATE TABLE pickem_log (
    entry_id    INTEGER PRIMARY KEY,
    entry_date  TEXT,       -- mostly 'YYYY-MM-DD', some 'MM/DD/YYYY'
    player      TEXT,       -- Ann, Ben or Cara (typed different ways)
    team_pick   TEXT,       -- should match teams.team_id
    result      TEXT        -- 'W', 'L', blank '' or NULL (not graded yet)
);
 
INSERT INTO pickem_log VALUES (1,  '2025-09-07', 'Ann',   'KC',   'L');
INSERT INTO pickem_log VALUES (2,  '2025-09-07', 'ben',   'buf',  'W');
INSERT INTO pickem_log VALUES (3,  '2025-09-07', 'Cara ', 'PHI',  'W');
INSERT INTO pickem_log VALUES (4,  '09/14/2025', 'Ann',   ' DEN', 'W');
INSERT INTO pickem_log VALUES (5,  '09/14/2025', 'BEN',   'BUF',  'W');
INSERT INTO pickem_log VALUES (6,  '2025-09-14', 'Cara',  'jac',  'W');
INSERT INTO pickem_log VALUES (7,  '2025-09-21', ' ann',  'SEA',  'W');
INSERT INTO pickem_log VALUES (8,  '2025-09-21', 'Ben',   'NYJ',  'L');
INSERT INTO pickem_log VALUES (9,  '2025-09-21', 'Cara',  'DET',  'w');
INSERT INTO pickem_log VALUES (10, '09/28/2025', 'Ann',   'NE',   'W');
INSERT INTO pickem_log VALUES (11, '2025-09-28', 'Ben',   'KC ',  'L');
INSERT INTO pickem_log VALUES (12, '2025-09-28', 'Cara',  'LAR',  NULL);
INSERT INTO pickem_log VALUES (13, '2025-10-05', 'Ann',   'HOU',  '');
INSERT INTO pickem_log VALUES (14, '2025-10-05', 'Ben',   'Sea',  'W');
INSERT INTO pickem_log VALUES (15, '2025-10-05', 'Cara',  'PHI',  'L');
INSERT INTO pickem_log VALUES (16, '2025-10-05', 'Cara',  'PHI',  'L');
INSERT INTO pickem_log VALUES (17, '10/12/2025', 'ANN',   'CHI',  'W');
INSERT INTO pickem_log VALUES (18, '2025-10-12', 'Ben',   'DEN',  'W');
INSERT INTO pickem_log VALUES (19, '2025-10-12', 'cara',  'JAX',  'W');
INSERT INTO pickem_log VALUES (20, '2025-10-12', 'Ben',   'GB',   NULL);

SELECT COUNT(*) FROM pickem_log;