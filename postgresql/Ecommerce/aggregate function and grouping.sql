--COUNT(*)
SELECT COUNT(*) FROM customers_details;--10
SELECT COUNT(*) FROM orders; --15
SELECT COUNT(*) FROM products;--10
SELECT COUNT(*) FROM order_items;--25
--COUNT(COLUMN NAME)
SELECT COUNT(phone) FROM customers_details;--10
SELECT COUNT( product_name) FROM products; --10
--both have same value here, but if the record is null  then the value will change

--COUNT(DISTINCT column_name)
--GIVES UNIQUE AND NOT NULL VALUES
SELECT COUNT(DISTINCT city) FROM customers_details;--6

SELECT DISTINCT city 
FROM customers_details
ORDER BY city ;

SELECT DISTINCT city 
FROM customers_details
ORDER BY city DESC;

SELECT COUNT(* ) FROM orders WHERE status ='Completed';
SELECT COUNT(*) FROM products WHERE category = 'Electronics';
SELECT COUNT(DISTINCT category ) FROM products;


SELECT COUNT(*) FROM customers_details WHERE phone IS NULL;
SELECT COUNT(DISTINCT city) FROM customers_details WHERE age >22;
SELECT COUNT(*) FROM customers_details WHERE age BETWEEN 20 AND 30;
SELECT COUNT(*) FROM customers_details WHERE city='Chennai' AND age>25;
SELECT COUNT(*) FROM customers_details WHERE age>25;


--count() + group by
SELECT city, COUNT(*)
FROM customers_details
GROUP BY city;

SELECT category , COUNT(*)
FROM products
GROUP BY category;

SELECT status , COUNT(*)
FROM orders
GROUP BY status;

SELECT age, COUNT(*)
FROM customers_details 
GROUP BY AGE;

SELECT customer_id ,COUNT(*)
FROM orders
GROUP BY customer_id;

--Find the number of orders placed by each customer. Display only customers who placed more than 1 order.
SELECT customer_id , COUNT(*)
FROM orders
GROUP BY customer_id 
HAVING COUNT(*) >1;

--Find the number of orders for each status, sorted from highest count to lowest count.
SELECT status, COUNT(*)
FROM orders
GROUP BY status
ORDER BY COUNT(*) DESC;
--Find the number of products in each category where the product price is greater than ₹2,000.
SELECT category , COUNT(*)
FROM products
WHERE price >2000
GROUP BY category;

--Find the number of customers in each city whose age is greater than 22.
SELECT city,COUNT(*)
FROM customers_details
WHERE age>22
GROUP BY city;
--Find the number of products in each category with price greater than ₹1,000. Display only categories having more than 2 such products.
SELECT category , COUNT(*)
FROM products 
WHERE price>1000 
GROUP BY category
HAVING COUNT(*)>2;
--Find the number of orders placed by each customer. Display only customers with more than 1 order. Sort by order count in descending order.
SELECT customer_id , COUNT(*)
FROM orders
GROUP BY customer_id 
HAVING COUNT(*)>1
ORDER BY COUNT(*) DESC;
--Find the number of products in each category where stock is less than 50. Display only categories having at least 2 such products.
SELECT category , COUNT(*)
FROM products 
WHERE stock <50
GROUP BY category 
HAVING COUNT(*)>=2;
--
--SUM()
--
--Find the total price of all products.
SELECT SUM(price) 
FROM products;
--Find the total price of Electronics products only.
select sum(price)
from products
WHERE category = 'Electronics';
--Find the total stock available across all products.
SELECT SUM(stock)
FROM products
;
--Find the total price of products in each category.
SELECT category, SUM(price)
FROM products
GROUP BY category;
--Find the total order amount for order ID 1001 using quantity * unit_price.
SELECT SUM(quantity*unit_price) AS total 
FROM order_items
WHERE order_id=1001;
