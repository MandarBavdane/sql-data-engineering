-- JOINS
-- INNER JOIN
SELECT 
	* 
FROM
	orders o  
INNER JOIN -- JOIN is default INNER JOIN
	customers c
    ON
		o.cust_id = c.id;
        
        
-- LEFT JOIN
SELECT 
	* 
FROM
	orders o -- -> LEFT TABLE
LEFT JOIN
	customers c  -- -> RIGHT TABLE
    ON
		o.cust_id = c.id;
        
        
-- RIGHT JOIN
SELECT 
	* 
FROM
	orders o -- -> LEFT TABLE
RIGHT JOIN
	customers c  -- -> RIGHT TABLE
    ON
		o.cust_id = c.id;
        
        
-- FULL JOIN
SELECT 
	* 
FROM
	orders o -- -> RIGHT TABLE
-- FULL OUTER JOIN not used in MySQL
JOIN
	customers c  -- -> LEFT TABLE
    ON
		o.cust_id = c.id;
        
        
        
        

-- UNIONS
-- LEFT JOIN
SELECT 
	* 
FROM
	orders o -- -> LEFT TABLE
LEFT JOIN
	customers c  -- -> RIGHT TABLE
    ON
		o.cust_id = c.id
        
UNION	
    
-- RIGHT JOIN
SELECT 
	* 
FROM
	orders o -- -> LEFT TABLE
RIGHT JOIN
	customers c  -- -> RIGHT TABLE
    ON
		o.cust_id = c.id;
        
        
        

