CREATE TABLE customers_details (
  customer_id INTEGER PRIMARY KEY,
  customer_name VARCHAR(60),
  email VARCHAR(70) UNIQUE,
  city VARCHAR(30),
  phone VARCHAR(21),
  age INTEGER,
  created_at TIMESTAMP 
);

INSERT INTO customers_details
(customer_id, customer_name, email, city, phone, age, created_at)
VALUES
(1, 'Rahul','rahul@gmail.com', 'Chennai', '2476354826', 24, CURRENT_TIMESTAMP),
(2, 'Priya','priya@gmail.com', 'Bangalore', '9876543210', 22, CURRENT_TIMESTAMP),
(3, 'Arjun','arjun@gmail.com', 'Hyderabad', '9876543211', 28, CURRENT_TIMESTAMP),
(4, 'Sneha', 'sneha@gmail.com', 'Chennai', '9876543212', 25, CURRENT_TIMESTAMP),
(5, 'Karan', 'karan@gmail.com', 'Mumbai', '9876543213', 30, CURRENT_TIMESTAMP),
(6, 'Divya', 'divya@gmail.com', 'Bangalore', '9876543214', 23, CURRENT_TIMESTAMP),
(7, 'Aditya', 'aditya@gmail.com','Chennai', '9876543215', 27, CURRENT_TIMESTAMP),
(8, 'Meera', 'meera@gmail.com', 'Hyderabad', '9876543216', 26, CURRENT_TIMESTAMP),
(9, 'Varun', 'varun@gmail.com', 'Mumbai', '9876543217', 29, CURRENT_TIMESTAMP),
(10, 'Ananya', 'ananya@gmail.com', 'Chennai', '9876543218', 21, CURRENT_TIMESTAMP);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers_details(customer_id),
    order_date DATE NOT NULL,
    status VARCHAR(30)
);

INSERT INTO orders
(order_id, customer_id, order_date, status)
VALUES
(1001, 1, '2026-04-01', 'Completed'),
(1002, 2, '2026-04-02', 'Pending'),
(1003, 1, '2026-04-03', 'Completed'),
(1004, 3, '2026-04-04', 'Cancelled'),
(1005, 4, '2026-04-05', 'Completed'),
(1006, 5, '2026-04-06', 'Completed'),
(1007, 2, '2026-04-07', 'Completed'),
(1008, 6, '2026-04-08', 'Pending'),
(1009, 7, '2026-04-09', 'Completed'),
(1010, 8, '2026-04-10', 'Cancelled'),
(1011, 3, '2026-04-11', 'Completed'),
(1012, 9, '2026-04-12', 'Pending'),
(1013, 10, '2026-04-13', 'Completed'),
(1014, 1, '2026-04-14', 'Completed'),
(1015, 5, '2026-04-15', 'Pending');

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2),
    stock INTEGER
);

INSERT INTO products
(product_id, product_name, category, price, stock)
VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Mobile', 'Electronics', 25000, 35),
(103, 'Headphones', 'Electronics', 2000, 50),
(104, 'Keyboard', 'Electronics', 1500, 40),
(105, 'Mouse', 'Electronics', 800, 60),
(106, 'T-Shirt', 'Clothing', 700, 100),
(107, 'Jeans', 'Clothing', 1800, 70),
(108, 'Shoes', 'Clothing', 3000, 45),
(109, 'Watch', 'Accessories', 5000, 30),
(110, 'Backpack', 'Accessories', 2200, 25);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL
);

INSERT INTO order_items
(item_id, order_id, product_id, quantity, unit_price)
VALUES
(1,1001,101,1,55000),
(2,1001,103,2,2000),
(3,1002,102,1,25000),
(4,1003,106,3,700),
(5,1003,107,1,1800),
(6,1004,104,2,1500),
(7,1005,108,1,3000),
(8,1005,109,1,5000),
(9,1006,101,1,55000),
(10,1007,105,2,800),
(11,1007,106,2,700),
(12,1008,110,1,2200),
(13,1009,102,1,25000),
(14,1009,103,1,2000),
(15,1010,107,2,1800),
(16,1011,109,1,5000),
(17,1011,110,2,2200),
(18,1012,108,2,3000),
(19,1013,106,4,700),
(20,1013,105,1,800),
(21,1014,102,1,25000),
(22,1014,104,1,1500),
(23,1015,101,1,55000),
(24,1015,103,3,2000),
(25,1015,110,1,2200);
