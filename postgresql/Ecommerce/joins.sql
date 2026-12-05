--Display the order ID, customer name, and order status for all matching orders.
SELECT order_id,customer_name,status
FROM customers_details
INNER JOIN orders
ON customers_details.customer_id=orders.customer_id;
--Display the customer ID, customer name, and order ID for every customer who has placed an order.
SELECT customer_name,order_id
FROM customers_details
INNER JOIN orders
ON customers_details.customer_id=orders.customer_id;
--Display the customer name, order ID, product ID, and quantity for every purchased product.
SELECT orders.order_id,order_items.product_id,products.product_name,order_items.quantity
FROM orders
INNER JOIN order_items
ON orders.order_id=order_items.order_id
INNER JOIN products
ON order_items.product_id=products.product_id;
