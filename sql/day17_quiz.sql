SELECT count(*) as teams
FROM standings
WHERE wins BETWEEN 8 AND 10;

SELECT *
FROM teams
WHERE team_name LIKE 'New%';

-- 1. One row per: what does each row of the result stand for? team 
-- 2. Tables: which tables, and how they join (ON which key): used season_copy as it has conference while standings doesn't
-- 3. Steps: one SELECT, or CTE steps? NO CTE needed 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): WHERE AFC 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: columns team_id, wins, points_against, ORDER BY wins DESC then points_against ASC

SELECT team_id, wins, points_against
FROM season_copy
WHERE conference = 'AFC'
ORDER BY wins DESC, points_against;

SELECT team_id, RANK () OVER (ORDER BY wins DESC) as rank
FROM season_copy
WHERE division = 'NFC South';


-- 1. One row per: what does each row of the result stand for?  
-- 2. Tables: which tables, and how they join (ON which key): 
-- 3. Steps: one SELECT, or CTE steps? 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns:  ORDER BY:

SELECT team_id, wins, points_against
FROM standings
WHERE wins >= 11 AND points_against <= 340
ORDER BY team_id;

-- 1. One row per: what does each row of the result stand for?  each row is a team 
-- 2. Tables: which tables, and how they join (ON which key): pool_flat and teams left joining on team_id
-- 3. Steps: one SELECT, or CTE steps? no CTE 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): where will be used for AFC teams
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: team_id, team_name ORDER BY: team_id

SELECT t.team_id, t.team_name
FROM teams t
LEFT JOIN pool_flat p ON t.team_id = p.team_id
WHERE t.conference = 'AFC' AND p.pick_id IS NULL
ORDER BY t.team_id;

-- 1. One row per: what does each row of the result stand for?  teams 
-- 2. Tables: which tables, and how they join (ON which key): season_copy, could use teams and standings 
-- 3. Steps: one SELECT, or CTE steps? CTE to find rankings 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): where used to filter out top 3. 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: conference, team_id, points_against, pa_rank ORDER BY: conference then pa_rank

WITH ranked AS (
	SELECT conference, team_id, points_against, 
			RANK () OVER (PARTITION BY conference ORDER BY points_against) AS pa_rank
	FROM season_copy
) 

SELECT conference, team_id, points_against, pa_rank 
FROM ranked
WHERE pa_rank <= 3
ORDER BY conference, pa_rank;

SELECT COUNT(*), COUNT(clinched) FROM standings;

-- 1. One row per: what does each row of the result stand for? divisions  
-- 2. Tables: which tables, and how they join (ON which key): season_copy
-- 3. Steps: one SELECT, or CTE steps? NO CTE 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns:  ORDER BY: 

SELECT division, SUM(CASE WHEN wins > losses THEN 1 ELSE 0 END) AS winning_teams
FROM season_copy 
GROUP BY division
HAVING SUM(CASE WHEN wins > losses THEN 1 ELSE 0 END) >= 2
ORDER BY winning_teams DESC, division; 

-- 1. One row per: what does each row of the result stand for? per new label named tier  
-- 2. Tables: which tables, and how they join (ON which key): season_copy
-- 3. Steps: one SELECT, or CTE steps? Used a CTE to create the tier so I would have them to count later. 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): no filter
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: tier, afc_teams, nfc_teams ORDER BY: tier 

WITH tiers AS (
	SELECT conference, team_id, CASE	
				WHEN wins >= 11 THEN 'contender' 
				WHEN wins >= 7 THEN 'middle' 
				ELSE 'rebuild'
				END AS tier 
	FROM season_copy 
)
SELECT tier, SUM(CASE WHEN conference = 'AFC' THEN 1 ELSE 0 END) AS afc_teams, SUM(CASE WHEN conference = 'NFC' THEN 1 ELSE 0 END) AS nfc_teams 
FROM tiers
GROUP BY tier
ORDER BY tier; 

-- 1. One row per: what does each row of the result stand for? team 
-- 2. Tables: which tables, and how they join (ON which key): EXCEPT 
-- 3. Steps: one SELECT, or CTE steps? NO CTE
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: team_id ORDER BY: none

SELECT p.team_id
FROM preseason_picks p
EXCEPT	
SELECT s.team_id 
FROM standings s
WHERE clinched IS NOT NULL;

SELECT COUNT(*), COUNT(p.team_id) FROM teams t LEFT JOIN preseason_picks p ON t.team_id = p.team_id;

-- UPDATE season_copy SET win_pct = ROUND(1.0 * wins / (wins + losses + ties), 3); 

select * 
From season_copy
WHERE win_pct > .500;

-- 1. One row per: what does each row of the result stand for? player 
-- 2. Tables: which tables, and how they join (ON which key): pool_flat
-- 3. Steps: one SELECT, or CTE steps? CTE to make the row numbers 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): Used a where after the CTE to get the last spot. 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: player, game_date, team_id ORDER BY: player

WITH ranking AS ( 
	SELECT player, game_date, team_id, result,
	ROW_NUMBER() OVER (PARTITION BY player ORDER BY game_date DESC, pick_id DESC) AS pick
	FROM pool_flat
)

SELECT player, game_date, team_id, result 
FROM ranking 
WHERE pick = 1
ORDER BY player;
	
-- 1. One row per: what does each row of the result stand for? picks  
-- 2. Tables: which tables, and how they join (ON which key): pool_flat
-- 3. Steps: one SELECT, or CTE steps?  CTE used to get lag() 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides):  Used WHERE to set the two fields equal
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: pick_id, player, game_date, team_id, prev_team ORDER BY: any

WITH ranking AS ( 
	SELECT pick_id, player, game_date, team_id,
	LAG(team_id) OVER (PARTITION BY player ORDER BY game_date, pick_id) AS prev_team
	FROM pool_flat
)

SELECT pick_id, player, game_date, team_id, prev_team 
FROM ranking 
WHERE team_id = prev_team
ORDER BY player; 

-- 1. One row per: what does each row of the result stand for? each players wins   
-- 2. Tables: which tables, and how they join (ON which key): pool_flat
-- 3. Steps: one SELECT, or CTE steps? CTE to give the running wins
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides):  
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: player, game_date, team_id, result, wins_so_far ORDER BY: player, game_date, pick_id 

WITH running_wins AS (
	SELECT player, game_date, team_id, result, 
	SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) OVER (PARTITION BY player ORDER BY game_date, pick_id
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS wins_so_far
	FROM pool_flat
	ORDER BY player, game_date, pick_id 
)

SELECT player, game_date, team_id, result, wins_so_far 
FROM running_wins
;

SELECT COUNT(*) FROM standings WHERE points_for > (SELECT AVG(points_for) FROM standings);

SELECT t.conference, COUNT(*) AS total_400
FROM standings s
JOIN teams t ON t.team_id = s.team_id
WHERE s.points_for >= 400 
GROUP BY t.conference;

SELECT typeof(14), typeof('14'), typeof(14.0), typeof(NULL);

SELECT COUNT(*) 