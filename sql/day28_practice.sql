-- For each NFL division, find the team or teams with the second-highest win total. 

WITH rankings AS ( 
	SELECT t.division, t.team_name, s.wins, 
		DENSE_RANK() OVER (PARTITION BY t.division ORDER BY s.wins DESC) AS div_rank_wins
	FROM teams t 
	JOIN standings s ON t.team_id = s.team_id
	)

SELECT division, team_name, wins
FROM rankings 
WHERE div_rank_wins = 2 
ORDER BY division, team_name;



