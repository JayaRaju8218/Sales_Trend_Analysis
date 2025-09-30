CREATE DATABASE IF NOT EXISTS online_sales;
USE online_sales;

CREATE TABLE IF NOT EXISTS orders (
  order_id   INT PRIMARY KEY,
  order_date DATE NOT NULL,
  amount     DECIMAL(10,2),
  product_id INT
);

SELECT * FROM orders LIMIT 20;
CREATE INDEX idx_order_date ON orders(order_date);
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_year,
    SUM(IFNULL(amount, 0)) AS revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month_year;

SELECT month_year, revenue, order_volume
FROM (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month_year,
        SUM(IFNULL(amount,0))            AS revenue,
        COUNT(DISTINCT order_id)         AS order_volume
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
) AS t
ORDER BY revenue DESC
LIMIT 3;

WITH monthly AS (
  SELECT DATE_FORMAT(order_date,'%Y-%m') AS month_year,
         SUM(IFNULL(amount,0)) AS revenue,
         COUNT(DISTINCT order_id) AS order_volume
  FROM orders
  GROUP BY DATE_FORMAT(order_date,'%Y-%m')
)
SELECT month_year, revenue, order_volume, rnk
FROM (
  SELECT month_year, revenue, order_volume,
         RANK() OVER (ORDER BY revenue DESC) AS rnk
  FROM monthly
) x
WHERE rnk <= 3
ORDER BY rnk;