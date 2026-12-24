SELECT team_id
FROM season_copy
WHERE wins > 11 
EXCEPT 
SELECT team_id 
FROM pool_flat
ORDER BY team_id;

SELECT player, SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) AS wins, SUM(CASE WHEN result = 'L' THEN 1 ELSE 0 END) AS losses, SUM(CASE WHEN result IS NULL THEN 1 ELSE 0 END) AS not_graded
FROM pool_flat
GROUP BY player 
ORDER BY wins DESC, losses, player;
