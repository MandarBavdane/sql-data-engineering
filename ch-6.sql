-- TRANSFORMATIONS


-- Numeric Transformations
SELECT * FROM dim_product;
SELECT 
	unit_price,
	unit_price * 0.90 AS discounted_price,
    unit_price + 10 AS taxed_price,
    unit_price / 10 AS fractioned_price,
    ROUND(unit_price, 1) as rounded_price,
    unit_price * unit_price as multiply_price
FROM
	dim_product;
    
    
    
-- DATE Transformations
SELECT * FROM dim_date;
-- MODULE 1
SELECT 
	date, 
    now() AS 'current_timestamp',
    utc_date(),
    utc_time(),
    utc_timestamp()
FROM 
	dim_date;
    
    
-- MODULE 2
SELECT 
	date,
    YEAR(date),
    MONTH(date),
    DAY(date),
    WEEKDAY(date),
    DAYNAME(date),
    DATEDIFF(date(utc_timestamp()),date) AS total_days,
    ADDDATE(date,2), -- -> ADD the number of days to that date()
    SUBDATE(date, 2), -- -> Subtract the number of days from that date()
    CAST('2025-01-01' AS datetime) -- Type Casting
    
FROM 
	dim_date;
    
    
-- MODULE 3
SELECT 
	date,
    date_format(date, '%W %M %e %Y') AS converted_date
FROM 
	dim_date;




-- TYPECASTING
SELECT 
    customer_key,
    CAST(customer_key AS CHAR(100)) as customer_key_char,
    CAST(CAST(customer_key AS CHAR(100)) AS UNSIGNED) AS customer_key_int
FROM dim_customer
WHERE customer_key REGEXP '^[0-9]+$';


	 

-- STRING FUNCTIONS
-- SELECT  * FROM dim_customer;
SEleCT
-- *,  -- -> add the below columns after the above table
	CONCAT(first_name,' ', last_name) AS full_name,
    concat_ws(' ', first_name, last_name, country) as full_name_country,
	length(email) as email_size,
    lower(city) as lower_case,
    upper(city) as UPPER_CASE,
    substring(email, 1, 5) as sliced_emails,
    REPLACE(email, '@', '%'),
    LEFT(country, 3), -- slicing from left
    RIGHT(country, 3), -- slicing from right
    REVERSE(email),
    REVERSE(country),
    REPEAT(first_name, 3)
    
FROM 
	dim_customer;
    











