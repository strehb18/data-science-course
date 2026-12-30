-- counting only some of the rows in each group
-- For each division, how many teams had a winning record (more wins than losses), and what was the average number of points allowed across all the teams in the division?

SELECT t.division, SUM(CASE WHEN s.wins > s.losses THEN 1 ELSE 0 END) AS winning_teams, ROUND(AVG(s.points_against), 1) AS avg_allowed 
FROM teams t 
JOIN standings s ON t.team_id = s.team_id
GROUP BY t.division 
ORDER BY winning_teams DESC, avg_allowed; 