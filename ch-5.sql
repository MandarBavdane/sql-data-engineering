-- DML COMMANDS

-- INSERT COMMAND (ALREADY DONE in ch-4_intro)

-- UPDATE COMMAND
-- select * from customers
UPDATE customers
SET cust_name = 'Mandar'
WHERE id = 101;

UPDATE customers
SET cust_name = 'Sanju'
WHERE cust_email = 'bb';

UPDATE customers
SET cust_name = 'Rohit'
WHERE id = 301;




-- DELETE COMMAND
DELETE FROM customers
WHERE cust_email = 'aa';


SELECT * from customers
