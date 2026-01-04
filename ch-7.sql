-- CONDITIONALS 
-- CASE WHEN STATEMENT

-- Level 1
SELECT 
	*, 
    CASE
    when unit_price <= 100 then 'affordable'
    when unit_price <= 200 then 'budget_friendly'
    else 'expensive(but not for you!)'
    END as price_category
    
FROM 
	dim_product;
    

-- LEVEL -2 
SELECT 
	*, 
    CASE
    when unit_price <= 100 AND category='clothing' then 'affordable'
    when unit_price <= 200 AND category='clothing' then 'budget_friendly'
    when unit_price > 200 AND category='clothing' then 'expensive(but not for you!)'
    else CONCAT("not for ",category)
    END as price_category    
FROM 
	dim_product