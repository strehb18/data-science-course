SELECT player, COUNT(DISTINCT player_email) AS emails
FROM pool_flat
GROUP BY player
ORDER BY player;

-- 1. One row per: player 
-- 2. Tables: picks and players 
-- 3. Steps (GROUP BY, window, CTE, or none): Need to group by players, need the totals for wins and losses. 
-- 4. Filters, and where each one goes: None now
-- 5. Columns, ORDER BY, answer: player, wins, losses; ORDER BY wins DESC

SELECT pl.player, 
		SUM(pk.result = 'W') AS wins, 
		SUM(pk.result = 'L') AS losses 
FROM picks pk
JOIN players pl ON pk.player_id = pl.player_id
GROUP BY pl.player 
ORDER BY wins DESC, losses, pl.player;

SELECT pl.player,
       SUM(CASE WHEN pk.result = 'W' THEN 1 ELSE 0 END) AS wins,
       SUM(CASE WHEN pk.result = 'L' THEN 1 ELSE 0 END) AS losses
FROM picks pk
JOIN players pl ON pk.player_id = pl.player_id
GROUP BY pl.player
ORDER BY wins DESC, losses, pl.player;

SELECT COUNT(*) 
from pool_flat
where player = 'Ben';

CREATE INDEX IF NOT EXISTS idx_standings_team ON standings(team_id);

EXPLAIN QUERY PLAN
SELECT * FROM standings WHERE UPPER(team_id) = 'KC';

EXPLAIN QUERY PLAN
SELECT * FROM standings WHERE team_id = 'KC';

-- 1. One row per: team
-- 2. Tables: teams and standings
-- 3. Steps (GROUP BY, window, CTE, or none): group by conference
-- 4. Filters, and where each one goes: where got_outscored is yes
-- 5. Columns, ORDER BY, answer: conference, outscored, got_outscored, ORDER BY conference

SELECT t.conference, 
		SUM(CASE WHEN (s.points_for - s.points_against) > 0 THEN 1 ELSE 0 END) AS outscored, 
		SUM(CASE WHEN (s.points_for - s.points_against) < 0 THEN 1 ELSE 0 END) AS got_outscored
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
GROUP BY t.conference
ORDER BY t.conference;

-- 1. One row per: offense type
-- 2. Tables: standings 
-- 3. Steps (GROUP BY, window, CTE, or none): Group by
-- 4. Filters, and where each one goes: 
-- 5. Columns, ORDER BY, answer: offense, teams, avg_wins ORDER BY avg_wins 

SELECT CASE	
		WHEN points_for >= 450 THEN 'high'
		WHEN points_for >= 350 THEN 'middle'
		ELSE 'low'
		END AS offense, 
		COUNT(*) AS teams, 
		ROUND(AVG(wins), 1) AS avg_wins
FROM standings 
GROUP BY offense
ORDER BY avg_wins DESC;

-- 1. One row per: group of playoffs
-- 2. Tables: season_copy
-- 3. Steps (GROUP BY, window, CTE, or none): group by
-- 4. Filters, and where each one goes: none
-- 5. Columns, ORDER BY, answer: made_playoffs, teams

SELECT made_playoffs, COUNT(*) AS teams
FROM season_copy
GROUP BY made_playoffs; 

-- 1. One row per: player 
-- 2. Tables: pool_flat, teams
-- 3. Steps (GROUP BY, window, CTE, or none): Group by player
-- 4. Filters, and where each one goes: no overall filter just using sum
-- 5. Columns, ORDER BY, answer: player, picks, afc_picks, nfc_picks  ORDER BY player 
	
SELECT p.player, COUNT(*) AS picks, 
		SUM(CASE WHEN t.conference = 'AFC' THEN 1 ELSE 0 END) AS afc_picks, 
		SUM(CASE WHEN t.conference = 'NFC' THEN 1 ELSE 0 END) AS nfc_picks 
FROM pool_flat p
JOIN teams t ON t.team_id = p.team_id 
GROUP BY p.player
ORDER BY p.player;



