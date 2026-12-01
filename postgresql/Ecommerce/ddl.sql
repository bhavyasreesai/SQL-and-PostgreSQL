CREATE TABLE customers(
customer_id INTEGER ,
customer_name VARCHAR(100),
email VARCHAR(150),
city VARCHAR(50)
);

ALTER TABLE customers ADD COLUMN phone VARCHAR(15);

ALTER TABLE customers 
ADD COLUMN dob DATE, 
ADD COLUMN created_at TIMESTAMP  DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE customers 
RENAME COLUMN dob TO date_of_birth;

ALTER TABLE customers 
ALTER COLUMN city SET DEFAULT 'chennai';

ALTER TABLE customers 
ALTER COLUMN city DROP DEFAULT;

ALTER TABLE customers 
DROP COLUMN date_of_birth;

ALTER TABLE customers 
RENAME TO customers_details;

ALTER TABLE customers_details 
ADD COLUMN age INTEGER;

ALTER TABLE customers_details 
ALTER COLUMN email SET NOT NULL;

ALTER TABLE customers_details 
ALTER COLUMN email DROP NOT NULL;
--unique
ALTER TABLE customers_details 
ADD CONSTRAINT email_unique 
UNIQUE(email);
--check
ALTER TABLE customers_details
ADD CONSTRAINT name_check
CHECK (LENGTH(customer_name)>=2);
--primary key
ALTER TABLE customers_details
ADD CONSTRAINT PK
PRIMARY KEY (customer_id);














