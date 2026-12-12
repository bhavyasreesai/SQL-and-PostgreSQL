WITH customer_spending AS (
  SELECT 
      orders.customers



  --recursive CTE
WITH RECURSIVE countdown(val) AS (
SELECT 3 AS val
UNION 
SELECT val-1 FROM countdown WHERE val>1
)
SELECT * 
FROM countdown;
