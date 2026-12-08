SELECT team_id, wins
FROM standings
ORDER BY wins DESC
LIMIT 6;

SELECT team_id, wins, points_for
FROM standings
ORDER BY wins DESC, points_for DESC
LIMIT 6;

SELECT team_id, points_for - points_against AS diff
FROM standings
ORDER BY diff DESC
LIMIT 5;

SELECT team_id, wins, losses, ties, 
		ROUND((wins + .5 * ties) / (wins + losses + ties), 3) AS win_pct
FROM standings
ORDER BY win_pct DESC
LIMIT 5;

SELECT team_id, ROUND(points_for / 17.0, 1) AS ppg
FROM standings
ORDER BY ppg DESC
LIMIT 5; 

SELECT team_id, points_against
FROM standings
ORDER BY points_against
LIMIT 5; 

SELECT team_id, points_for
FROM standings
ORDER BY points_for DESC
LIMIT 5 OFFSET 5;

SELECT team_id, wins, points_for
FROM standings
WHERE clinched IS NULL
ORDER BY wins DESC, points_for DESC
LIMIT 3; 

SELECT team_id, points_for
FROM standings
ORDER BY points_for DESC
LIMIT 5;

SELECT team_id, points_against
FROM standings
ORDER BY points_against DESC
LIMIT 3; 

SELECT team_name
FROM teams
WHERE conference = 'NFC' 
ORDER BY team_name;

SELECT team_id, ROUND((wins + .5 * ties) / (wins + losses + ties), 3) AS win_pct
FROM standings
ORDER BY win_pct, team_id;

SELECT team_id, points_for - points_against AS diff, clinched
FROM standings
WHERE clinched IS NOT NULL
ORDER BY diff DESC; 

SELECT team_id, points_against
FROM standings
ORDER BY points_against
LIMIT 5 OFFSET 5;


SELECT team_id, wins, points_against
FROM standings
ORDER BY wins DESC, points_against 
LIMIT 3;

SELECT team_id, wins, losses, points_for 
FROM standings
WHERE wins < losses
ORDER BY points_for
LIMIT 5; 

SELECT team_id, ROUND(points_against / 17.0, 1) AS pa_per_game, clinched
FROM standings
WHERE clinched IS NOT NULL
ORDER BY points_against; 

SELECT team_id, wins, points_for
FROM standings
ORDER BY wins DESC, points_for DESC, team_id
LIMIT 5 OFFSET 10; 

SELECT team_name
FROM teams
WHERE team_name LIKE 'New%' 
ORDER BY team_name DESC; 

SELECT team_id, clinched, 
		points_for - points_against AS diff,
		ROUND((points_for - points_against) / 17.0, 1) as diff_per_game
FROM standings
WHERE clinched IS NULL
ORDER BY diff DESC
LIMIT 3; 