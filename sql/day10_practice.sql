SELECT COUNT(*) 
FROM preseason_picks;

SELECT teams.team_name, standings.wins
FROM standings
JOIN teams ON standings.team_id = teams.team_id
ORDER BY standings.wins DESC 
LIMIT 5;

SELECT t.team_name, s.wins, s.losses
FROM teams as t
JOIN standings AS S ON t.team_id = s.team_id
WHERE t.division = 'AFC North'
ORDER BY s.wins DESC;

SELECT t.division, SUM(s.wins) AS total_wins
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
GROUP BY t.division
HAVING SUM(s.wins) >= 36 
ORDER BY total_wins DESC, t.division ASC;

SELECT t.conference, COUNT(*) as teams, SUM(s.wins) AS total_wins, 
	   ROUND(AVG(s.points_for), 1) AS avg_pf
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
GROUP BY t.conference;

SELECT t.team_name, p.predicted_wins
FROM preseason_picks p
JOIN teams t ON p.team_id = t.team_id;

-- left join -- 
SELECT t.team_name, p.predicted_wins
FROM teams t 
LEFT JOIN preseason_picks p ON t.team_id = p.team_id;

SELECT t.team_name
FROM teams t 
LEFT JOIN preseason_picks p  ON p.team_id = t.team_id 
WHERE p.team_id IS NULL;

SELECT p.pick_id, p.team_id, p.predicted_wins
FROM preseason_picks p
LEFT JOIN teams t ON p.team_id = t.team_id
WHERE t.team_id IS NULL;

SELECT COUNT(*), COUNT(p.team_id)
FROM teams t
LEFT JOIN preseason_picks p ON t.team_id = p.team_id;

SELECT t.division, COUNT(p.pick_id) AS picks
FROM teams t
LEFT JOIN preseason_picks p ON t.team_id = p.team_id
GROUP BY t.division
ORDER BY picks DESC, t.division;

SELECT COUNT(DISTINCT t.division) 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
WHERE s.wins >= 12;

SELECT t.team_name, p.predicted_wins, s.wins, s.wins - p.predicted_wins AS miss 
FROM preseason_picks p 
JOIN teams t 		ON p.team_id = t.team_id 
JOIN standings s	ON t.team_id = s.team_id 
ORDER BY miss ASC;

-- your turn 

SELECT t.team_name, s.wins, s.losses
FROM standings s 
JOIN teams t ON s.team_id = t.team_id
WHERE t.division = 'NFC West' 
ORDER BY s.wins DESC, s.points_for DESC;

SELECT t.team_name, s.points_for - s.points_against AS point_diff 
FROM standings s
JOIN teams t ON s.team_id = t.team_id
WHERE s.clinched IS NOT NULL
ORDER BY s.points_for - s.points_against DESC
LIMIT 5;

SELECT SUM(s.wins) AS total_wins, t.division
FROM standings s 
JOIN teams t ON s.team_id = t.team_id 
GROUP BY t.division
ORDER BY total_wins DESC, t.division ASC; 

SELECT t.conference, ROUND(AVG(s.points_against), 1) as avg_pa
FROM standings s
JOIN teams t ON s.team_id = t.team_id
GROUP BY t.conference
ORDER BY avg_pa ASC;

SELECT t.conference, t.team_name 
FROM teams t
LEFT JOIN preseason_picks p ON t.team_id = p.team_id
WHERE p.predicted_wins IS NULL AND t.conference = 'AFC'
ORDER BY t.team_name ASC; 

SELECT t.team_name, p.predicted_wins, s.wins, s.wins - p.predicted_wins AS miss 
FROM standings s 
JOIN teams t ON s.team_id = t.team_id 
JOIN preseason_picks p ON s.team_id = p.team_id
WHERE (s.wins - p.predicted_wins) < 0
ORDER BY miss ASC;

SELECT * FROM teams, standings;

SELECT t.team_name 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id 
WHERE t.division = 'NFC South' 
ORDER BY s.wins DESC, s.points_for DESC 
LIMIT 1;

SELECT t.division, SUM(s.points_against) AS total_pa
FROM standings s
JOIN teams t ON s.team_id = t.team_id
GROUP BY t.division
HAVING SUM(s.points_against) > 1600 
ORDER BY total_pa DESC;

SELECT t.conference, count(*) AS wild_cards 
FROM standings s
JOIN teams t ON s.team_id = t.team_id
WHERE s.clinched = 'wild card'
GROUP BY t.conference;

SELECT t.conference, count(*) AS no_pick
FROM teams t
LEFT JOIN preseason_picks p ON t.team_id = p.team_id
WHERE p.team_id IS NULL
GROUP BY t.conference;

SELECT ROUND(AVG(s.wins - p.predicted_wins), 1) AS avg_miss 
FROM preseason_picks p 
JOIN standings s ON p.team_id = s.team_id; 

SELECT t.team_name, t.conference, s.wins 
FROM standings s 
JOIN teams t ON s.team_id = t.team_id
WHERE s.clinched = 'division' 
ORDER BY t.conference ASC, s.wins DESC, t.team_name ASC;

SELECT t.team_name, p.predicted_wins, s.wins, s.wins - p.predicted_wins AS miss 
FROM preseason_picks p 
JOIN teams t		ON p.team_id = t.team_id 
JOIN standings s	ON p.team_id = s.team_id
WHERE s.wins - p.predicted_wins > 0 
ORDER BY miss DESC;