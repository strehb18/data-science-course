-- DW1 warmup
WITH ranks AS (
		SELECT t.conference, t.team_id, s.points_for, 
		RANK() OVER (PARTITION BY t.conference ORDER BY s.wins DESC) AS wins_rank
		FROM teams t
		JOIN standings s ON t.team_id = s.team_id
		)

SELECT conference, team_id, points_for, wins_rank
FROM ranks
WHERE wins_rank <= 4
ORDER BY conference, wins_rank;

WITH ranks AS (
		SELECT t.conference, t.team_id, s.points_for, 
		ROW_NUMBER() OVER (PARTITION BY t.conference ORDER BY s.wins DESC, s.points_for DESC) AS wins_rank
		FROM teams t
		JOIN standings s ON t.team_id = s.team_id
		)

SELECT conference, team_id, points_for, wins_rank
FROM ranks
WHERE wins_rank <= 4
ORDER BY conference, wins_rank;		

-- DW2 Warmup

SELECT t.conference, t.team_id, s.points_for, 
		s.points_for - LEAD(s.points_for) OVER (PARTITION BY t.conference ORDER BY points_for DESC) AS lead_over_next
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
ORDER BY t.conference, s.points_for DESC;

SELECT team_id FROM preseason_picks
INTERSECT
SELECT team_id FROM standings WHERE clinched IS NOT NULL;
-- 5 rows: BUF, CHI, NE, PHI, SF

SELECT team_id FROM preseason_picks
EXCEPT
SELECT team_id FROM standings WHERE clinched IS NOT NULL;

WITH playoff AS (
    SELECT team_id FROM standings WHERE clinched IS NOT NULL
),
picked AS (
    SELECT team_id FROM preseason_picks
)
SELECT team_id, 'hit' AS pick_status
FROM (SELECT team_id FROM picked INTERSECT SELECT team_id FROM playoff)
UNION ALL
SELECT team_id, 'miss'
FROM (SELECT team_id FROM picked EXCEPT SELECT team_id FROM playoff)
ORDER BY pick_status, team_id;

-- List every team that won its division OR won 12 or more games, each team once.

SELECT team_id  
FROM standings 
WHERE clinched = 'division'  
UNION ALL
SELECT team_id 
FROM standings 
WHERE wins >= 12
ORDER BY team_id;  

-- Ann and Ben picks 
WITH clean AS (
    SELECT entry_id, team_pick, 
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)

SELECT team_id FROM clean WHERE player = 'Ann'
INTERSECT
SELECT team_id FROM clean WHERE player = 'Ben';

SELECT team_pick FROM pickem_log WHERE player = 'Ann'
INTERSECT 
SELECT team_pick FROM pickem_log WHERE player = 'Ben';

WITH clean AS (
    SELECT entry_id, team_pick, 
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)
 
SELECT team_id FROM standings WHERE clinched IS NOT NULL
EXCEPT 
SELECT team_id FROM clean
ORDER BY team_id;

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)

SELECT entry_id, game_date, player, team_id
FROM clean
WHERE game_date >= DATE((SELECT MAX(game_date) FROM clean), '-14 days') 
ORDER BY game_date, player;

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)
SELECT c.entry_id, p.team_pick, c.team_id
FROM clean c 
JOIN pickem_log p ON c.entry_id = p.entry_id
WHERE p.team_pick <> c.team_id
ORDER BY c.entry_id; 

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
), deduped AS (
				SELECT DISTINCT game_date, player, team_id, result FROM clean
				)
SELECT d.player, COUNT(*) AS picks, SUM(s.clinched IS NOT NULL) AS playoff_picks 
FROM deduped d 
JOIN standings s ON d.team_id = s.team_id
GROUP BY d.player
ORDER BY playoff_picks DESC, d.player;
			

SELECT team_id FROM standings WHERE wins >= 10 INTERSECT SELECT team_id FROM standings WHERE points_against < 350;

SELECT COUNT(*) FROM (SELECT DISTINCT * FROM pickem_log);

SELECT 'playoff teams' AS grp, ROUND(AVG(points_for), 1) AS avg_pf 
FROM standings 
WHERE clinched IS NOT NULL
UNION ALL 
SELECT 'non-playoffs teams' AS grp, ROUND(AVG(points_for), 1) AS avg_pf 
FROM standings 
WHERE clinched IS NULL;

SELECT t.team_id 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
WHERE t.conference = 'AFC' AND s.wins >= 10 
EXCEPT 
SELECT team_id FROM standings WHERE clinched = 'division'
ORDER BY team_id; 

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)

SELECT game_date, COUNT(*) AS entries, CAST(julianday(game_date) - julianday('2025-09-07') AS INTEGER) / 7 + 1 AS week
FROM clean 
GROUP BY game_date
ORDER BY game_date;

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
) 	

SELECT c.player, COUNT(DISTINCT p.player) AS spellings
FROM clean c
JOIN pickem_log p ON c.entry_id = p.entry_id
GROUP BY c.player
ORDER BY c.player;

WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
)  	
SELECT c.entry_id, p.result AS raw_result, COALESCE(c.result, 'not graded') AS clean_result 
FROM pickem_log p 
JOIN clean c ON p.entry_id = c.entry_id
WHERE p.result IS NULL OR TRIM(p.result) = '' OR p.result <> UPPER(p.result) 
ORDER BY c.entry_id; 
 
WITH clean AS (
    SELECT entry_id,
           CASE WHEN entry_date LIKE '__/__/____'
                THEN SUBSTR(entry_date, 7, 4) || '-' || SUBSTR(entry_date, 1, 2) || '-' || SUBSTR(entry_date, 4, 2)
                ELSE entry_date
           END AS game_date,
           UPPER(SUBSTR(TRIM(player), 1, 1)) || LOWER(SUBSTR(TRIM(player), 2)) AS player,
           CASE WHEN UPPER(TRIM(team_pick)) = 'JAC' THEN 'JAX'
                ELSE UPPER(TRIM(team_pick))
           END AS team_id,
           UPPER(NULLIF(TRIM(result), '')) AS result
    FROM pickem_log
), deduped AS (
			SELECT DISTINCT game_date, player, team_id, result FROM clean
), running_wins AS (
		SELECT player, game_date, 
		SUM(result = 'W') OVER (
		PARTITION BY player
		ORDER BY game_date, team_id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
		) AS running_wins
FROM deduped 
ORDER BY game_date 
) 
SELECT player, MIN(game_date) AS reached_3
FROM running_wins 
WHERE running_wins >= 3
GROUP BY player
ORDER BY reached_3;