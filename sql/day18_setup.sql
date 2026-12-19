-- Day 18 setup: team_report_raw (34 rows)
-- A raw season export, messy on purpose. Wins, losses, ties and points are the real 2025
-- standings; home attendance is ESPN's 2025 regular-season figures. Save as sql/day18_setup.sql.
DROP TABLE IF EXISTS team_report_raw;
CREATE TABLE team_report_raw (
    row_id          INTEGER PRIMARY KEY,
    team            TEXT,
    conf            TEXT,
    wins            INTEGER,
    losses          INTEGER,
    ties            INTEGER,
    points_for      INTEGER,
    points_against  INTEGER,
    playoff         TEXT,
    home_games      INTEGER,
    home_attendance TEXT
);

INSERT INTO team_report_raw VALUES
(1, 'NE', 'AFC', 14, 3, 0, 490, 320, 'division', 9, '581,652'),
(2, 'BUF', 'AFC', 12, 5, 0, 481, 365, 'wild card', 9, '637,896'),
(3, 'MIA', 'afc', 7, 10, 0, 347, 424, '', 9, '604,106'),
(4, 'nyj', 'AFC', 3, 14, 0, 300, 503, NULL, 9, '660,246'),
(5, 'PIT', 'AFC', 10, 7, 0, 397, 387, 'division', 9, '604,923'),
(6, 'BAL', 'AFC', 8, 9, 0, 424, 398, NULL, 9, '632,654'),
(7, 'CIN', 'AFC ', 6, 11, 0, 414, 492, NULL, 9, '584,543'),
(8, 'CLE', 'AFC', 5, 12, 0, 279, 379, '', 9, '581,941'),
(9, 'JAX', 'AFC', 13, 4, 0, 474, 336, 'Division', 9, '580,013'),
(10, 'HOU', 'AFC', 12, 5, 0, 404, 295, 'wild card', 9, '637,391'),
(11, 'IND', 'AFC', 8, 9, 0, 466, 412, NULL, 9, '594,794'),
(12, 'TEN', 'AFC', 3, 14, 0, 284, 478, '', 9, '530,037'),
(13, 'DEN', 'AFC', 14, 3, 0, 401, 311, 'division', 9, '677,305'),
(14, 'LAC', 'AFC', 11, 6, 0, 368, 340, 'wild card ', 9, '620,105'),
(15, 'kc ', 'AFC', 6, 11, 0, 362, 328, NULL, 9, '661,146'),
(16, 'LV', 'Afc', 3, 14, 0, 241, 432, NULL, 9, '560,341'),
(17, ' Phi', 'NFC', 11, 6, 0, 379, 325, 'division', 8, '559,032'),
(18, 'DAL', 'NFC', 7, 9, 1, 471, 511, NULL, 8, '743,934'),
(19, 'WAS', 'Nfc ', 5, 12, 0, 356, 451, '', 8, '514,362'),
(20, 'MIN', 'NFC', 9, 8, 0, 344, 333, NULL, 8, '534,738'),
(21, 'NYG', 'NFC', 4, 13, 0, 381, 439, NULL, 8, '638,295'),
(22, 'CHI', 'NFC', 11, 6, 0, 441, 415, ' division', 8, '465,014 '),
(23, 'GB', 'NFC', 9, 7, 1, 391, 360, 'wild card', 8, '622,788'),
(24, 'MIN', 'NFC', 9, 8, 0, 344, 333, NULL, 8, '534,738'),
(25, 'Det ', 'NFC', 9, 8, 0, 481, 413, NULL, 8, '516,719'),
(26, 'CAR', 'NFC', 8, 9, 0, 311, 380, 'division', 8, '579,343'),
(27, 'TB', ' NFC', 8, 9, 0, 380, 411, NULL, 8, ' 509,124'),
(28, 'KC', 'afc', 6, 11, 0, 362, 328, NULL, 9, '661,146'),
(29, 'ATL', 'NFC', 8, 9, 0, 353, 401, NULL, 8, '564,798'),
(30, 'NO', 'NFC', 6, 11, 0, 306, 383, '', 8, '560,290'),
(31, 'SEA', 'NFC', 14, 3, 0, 483, 292, 'division', 8, '549,924'),
(32, ' LAR ', 'NFC', 12, 5, 0, 518, 346, 'WILD CARD', 8, '585,883'),
(33, 'sf', 'NFC', 12, 5, 0, 437, 371, 'wild card', 8, '569,416'),
(34, 'ARI', 'nfc', 3, 14, 0, 355, 488, '', 8, '508,197');

SELECT COUNT(*) FROM team_report_raw;  -- expect 34
