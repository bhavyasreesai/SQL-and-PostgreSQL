WITH customer_spending AS (
  SELECT 
      orders.customers



  --recursive CTE
WITH RECURSIVE countdown(val) AS (
SELECT 3 AS val --above UNION is innitial and NON-RECURSIVE
UNION 
SELECT val-1 FROM countdown WHERE val>1 --after UNION is RECURSIVE
)
SELECT * 
FROM countdown;
