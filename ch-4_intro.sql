-- JOINS
-- CREATED TWO TABLES for explaination
CREATE TABLE orders
(
	o_id INT,
    cust_id INT,
    price INT
);
INSERT INTO orders
VALUES
(1, 101, 1000),
(2, 201, 1100),
(3, 501, 1200);



CREATE TABLE customers
(
	id INT,
    cust_name varchar(100),
    cust_email varchar(100)
);
INSERT INTO customers
VALUES
(101, 'love', 'aa'),
(201, 'm', 'bb'),
(301, 'b', 'cc');
