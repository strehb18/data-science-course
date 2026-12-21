SELECT * FROM shop_orders_raw;

DROP TABLE IF EXISTS shop_orders; 

CREATE TABLE shop_orders AS 

WITH cleaned AS (
SELECT order_no, CASE 
		WHEN order_date LIKE '__/__/____' THEN SUBSTR(order_date, 7, 4) || '-' || SUBSTR(order_date, 1, 2) || '-' || SUBSTR(order_date, 4, 2)
		ELSE order_date
		END AS order_date, 
		CASE  
			WHEN UPPER(TRIM(team)) = 'JAC' THEN 'JAX'
			ELSE UPPER(TRIM(team)) 
			END AS team_id, 
		LOWER(TRIM(item))AS item,
		CAST(REPLACE(REPLACE(TRIM(amount), '$', ''), ',', '') AS REAL) AS amount 		
FROM shop_orders_raw
) 

SELECT DISTINCT order_no, order_date, team_id, item, amount
FROM cleaned; 

SELECT COUNT(*) AS orders, ROUND(SUM(amount), 2) AS total_sales
FROM shop_orders;

SELECT team_id 
FROM shop_orders 
EXCEPT 
SELECT team_id 
FROM teams;

SELECT strftime('%Y-%m', order_date) AS month, COUNT(*) AS orders, ROUND(SUM(amount), 2) AS total_sales  
FROM shop_orders
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month;

SELECT team_id, COUNT(*) AS orders, ROUND(SUM(amount), 2) AS total_sales
FROM shop_orders
GROUP BY team_id
HAVING SUM(amount) >= 400
ORDER BY total_sales DESC;

SELECT a.division, a.team_id AS team_a, b.team_id AS team_b, a.wins
FROM season_copy a 
JOIN season_copy b 
	ON a.division = b.division 
	AND a.team_id < b.team_id
WHERE a.wins = b.wins
ORDER BY a.division, team_a, team_b;

SELECT team_id
FROM pool_flat 
WHERE player = 'Ben'
EXCEPT 
SELECT team_id
FROM pool_flat
WHERE player <> 'Ben'
ORDER BY team_id;

WITH days_between AS (
	SELECT team_id, order_date, 
	LAG(order_date) OVER (PARTITION BY team_id ORDER BY order_date) AS last_order 
	FROM shop_orders	
)			

SELECT team_id, order_date, last_order, julianday(order_date) - julianday(last_order) AS days_since
FROM days_between
WHERE julianday(order_date) - julianday(last_order) > 21.0
ORDER BY days_since DESC; 

WITH ranking AS ( 
	SELECT conference, team_id, wins, 
			RANK() OVER (PARTITION BY conference ORDER BY wins DESC) AS win_rank
	FROM season_copy
) 

SELECT conference, team_id, wins, win_rank
FROM ranking
WHERE win_rank <= 2
ORDER BY conference, win_rank, team_id;
	