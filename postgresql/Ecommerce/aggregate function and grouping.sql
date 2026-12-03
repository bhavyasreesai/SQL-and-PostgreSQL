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

