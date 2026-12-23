SELECT conference, COUNT(*) AS playoff_teams, 
		ROUND(SUM(wins) * 1.0 / (SUM(wins) + SUM(losses) + SUM(ties)), 3) AS win_pct
FROM season_copy
WHERE clinched IS NOT NULL
GROUP BY conference
ORDER BY conference; 

WITH div_avg AS (
	SELECT division, ROUND(AVG(points_for), 1) AS division_avg
	FROM season_copy 
	GROUP BY division 
) 

SELECT a.division, a.team_id, a.points_for, b.division_avg
FROM season_copy a 
JOIN div_avg b ON a.division = b.division
WHERE a.points_for > b.division_avg 
ORDER BY a.division, points_for DESC;