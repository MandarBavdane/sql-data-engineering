-- SUBQUERIES
-- 495.79 (mean)
SELECT * FROM dim_product;


SELECT AVG(unit_price) FROM dim_product;

-- 1)
SELECT
	*
FROM 
	dim_product
WHERE 
	-- unit_price > 495.79 (mean) ,-- instead
	unit_price > (SELECT AVG(unit_price) FROM dim_product);



-- 2)
SELECT 
	*
FROM 
(
	SELECT
    *
FROM
	dim_product
WHERE
	unit_price > (SELECT AVG(unit_price) FROM dim_product)
) AS subquery_table

WHERE 
	product_name = "Figure Method"



