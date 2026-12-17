SELECT * 
FROM pool_flat
WHERE result <> 'W';

-- 1. One row per what? team
-- 2. Which tables? season_copy which has standings info and conference and division
-- 3. CTE steps, if any? created a cte to better rank then filter with WHERE. 
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? filtering by rn = 3 
-- 5. Columns, ORDER BY (every column), and the answer line: ORDER BY was team_id, ANSWER: 4 rows return with 12 wins, BUF, HOU, LAR, SF

WITH ranked AS (
	SELECT conference, team_id, wins, 
			DENSE_RANK() OVER (ORDER BY wins DESC) AS rn 
	FROM season_copy
)
SELECT team_id, wins
FROM ranked
WHERE rn = 3
ORDER BY team_id;

-- 1. One row per what? teams
-- 2. Which tables? season_copy
-- 3. CTE steps, if any? I will use a CTE to get the placement 
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? WHERE and it will be after the CTE. 
-- 5. Columns, ORDER BY (every column), and the answer line: conference, team_id, wins, conf_rank, ORDER BY is conference, conf_rank, team_id ANSWER: 

WITH ranked AS (
    SELECT conference, team_id, wins,
           RANK() OVER (PARTITION BY conference ORDER BY wins DESC) AS conf_rank
    FROM season_copy
)
SELECT conference, team_id, wins, conf_rank
FROM ranked
WHERE conf_rank <= 2
ORDER BY conference, conf_rank, team_id; 

-- 1. One row per what? team
-- 2. Which tables? season_copy
-- 3. CTE steps, if any? Yes, to sort teams by division
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? WHERE to filter to the second place team in points_for. 
-- 5. Columns, ORDER BY (every column), and the answer line: division, team_id, points_for; ORDER BY division 

WITH ranked AS (
    SELECT division, team_id, points_for,
           ROW_NUMBER() OVER (PARTITION BY division ORDER BY points_for DESC, team_id) AS div_rank
    FROM season_copy
) 

SELECT division, team_id, points_for
FROM ranked
WHERE div_rank = 2
ORDER BY division; 

WITH ranked AS (
    SELECT division, team_id, points_for,
           ROW_NUMBER() OVER (ORDER BY points_for DESC, team_id) AS points_rank 
    FROM season_copy
) 

SELECT AVG(points_for) AS median_pf, (SELECT AVG(points_for) AS avg_pf FROM season_copy) AS avg_pf
FROM ranked
WHERE points_rank = 16 OR points_rank = 17;
 
-- 1. One row per what? division 
-- 2. Which tables? season_copy
-- 3. CTE steps, if any? No CTE
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? WHERE determines playoff teams, HAVING sorts to greater than 420. 
-- 5. Columns, ORDER BY (every column), and the answer line: Col = division, playoff_teams, avg_pf, SOrting by avg_pf highest first. 

SELECT division, COUNT(*) AS playoff_teams, ROUND(AVG(points_for), 1) AS avg_pf
FROM season_copy
WHERE clinched IS NOT NULL
GROUP BY division
HAVING AVG(points_for) > 420
ORDER BY avg_pf DESC; 

-- 1. One row per what?  player
-- 2. Which tables? pool_flat
-- 3. CTE steps, if any? No CTE
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? WHERE is used to remove NULL values. 
-- 5. Columns, ORDER BY (every column), and the answer line: Col = player, graded, wins and win_pct , Sorting by win_pct DESC. 

SELECT player, 
		COUNT(*) AS graded, 
		SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) AS wins, 
		ROUND(100.0 * SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) / COUNT(*), 1) AS win_pct
FROM pool_flat
WHERE result IS NOT NULL
GROUP BY player
ORDER BY win_pct DESC, player; 

-- 1. One row per what?  group playoff or missed. 
-- 2. Which tables? season_copy
-- 3. CTE steps, if any? NO CTE
-- 4. Filter: what is it, and WHERE, HAVING or after a CTE? filtering occurs on group by so no where or having.
-- 5. Columns, ORDER BY (every column), and the answer line: Col = status, teams, scored_400, pct_400; Sorting by pct_400 DESC. 

SELECT CASE
			WHEN clinched IS NOT NULL THEN 'playoffs' 
			ELSE 'missed'
			END AS status, 
		COUNT(team_id) AS teams, 
		SUM(CASE WHEN points_for >= 400 THEN 1 ELSE 0 END) AS scored_400, 
		ROUND(100.0 * SUM(CASE WHEN points_for >= 400 THEN 1 ELSE 0 END) / COUNT(team_id), 1) AS pct_400 
FROM season_copy 
GROUP BY status
ORDER BY pct_400 DESC;

SELECT division, MIN(wins) AS fewest_wins
FROM season_copy
GROUP BY division
HAVING MIN(wins) >= 6
ORDER BY division;

SELECT a.team_id AS team_1, b.team_id AS team_2, a.points_for
FROM season_copy a
JOIN season_copy b
  ON a.points_for = b.points_for
 AND a.team_id < b.team_id
ORDER BY team_1, team_2;

SELECT a.division, a.team_id AS team, a.points_for, b.team_id AS winner, b.points_for AS winner_pf
FROM season_copy a
JOIN season_copy b
	ON a.division = b.division
	AND a.points_for > b.points_for
WHERE b.clinched = 'division'
ORDER BY a.division, a.points_for DESC;

SELECT p.player AS player_1, f.player AS player_2, p.team_id 
FROM pool_flat p
JOIN pool_flat f
	ON p.team_id = f.team_id
	AND p.player < f.player
ORDER BY p.team_id; 
	
SELECT a.team_id AS team_1, a.wins, COUNT(b.team_id) AS teams_ahead
FROM season_copy a
LEFT JOIN season_copy b
	ON a.conference = b.conference 
	 AND b.wins > a.wins
WHERE a.conference = 'NFC' 
GROUP BY a.team_id
ORDER BY teams_ahead;

SELECT player, team_id, COUNT(*) AS times
FROM pool_flat
GROUP BY player, team_id
HAVING COUNT(*) > 1
ORDER BY player, team_id;

SELECT pick_id, player, team_id,
       ROW_NUMBER() OVER (PARTITION BY player, team_id ORDER BY pick_id) AS copy_num
FROM pool_flat;

SELECT entry_date, player, team_pick, COUNT(*) AS copies 
FROM pickem_log 
GROUP BY entry_date, player, team_pick
HAVING COUNT(*) > 1
ORDER BY copies;

SELECT entry_id, entry_date, player, team_pick
FROM pickem_log
WHERE player = 'Cara' AND team_pick = 'PHI' AND entry_date = '2025-10-05'
ORDER BY entry_id;

WITH numbered AS (
    SELECT entry_id, entry_date, player, team_pick,
           ROW_NUMBER() OVER (
               PARTITION BY entry_date, player, team_pick      -- what makes two rows "the same"?
               ORDER BY entry_id          -- so the lowest entry_id gets 1
           ) AS copy_num
    FROM pickem_log
)
SELECT entry_id, entry_date, player, team_pick
FROM numbered
WHERE copy_num > 1;  

SELECT t.team_id, COUNT(p.team_id) AS times_picked
FROM teams t
LEFT JOIN pool_flat p
	ON t.team_id = p.team_id
WHERE t.conference = 'AFC'
GROUP BY t.team_id
ORDER BY times_picked DESC, t.team_id;

SELECT t.team_id
FROM teams t 
LEFT JOIN pool_flat p 
	ON t.team_id = p.team_id 
WHERE t.conference = 'AFC' AND p.team_id IS NULL
ORDER BY t.team_id;

WITH graded AS (
    SELECT player, game_date, team_id, result,
           LAG(result) OVER (PARTITION BY player ORDER BY game_date, pick_id) AS prev_result
    FROM pool_flat
    WHERE result IS NOT NULL
)
SELECT player, game_date, team_id
FROM graded
WHERE result = 'L' AND prev_result = 'W'
ORDER BY player, game_date;

WITH graded AS (
	SELECT player, game_date, team_id, result,
		ROW_NUMBER () OVER (PARTITION BY player ORDER BY game_date DESC, pick_id DESC) AS pick_order
	FROM pool_flat)
		
SELECT player, game_date, team_id, result
FROM graded 
WHERE pick_order = 1
ORDER BY player;

WITH running AS ( 
	SELECT pick_id, player, game_date, team_id, result, 
	SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) OVER (
		PARTITION BY player
		ORDER BY game_date, pick_id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_wins
	FROM pool_flat 
) 

SELECT player, game_date, team_id, result, running_wins
FROM running
ORDER BY player, game_date, pick_id;
 
WITH prev_result AS (
	SELECT player, game_date, team_id, result, 
	LAG(result) OVER (PARTITION BY player ORDER BY game_date, pick_id) 
	AS prev 
	FROM pool_flat
	WHERE result IS NOT NULL)
	
SELECT player, game_date, team_id	
FROM prev_result
WHERE result = 'W' AND prev = 'L'
ORDER BY player, game_date; 