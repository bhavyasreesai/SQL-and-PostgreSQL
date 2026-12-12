--The company wants to find customers who have spent more than ₹5,000 in total.
--Calculate each customer's spending
WITH customer_spending AS ( 
  SELECT 
orders.customer_id ,
  SUM (order_items.quantity * order_items.unit_price) AS total_spent
  FROM orders
  JOIN order_items
  ON orders.order_id = order_items.order_id
  GROUP BY orders.customer_id
  )
SELECT * 
FROM customer_spending
  WHERE total_spent>5000;
