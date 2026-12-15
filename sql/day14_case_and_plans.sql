SELECT team_id, points_against,
       CASE
           WHEN points_against < 330 THEN 'strong'
           WHEN points_against < 400 THEN 'average'
           ELSE 'weak'
       END AS defense
FROM standings
ORDER BY points_against;

SELECT t.conference,
       SUM(CASE WHEN s.wins <= 5 THEN 1 ELSE 0 END) AS five_or_fewer,
       COUNT(*) AS teams
FROM standings s
JOIN teams t ON s.team_id = t.team_id
GROUP BY t.conference
ORDER BY t.conference;

SELECT team_id, wins,
       CASE WHEN wins >= 12 THEN 'elite'
            WHEN wins >= 9 THEN 'winning'
            ELSE 'losing'
       END AS tier
FROM standings
ORDER BY wins DESC, team_id;

SELECT SUM(CASE WHEN wins >= 12 THEN 1 ELSE 0 END) AS elite,  
		SUM(CASE WHEN wins BETWEEN 9 AND 11 THEN 1 ELSE 0 END) AS winning,
		SUM( CASE WHEN wins < 9 THEN 1 ELSE 0 END) AS losing
FROM standings; 

SELECT CASE WHEN wins >= 12 THEN 'elite'
            WHEN wins >= 9 THEN 'winning'
            ELSE 'losing'
       END AS tier, 
	   COUNT(*) AS teams 
FROM standings
GROUP BY tier 
ORDER BY teams DESC;

SELECT t.conference, 
		SUM(CASE WHEN s.wins >= 12 THEN 1 ELSE 0 END) AS elite_teams,
		SUM(CASE WHEN s.clinched = 'wild card' THEN 1 ELSE 0 END) AS wild_cards
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
GROUP BY t.conference
ORDER BY t.conference;

SELECT team_id, CASE
		WHEN clinched = 'division' THEN 'Division Winner'
		WHEN clinched = 'wild card' THEN 'Wild Card'
		ELSE 'Missed Playoffs' 
		END AS status, 
		COUNT(*) OVER (PARTITION BY clinched) AS teams
 FROM standings
 ORDER BY teams DESC, team_id;

 SELECT CASE WHEN clinched IS NULL THEN 'Missed playoffs'
            WHEN clinched = 'division' THEN 'Division winner'
            ELSE 'Wild card'
       END AS status,
       COUNT(*) AS teams
FROM standings
GROUP BY status
ORDER BY teams DESC;

-- 1. One row per: 
-- 2. Tables: 
-- 3. Steps: 
-- 4. Filters: 
-- 5. Columns: 

-- 1. One row per: division
-- 2. Tables: teams + standings
-- 3. Steps: GROUP BY division, with AVG(points_for) and COUNT(clinched)
-- 4. Filters: WHERE COUNT(playoff_teams) >= 2
-- 5. Columns: division, playoff_teams, avg_pf. ORDER BY avg_pf DESC

SELECT t.division, 
		COUNT(s.clinched) AS playoff_teams, 
		ROUND(AVG(s.points_for), 1) AS avg_pf
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
GROUP BY t.division 
HAVING COUNT(s.clinched) >= 2
ORDER BY avg_pf DESC;

-- 1. One row per: division as a single team
-- 2. Tables: teams and standings
-- 3. Steps: Get the highest scoring team with max by division, Group by division 
-- 4. Filters: You filter to get the highest scoring team by division, done in group by. 
-- 5. Columns: division, team_id, points_for, made_playoffs ORDER BY division

SELECT t.division, t.team_id, MAX(s.points_for) AS points_for, 
		CASE 
			WHEN s.clinched IS NOT NULL THEN 'yes'
			ELSE 'no'
			END AS made_playoffs 
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
GROUP BY t.division
ORDER BY t.division, t.team_id;

WITH ranked AS (
	SELECT t.division, t.team_id, s.points_for,
			ROW_NUMBER() OVER (PARTITION BY t.division ORDER BY s.points_for DESC, t.team_id) AS rn, 
			CASE 
				WHEN s.clinched IS NOT NULL THEN 'yes'
				ELSE 'no'
				END AS made_playoffs 
	FROM teams t 
	JOIN standings s ON t.team_id = s.team_id
	) 
	
SELECT division, team_id, points_for , made_playoffs
FROM ranked
WHERE rn = 1
ORDER BY division;

-- 1. One row per: team in preseason_picks
-- 2. Tables: preseason_picks and standings
-- 3. Steps: Join standings to p_p, Need to minus predicted from wins
-- 4. Filters: no filters needed
-- 5. Columns: team_id, predicted_wins, wins, diff. Order by diff 

SELECT p.team_id, p.predicted_wins, s.wins, s.wins - p.predicted_wins AS diff
FROM preseason_picks p
JOIN standings s ON p.team_id = s.team_id 
ORDER BY diff DESC, p.team_id;


