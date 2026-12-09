SELECT COUNT(*)            AS teams,
       SUM(wins)           AS total_wins,
       SUM(losses)         AS total_losses,
       AVG(wins)           AS avg_wins,
       MIN(points_for)     AS fewest_pf,
       MAX(points_for)     AS most_pf
FROM standings;

SELECT COUNT(*) AS all_teams, COUNT(clinched) AS playoff_teams
FROM standings;

SELECT ROUND(AVG(points_for), 1) AS avg_pf,
	   ROUND(AVG(points_for)) AS avg_pf_whole
FROM standings;

SELECT COUNT(*) AS teams, ROUND(AVG(wins), 1) as avg_wins
FROM standings
WHERE clinched IS NOT NULL; 

SELECT clinched,
       COUNT(*)                   AS teams,
       ROUND(AVG(wins), 1)        AS avg_wins,
       ROUND(AVG(points_for), 1)  AS avg_pf,
       MIN(wins)                  AS fewest_wins,
       MAX(wins)                  AS most_wins
FROM standings
GROUP BY clinched;

-- error -- 
SELECT team_id, wins, COUNT(*)
FROM standings
GROUP BY wins;

SELECT wins, COUNT(*) AS teams
FROM standings
GROUP BY wins
ORDER BY wins DESC;

SELECT conference, division, COUNT(*) AS teams
FROM teams
GROUP BY conference, division;

SELECT wins, COUNT(*) AS teams
FROM standings
GROUP BY wins
HAVING COUNT(*) >=3
ORDER BY wins DESC;

SELECT wins, COUNT(*) AS teams, ROUND(AVG(points_for), 1) AS avg_pf
FROM standings
WHERE clinched IS NULL          -- rows: keep the 18 non-playoff teams
GROUP BY wins
HAVING COUNT(*) >= 2            -- groups: keep win totals with 2+ teams
ORDER BY wins DESC;

SELECT clinched, COUNT(*) AS teams, ROUND(AVG(wins), 1) AS avg_wins
FROM standings
WHERE clinched IS NOT NULL
GROUP BY clinched
ORDER BY avg_wins DESC, teams ASC;

-- Your Turn -- 

SELECT COUNT(*) AS teams
FROM standings
WHERE points_for >= 400;

SELECT SUM(points_against) AS total_points_allowed,
	   ROUND(AVG(points_against), 1) as avg_allowed,
	   MIN(points_against) as fewest_allowed,
	   MAX(points_against) as most_allowed
FROM standings; 

SELECT clinched,
	   SUM(points_for) AS total_points_for,
	   ROUND(AVG(points_against), 1) AS avg_points_against
FROM standings
GROUP BY clinched
ORDER BY total_points_for DESC;

SELECT losses, 
	   COUNT(*) AS teams, 
	   ROUND(AVG(points_for), 1) AS avg_pf
FROM standings
GROUP BY losses
HAVING avg_pf > 400
ORDER BY losses ASC;

SELECT COUNT(*) AS teams, conference
FROM teams
WHERE team_name LIKE 'New%' 
GROUP BY conference;

SELECT clinched, 
	   ROUND(AVG(points_for - points_against), 1) AS avg_point_diff
FROM standings
GROUP BY clinched 
ORDER BY avg_point_diff DESC;

-- practice q 15 through 20 -- 

SELECT SUM(points_for) AS total_pf,
	   SUM(points_against) AS total_pa,
	   SUM(points_for) - SUM(points_against) AS difference
FROM standings; 

SELECT clinched, 
	   COUNT(*) AS teams,
	   SUM(wins) AS total_wins,
	   ROUND(AVG(points_for), 1) AS avg_pf
FROM standings
GROUP BY clinched
ORDER BY avg_pf DESC; 

SELECT SUM(wins) AS total_wins,
	   SUM(losses) AS total_losses,
	   ROUND(AVG(points_for)) as avg_pf
FROM standings
WHERE team_id IN ('NE', 'BUF', 'MIA', 'NYJ');

SELECT wins, 
	   COUNT(*) AS teams, 
	   ROUND(AVG(points_for), 1) AS avg_pf
FROM standings
WHERE clinched IS NULL
GROUP BY wins
HAVING COUNT(*) >= 2
ORDER BY wins DESC; 

SELECT team_id, wins, points_against
FROM standings
WHERE wins IN (8, 9)
ORDER BY wins DESC, points_against ASC;

SELECT wins, 
	   COUNT(*) AS teams, 
	   ROUND(AVG(points_for - points_against), 1) AS avg_diff
FROM standings
GROUP BY wins
HAVING AVG(points_for - points_against) < 0
ORDER BY wins DESC;