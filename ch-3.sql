-- FIRST SELECT
SELECT * FROM dim_customer;

-- LIMIT
SELECT 
	customer_id,
    email
FROM 
	dim_customer
LIMIT 15;



-- WHERE [CONDITION]
-- Level-1
SELECT 
	*
FROM
	dim_customer
WHERE
	(gender = "F");
 
 
-- Level-2 (AND - OR)
SELECT 
	*
FROM
	dim_customer
WHERE
	(gender = "F") AND ((country = "France") OR (join_date > "2022-01-01"));
    


-- LIKE
-- Level 1
SELECT 
	*
FROM
	dim_customer
WHERE
	first_name LIKE "T%"; -- % -> T anything
-- Level 2
SELECT 
	*
FROM
	dim_customer
WHERE
	first_name LIKE "T%y"; -- % -> T anything y
-- Level 3
SELECT 
	*
FROM
	dim_customer
WHERE
	first_name LIKE "T__f%y"; -- % -> T _ _ f anything y
    
    
-- SORTING
SELECT 
	* 
FROM 
	dim_product
ORDER BY -- default is "ascending order" 
	unit_price DESC;




-- I want to find top 3 expensive products of you catalog
SELECT 
	* 
FROM 
	dim_product
ORDER BY -- default is "ascending order" 
	unit_price DESC 
LIMIT 5;



-- ALIAS
SELECT 
	product_key, 
    product_id,
    product_name AS "productName", -- " " -> for adding space to name
    category
FROM 
	dim_product;



-- GROUPING
-- Level 1
SELECT
	category,
    avg(unit_price) AS "Average Price",
    sum(unit_price) AS total_price
FROM 
	dim_product
GROUP BY
	category;


-- Level 2 -- we use WHERE clause only with the cols which are already available in the table
-- therefore we cannot use WHERE clause instead we use pro version of it ie. HAVING
SELECT
	category,
    avg(unit_price) AS avg_price,
    sum(unit_price) AS total_price
FROM 
	dim_product
GROUP BY
	category
HAVING 
	avg_price > 500;
    
    

    
    
