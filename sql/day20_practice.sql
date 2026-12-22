-- result should return the division leaders, you'd expect 8 but with tie as a possibilty there could be more. In each divsion 

WITH ranking AS (
	SELECT division, team_id, points_against, 
			RANK() OVER (PARTITION BY division ORDER BY points_against) AS pa_rank
	FROM season_copy
) 

SELECT division, team_id, points_against 
FROM ranking
WHERE pa_rank = 1
ORDER BY division, team_id;

-- We are returning a table by team in each conference filtered on wins. I'd expect less than 20 results as all teams can't get to 10 wins. 

SELECT conference, COUNT(*) AS teams, ROUND(SUM(points_for) * 1.0 / (SUM(wins) + SUM(losses) + SUM(ties)), 1) AS points_per_game
FROM season_copy
WHERE wins >= 10 
GROUP BY conference 
ORDER BY conference;