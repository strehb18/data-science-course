-- GROUP BY: 2 rows
SELECT t.conference, AVG(s.wins) AS avg_wins
FROM teams t
JOIN standings s ON s.team_id = t.team_id
GROUP BY t.conference;

-- Window: 32 rows, the league average beside every team
SELECT t.team_id, s.wins,
       AVG(s.wins) OVER () AS league_avg
FROM teams t
JOIN standings s ON s.team_id = t.team_id;

SELECT t.division, t.team_id, s.wins,
       AVG(s.wins) OVER (PARTITION BY t.division) AS div_avg,
       s.wins - AVG(s.wins) OVER (PARTITION BY t.division) AS vs_div
FROM teams t
JOIN standings s ON s.team_id = t.team_id
WHERE t.division = 'NFC North';

SELECT t.team_id, s.wins,
       ROW_NUMBER() OVER (ORDER BY s.wins DESC) AS row_num,
       RANK()       OVER (ORDER BY s.wins DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY s.wins DESC) AS dense_rnk
FROM teams t
JOIN standings s ON s.team_id = t.team_id
ORDER BY s.wins DESC;

WITH ranked AS (
    SELECT t.division, t.team_id, s.wins,
           RANK() OVER (PARTITION BY t.division ORDER BY s.wins DESC) AS div_rank
    FROM teams t
    JOIN standings s ON s.team_id = t.team_id
)
SELECT *
FROM ranked
WHERE div_rank = 1
ORDER BY division;

SELECT t.team_id, s.points_for, ROUND(AVG(s.points_for) OVER (), 1) AS league_avg_pf, ROUND(s. points_for - AVG(s.points_for) OVER (), 1) AS pf_vs_avg 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
ORDER BY pf_vs_avg DESC;

SELECT t.team_id, s.points_against, RANK () OVER (ORDER BY s.points_against ASC) AS def_rank
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
ORDER BY def_rank ASC
LIMIT 5;

SELECT t.team_id, t.conference, s.points_for, DENSE_RANK () OVER (PARTITION BY t.conference ORDER BY s.points_for DESC) AS conf_rank
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
ORDER BY t.conference, conf_rank;


WITH conf_wins AS (
		SELECT t.conference, t.team_id, s.wins, s.points_for - s.points_against AS point_diff, 
		ROW_NUMBER () OVER (PARTITION BY t.conference ORDER BY s.wins DESC, s.points_for - s.points_against DESC) AS conf_spot
		FROM teams t 
		JOIN standings s ON t.team_id = s.team_id )

SELECT c.conference, c.team_id, c.wins, c.point_diff, c.conf_spot
FROM conf_wins c
WHERE conf_spot <= 2
ORDER BY conference ASC, conf_spot ASC;

-- For the NFC West only: show team_id, wins, the next team's wins as next_wins (using LEAD), and wins minus next_wins as gap. Order the window and the output by wins highest first, then team_id.

SELECT t.team_id, s.wins, 
		LEAD(s.wins) OVER (ORDER BY s.wins DESC, t.team_id) AS next_wins,
		s.wins - LEAD(s.wins) OVER (ORDER BY s.wins DESC, t.team_id)  AS gap
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
WHERE t.division = 'NFC West'
ORDER BY s.wins DESC, t.team_id ASC;

-- Running total of wins in the AFC East, most wins first. Show team_id, wins, running_wins. Use the ROWS line

SELECT t.team_id, s.wins, 	
		SUM(s.wins) OVER (
			ORDER BY s.wins DESC
			ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW ) 
			AS running_wins 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
WHERE t.division = 'AFC East'
ORDER BY s.wins DESC;

WITH x AS (
    SELECT t.team_id, s.points_for,
           AVG(s.points_for) OVER (PARTITION BY t.division) AS div_avg
    FROM teams t
    JOIN standings s ON s.team_id = t.team_id
)
SELECT team_id FROM x WHERE points_for > div_avg;

--  For every team, show division, team_id, wins, the division's most wins as div_best, and games_back (div_best minus wins). Sort by division, then games_back.

SELECT t.division, t.team_id, s.wins, 
		MAX(s.wins) OVER (PARTITION BY t.division) AS div_best, 
		MAX(s.wins) OVER (PARTITION BY t.division) - s.wins AS games_back
FROM teams t
JOIN standings s ON t.team_id = s.team_id
ORDER BY t.division ASC, games_back ASC;

WITH ranks AS (
	SELECT t.team_id, s.points_for - s.points_against AS point_diff, 
			RANK () OVER (ORDER BY s.points_for - s.points_against DESC) AS diff_rank
	FROM teams t
	JOIN standings s ON t.team_id = s.team_id) 
	
SELECT team_id, point_diff, diff_rank
FROM ranks 
WHERE diff_rank <= 10
ORDER BY diff_rank ASC;

WITH ranks AS (
	SELECT t.conference, t.team_id, s.points_for, 
		ROW_NUMBER() OVER (PARTITION BY t.conference ORDER BY s.points_for DESC, t.team_id) AS pf_rank
	FROM teams t
	JOIN standings s ON t.team_id = s.team_id ) 

SELECT conference, team_id, points_for, pf_rank
FROM ranks
WHERE pf_rank <= 3
ORDER BY conference ASC, pf_rank ASC;

SELECT t.division, t.team_id, s.wins, 
		LAG(s.wins) OVER (PARTITION BY t.division ORDER BY s.wins DESC, t.team_id) - s.wins AS gap_above 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
ORDER BY gap_above DESC, t.team_id ASC
LIMIT 5;

SELECT t.team_id, s.points_for, 
		SUM(s.points_for) OVER (
			ORDER BY s.points_for DESC, t.team_id
			ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
			) AS running_pf, 
		ROUND(100.0 * SUM(s.points_for) OVER (
			ORDER BY s.points_for DESC, t.team_id
			ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
			/ SUM(s.points_for) OVER (), 1) AS running_pct 
FROM teams t
JOIN standings s ON t.team_id = s.team_id 
WHERE t.conference = 'NFC'
ORDER BY s.points_for DESC, t.team_id ASC; 
		
SELECT p.team_id, p.predicted_wins, s.wins, 
		s.wins - p.predicted_wins AS beat_by, 
		RANK() OVER (ORDER BY s.wins - p.predicted_wins DESC) AS surprise_rank 
FROM preseason_picks p 
JOIN standings s ON p.team_id = s.team_id
ORDER BY surprise_rank ASC, p.team_id ASC;
