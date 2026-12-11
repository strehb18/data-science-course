SELECT t.team_name, s.wins
FROM teams t
JOIN standings s ON t.team_id = s.team_id
WHERE s.wins > (SELECT AVG(wins) FROM standings)
ORDER BY s.wins DESC, t.team_name;

SELECT t.team_name, s.wins,
       ROUND(s.wins - (SELECT AVG(wins) FROM standings), 1) AS vs_avg
FROM teams t
JOIN standings s ON t.team_id = s.team_id
ORDER BY vs_avg DESC, t.team_name
LIMIT 5;

SELECT team_name
FROM teams
WHERE team_id IN (SELECT team_id FROM preseason_picks)
ORDER BY team_name;

SELECT AVG(total_wins) AS avg_div_wins,
       MAX(total_wins) AS best_div_wins
FROM (
    SELECT t.division, SUM(s.wins) AS total_wins
    FROM teams t
    JOIN standings s ON t.team_id = s.team_id
    GROUP BY t.division
) AS div_totals;

SELECT t.team_name, t.division, s.points_for
FROM teams t
JOIN standings s ON t.team_id = s.team_id
WHERE s.points_for > (
    SELECT AVG(s2.points_for)
    FROM teams t2
    JOIN standings s2 ON t2.team_id = s2.team_id
    WHERE t2.division = t.division      -- t comes from the OUTER query
)
ORDER BY t.division, s.points_for DESC;

SELECT AVG(total_wins) AS avg_div_wins,
       MAX(total_wins) AS best_div_wins
FROM (
    SELECT t.division, SUM(s.wins) AS total_wins
    FROM teams t
    JOIN standings s ON t.team_id = s.team_id
    GROUP BY t.division
) AS div_totals;

WITH div_avg AS (
    SELECT t.division, AVG(s.points_for) AS avg_pf
    FROM teams t
    JOIN standings s ON t.team_id = s.team_id
    GROUP BY t.division
)
SELECT t.team_name, t.division, s.points_for,
       ROUND(d.avg_pf, 1) AS div_avg_pf
FROM teams t
JOIN standings s ON t.team_id = s.team_id
JOIN div_avg d   ON t.division = d.division
WHERE s.points_for > d.avg_pf
ORDER BY t.division, s.points_for DESC;

SELECT t.team_name, s.points_against
FROM standings s
JOIN teams t ON s.team_id = t.team_id 
WHERE s.points_against < (SELECT AVG(points_against) FROM standings) 
ORDER BY s.points_against ASC;

SELECT t.team_name, s.wins
FROM standings s 
JOIN teams t ON s.team_id = t.team_id
WHERE t.division = 
	   (SELECT t.division 
		FROM standings s
		JOIN teams t ON s.team_id = t.team_id
		ORDER BY points_for DESC
		LIMIT 1
		)
ORDER BY s.wins DESC, t.team_name ASC;

SELECT t.team_name, s.wins, 
		(SELECT MAX(wins)
		FROM standings 
		) - s.wins AS games_back
FROM standings s 
JOIN teams t ON s.team_id = t.team_id
WHERE t.conference = 'NFC' 
ORDER BY games_back ASC, t.team_name ASC
LIMIT 5;	

SELECT t.team_name, s.clinched
FROM standings s 
JOIN teams t ON s.team_id = t.team_id  
WHERE s.clinched IS NOT NULL and s.team_id IN (SELECT team_id FROM preseason_picks)
ORDER BY t.team_name ASC;

WITH playoff AS (
	SELECT t.team_id, t.team_name, t.conference, s.points_for
	FROM standings s
	JOIN teams t ON s.team_id = t.team_id 
	WHERE s.clinched IS NOT NULL
	)
 
SELECT conference, COUNT(*) AS playoff_teams, ROUND(AVG(points_for), 1) AS avg_pf
FROM playoff
GROUP BY conference
ORDER BY conference;

WITH div_best AS (
	SELECT t.division, MAX(s.wins) AS most_wins 
	FROM standings s 
	JOIN teams t ON s.team_id = t.team_id
	GROUP BY t.division
	)
SELECT t.division, t.team_name, s.wins
FROM teams t
JOIN standings s ON t.team_id = s.team_id
JOIN div_best d ON t.division = d.division
WHERE s.wins = d.most_wins
ORDER BY t.division, t.team_name;

SELECT AVG(total_wins) FROM (SELECT t.division, SUM(s.wins) AS total_wins FROM teams t JOIN standings s ON t.team_id = s.team_id GROUP BY t.division) AS div_totals;
	
SELECT t.team_name FROM teams t JOIN standings s ON t.team_id = s.team_id WHERE s.wins = (SELECT MAX(wins) FROM standings);

SELECT t.team_name, s.points_for, (
		SELECT count(*) 
		FROM standings s2
		WHERE s2.points_for > (
			SELECT points_for
			FROM standings
			WHERE team_id = 'KC'
			)
		) AS total_teams
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
WHERE s.points_for > (
			SELECT points_for
			FROM standings 
			WHERE team_id = 'KC'
			)
ORDER BY s.points_for DESC;

SELECT count(*) AS teams_above
FROM standings s 
WHERE s.wins > (SELECT AVG(predicted_wins) FROM preseason_picks); 
			
WITH conf_avg AS (
	SELECT t.conference, AVG(s.points_against) AS avg_pa 
	FROM standings s 
	JOIN teams t ON s.team_id = t.team_id
	GROUP BY t.conference 
	)

SELECT t.team_name, t.conference, s.points_against
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
JOIN conf_avg c ON t.conference = c.conference 
WHERE s.clinched IS NULL AND s.points_against < c.avg_pa
ORDER BY s.points_against ASC;

WITH div_best AS (
	SELECT t.division, MAX(s.wins) AS most_wins
	FROM teams t 
	JOIN standings s ON t.team_id = s.team_id
	GROUP BY t.division
	)
	
SELECT COUNT(*) AS big_leader_divs
FROM div_best
WHERE most_wins >= 12;


WITH diffs AS (
	SELECT t.conference, (points_for - points_against) AS point_diff
	FROM teams t 
	JOIN standings s ON t.team_id = s.team_id
	)

SELECT conference, MAX(point_diff) AS best_diff, MIN(point_diff) AS worst_diff
FROM diffs 
GROUP BY conference
ORDER BY conference;

SELECT t.team_name, s.wins, (
							SELECT MAX(s2.wins) 
							FROM standings s2
							JOIN teams t2 ON s2.team_id = t2.team_id
							WHERE t2.division = t.division) - s.wins AS div_games_back 
FROM standings s 
JOIN teams t ON s.team_id = t.team_id 
WHERE t.division = 'NFC North' 
ORDER BY div_games_back ASC, t.team_name ASC; 
