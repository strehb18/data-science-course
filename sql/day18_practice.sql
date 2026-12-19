SELECT typeof(14), typeof('14'), typeof(14.0), typeof(NULL);

SELECT COUNT(*) FROM team_report_raw; -- Returns 34 
SELECT COUNT(DISTINCT team) FROM team_report_raw; -- Returns 33 

SELECT conf, COUNT(*) AS conf_count 
FROM team_report_raw
GROUP BY conf
ORDER BY conf_count DESC;

SELECT playoff, COUNT(*) AS playoff_count 
FROM team_report_raw
GROUP BY playoff
ORDER BY playoff_count DESC;

SELECT wins, home_games, home_attendance, MIN(home_attendance) AS min_attendance, MAX(home_attendance) AS max_attendance, typeof(home_attendance) as type_attendance
FROM team_report_raw;

SELECT SUM(home_attendance) FROM team_report_raw;

SELECT *  
FROM team_report_raw
GROUP BY team, conf, wins, losses, ties, points_for, points_against, playoff, home_games, home_attendance
HAVING COUNT(*) > 1; 

SELECT team, conf, wins, losses, ties, points_for, points_against,
       playoff, home_games, home_attendance,
       COUNT(*) AS copies
FROM team_report_raw
GROUP BY team, conf, wins, losses, ties, points_for, points_against,
         playoff, home_games, home_attendance
HAVING COUNT(*) > 1;

-- 1. One row per: what does each row of the result stand for? team   
-- 2. Tables: which tables, and how they join (ON which key): team_report_raw
-- 3. Steps: one SELECT, or CTE steps? CTE to create the cleaned columns then to remove duplicates. 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): Using DISTINCT team_id filters out duplicates be looking at the full row.  
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: team_id, conference, wins, losses, ties, points_for, points_against, playoff, home_games, home_attendance ORDER BY: none needed. 


WITH clean AS (
	SELECT UPPER(TRIM(team)) AS team_id, UPPER(TRIM(conf)) AS conference, wins, losses, ties, points_for, points_against, NULLIF(LOWER(TRIM(playoff)), '') AS playoff, home_games, CAST(REPLACE(TRIM(home_attendance), ',', '') AS INTEGER) AS  home_attendance
	FROM team_report_raw
) 

SELECT DISTINCT team_id, conference, wins, losses, ties, points_for, points_against, playoff, home_games, home_attendance
FROM clean;

SELECT COUNT(*), COUNT(DISTINCT team_id) FROM team_report; -- 32 for * and 32 for distinct 
SELECT conference, COUNT(*) FROM team_report GROUP BY conference; -- AFC = 16, NFC = 16
SELECT playoff, COUNT(*) FROM team_report GROUP BY playoff; -- Null = 18, division = 8, wild card = 6
SELECT typeof(home_attendance), COUNT(*) FROM team_report GROUP BY 1; -- integer = 32 

SELECT SUM(wins), SUM(losses), SUM(ties), SUM(points_for), SUM(points_against), SUM(home_games), SUM(home_attendance) 
FROM team_report; 

SELECT team_id, wins, losses, ties, points_for, points_against
FROM team_report
EXCEPT 
SELECT team_id, wins, losses, ties, points_for, points_against
FROM standings; 

-- 1. One row per: what does each row of the result stand for? team  
-- 2. Tables: which tables, and how they join (ON which key): team_report
-- 3. Steps: one SELECT, or CTE steps? NO CTE needed. 
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): Filtering done with sorting. 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: team_id, home_games, avg_crowd ORDER BY: avg_crowd DESC, team_id 

SELECT team_id, home_games, ROUND(home_attendance * 1.0 / home_games) AS avg_crowd
FROM team_report
ORDER BY avg_crowd DESC, team_id
LIMIT 5; 

-- 1. One row per: what does each row of the result stand for? conference 
-- 2. Tables: which tables, and how they join (ON which key): team_report
-- 3. Steps: one SELECT, or CTE steps?  NO CTE
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): No where or HAVING. GROUP BY conference 
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: conference, total_attendance, home_games, avg_crowd ORDER BY: conference 

SELECT conference, SUM(home_attendance) AS total_attendance, SUM(home_games) AS home_games, ROUND(SUM(home_attendance) * 1.0 / SUM(home_games)) AS avg_crowd
FROM team_report 
GROUP BY conference
ORDER BY conference;

-- 1. One row per: what does each row of the result stand for? conference 
-- 2. Tables: which tables, and how they join (ON which key): team_report
-- 3. Steps: one SELECT, or CTE steps?  
-- 4. Filter: what goes in WHERE (one row decides) and what goes in HAVING (the group decides): Where used to filter 70000 and HAVING used to get 7 or more teams. GROUP by conference
-- 5. Output: exact columns and names, ORDER BY with a direction for each column, and the answer line: Columns: conference, big_crowd_teams ORDER BY: conference 

SELECT conference, COUNT(team_id) AS big_crowd_teams
FROM team_report
WHERE home_attendance * 1.0 / home_games >= 70000
GROUP BY conference
HAVING  COUNT(team_id) >= 7 
ORDER BY conference;

WITH winning AS (
	SELECT team_id, CASE
			WHEN wins > losses THEN 'winning' 
			ELSE 'not winning'
			END AS record_group, 
			home_attendance * 1.0 / home_games AS avg_crowd 
	FROM team_report
)

SELECT record_group, COUNT(team_id) AS teams, ROUND(AVG(avg_crowd)) AS avg_crowd 
FROM winning
GROUP BY record_group
ORDER BY record_group;
			
SELECT r.team_id, t.division, MAX(ROUND(home_attendance * 1.0 / home_games)) AS avg_crowd 
FROM team_report r
JOIN teams t ON t.team_id = r.team_id 
GROUP BY t.division 
ORDER BY avg_crowd DESC;

WITH att_rank AS (
	SELECT r.team_id, t.division, ROUND(home_attendance * 1.0 / home_games) AS avg_crowd, 
	RANK () OVER (PARTITION BY t.division ORDER BY home_attendance * 1.0 / home_games DESC) AS att_ranking	
	FROM team_report r
	JOIN teams t ON t.team_id = r.team_id 
) 

SELECT team_id, division, avg_crowd 
FROM att_rank
WHERE att_ranking = 1 
GROUP BY division
ORDER BY avg_crowd DESC;
