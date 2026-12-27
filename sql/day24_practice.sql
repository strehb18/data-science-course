-- For every team that won 12 or more games, how many times was it picked in the pool 

SELECT s.team_id, s.wins, count(p.team_id) AS times_picked 
FROM season_copy s
LEFT JOIN pool_flat p ON s.team_id = p.team_id 
WHERE s.wins >= 12
GROUP BY s.team_id, s.wins
ORDER BY times_picked DESC, s.team_id; 

