-- Which teams allowed fewer points than the average for their own division?

WITH div_avg AS (
	SELECT t.division, AVG(s.points_against) AS pa_avg_by_div
	FROM standings s 
	JOIN teams t ON t.team_id = s.team_id
	GROUP BY t.division
)

SELECT t.team_name, t.division, s.points_against  
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
JOIN div_avg d ON t.division = d.division
WHERE s.points_against < d.pa_avg_by_div
ORDER BY t.division, s.points_against; 
	
