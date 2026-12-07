SELECT team_id, points_against
FROM standings
WHERE points_against <= 340;

SELECT team_id, clinched, wins
FROM standings
WHERE clinched = 'division' AND wins < 12;

SELECT team_name, conference
FROM teams
WHERE conference = 'NFC' AND team_name LIKE 'New%'; 

SELECT team_id, wins 
from standings
WHERE team_id IN ('NE', 'NYJ', 'NYG', 'NO') AND wins > 5; 

SELECT team_id, clinched, points_for
FROM standings
WHERE clinched IS NULL AND points_for >= 450;

SELECT team_id, clinched, points_for, points_against
FROM standings
WHERE clinched IS NOT NULL AND (points_for - points_against) < 0;

SELECT team_id
FROM teams
WHERE team_id LIKE 'N_'; 

SELECT team_id, wins, losses, ties
from standings
WHERE wins = 9;

SELECT team_id, wins
FROM standings
WHERE wins BETWEEN 6 AND 8 AND clinched IS NOT NULL;

SELECT team_name
FROM teams
WHERE team_name LIKE 'C%';

SELECT team_id, points_for
FROM standings
WHERE points_for NOT BETWEEN 300 AND 480; 

SELECT team_id, wins, losses, clinched
FROM standings
WHERE clinched IS NULL AND wins > losses;

SELECT team_id, wins, points_for
FROM standings
WHERE clinched IS NULL AND (wins > 8 OR points_for > 450);