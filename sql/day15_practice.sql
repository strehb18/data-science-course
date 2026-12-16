-- 1. One row per what? per team
-- 2. Which tables? teams and standings
-- 3. What CTE steps, if any? I will use a CTE to find the row number
-- 4. Where does the filter go? rn will need to be 2 or less. 
-- 5. Which columns, what ORDER BY, and what's the answer line? division, team_id, points_for, rn 

WITH rank AS (
	SELECT t.division, t.team_id, s.points_for, 
			ROW_NUMBER () OVER (PARTITION BY t.division ORDER BY s.points_for DESC, t.team_id) AS rn
	FROM teams t 
	JOIN standings s ON t.team_id = s.team_id)
	
SELECT division, team_id, points_for, rn 
FROM rank
WHERE rn <= 2
ORDER BY division, rn;

SELECT DISTINCT points_for AS second_highest
FROM standings
ORDER BY points_for DESC
LIMIT 1 OFFSET 1;

SELECT MAX(points_for) AS second_highest
FROM standings
WHERE points_for < (SELECT MAX(points_for) FROM standings);

-- 1. One row per what? per team that made the playoffs without a preseason_pick
-- 2. Which tables? preseason_picks and standings
-- 3. What CTE steps, if any? NO CTE 
-- 4. Where does the filter go? filtering on if clinched is not null and predicted_wins is null which means no pick made
-- 5. Which columns, what ORDER BY, and what's the answer line? team_id, wins 

SELECT s.team_id, s.wins
FROM standings s 
LEFT JOIN preseason_picks p ON s.team_id = p.team_id
WHERE clinched IS NOT NULL AND predicted_wins IS NULL
ORDER BY s.wins DESC, s.team_id; 

SELECT t.conference, 
		SUM(CASE WHEN s.wins >= 10 THEN 1 ELSE 0 END) AS ten_plus, 
		SUM(CASE WHEN s.wins < 10 THEN 1 ELSE 0 END) AS under_ten
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
GROUP BY t.conference
ORDER BY t.conference;

SELECT wins, COUNT(*) AS team_count
FROM standings 
GROUP BY wins
HAVING COUNT(*) > 3
ORDER BY team_count DESC, wins DESC;
