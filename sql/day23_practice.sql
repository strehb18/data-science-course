-- Which team scored the most points in each division? If teams tie for the most, show them all. 

WITH rankings AS (
	SELECT division, team_id, points_for, 
			RANK() OVER (PARTITION BY division ORDER BY points_for DESC) AS pf_rank
	FROM season_copy
) 

SELECT division, team_id, points_for
FROM rankings
WHERE pf_rank = 1 
ORDER BY division, team_id; 