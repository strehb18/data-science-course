--  In each division, how many more points did the highest-scoring team score than the second-highest?
WITH rankings AS ( 
	SELECT t.division, t.team_name, s.points_for, 
		s.points_for - LEAD (s.points_for) OVER (PARTITION BY t.division ORDER BY s.points_for DESC) AS ahead_by,
		ROW_NUMBER() OVER (PARTITION BY t.division ORDER BY s.points_for DESC, s.wins DESC) AS div_rank_pf 
	FROM teams t
	JOIN standings s ON t.team_id = s.team_id
) 

SELECT division, team_name,  points_for, ahead_by
FROM rankings
WHERE div_rank_pf = 1 
ORDER BY ahead_by DESC;



