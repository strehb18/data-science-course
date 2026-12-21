-- Day 19 setup: shop_orders_raw (16 rows)
-- MADE-UP orders from a fan shop, messy on purpose. Save as sql/day19_setup.sql.
-- Open this file in VS Code or DB Browser, not Excel.
DROP TABLE IF EXISTS shop_orders_raw;
CREATE TABLE shop_orders_raw (
    row_id      INTEGER PRIMARY KEY,
    order_no    INTEGER,
    order_date  TEXT,
    team        TEXT,
    item        TEXT,
    amount      TEXT
);

INSERT INTO shop_orders_raw VALUES
(1,  501, '2025-09-05', 'KC',   'jersey',  '$129.99'),
(2,  502, '09/09/2025', 'BUF',  'hat',     '$32.00'),
(3,  503, '2025-09-12', 'gb ',  'Jersey',  '$119.50'),
(4,  504, '2025-09-20', 'JAC',  'hoodie',  '$74.95'),
(5,  505, '2025-09-26', 'KC',   'hat',     '$28.00'),
(6,  506, '10/03/2025', 'GB',   'signed helmet', '$1,249.00'),
(7,  507, '2025-10-04', 'BUF',  'jersey ', '$134.99'),
(8,  508, '2025-10-11', 'JAX',  'hat',     '$30.00'),
(9,  509, '10/18/2025', ' KC',  'hoodie',  '$79.95'),
(10, 510, '2025-10-19', 'GB',   'hat',     '$31.50'),
(11, 511, '2025-10-25', 'BUF',  'HOODIE',  '$72.00'),
(12, 509, '2025-10-18', 'KC',   'hoodie',  '$79.95'),
(13, 512, '2025-11-01', 'GB',   'hoodie',  '$77.00'),
(14, 513, '11/08/2025', 'jac',  'signed helmet', '$1,085.50'),
(15, 514, '2025-11-15', 'KC',   'jersey',  '$124.99'),
(16, 515, '2025-11-28', 'BUF',  'hat',     '$27.50');

SELECT COUNT(*) FROM shop_orders_raw;  -- expect 16