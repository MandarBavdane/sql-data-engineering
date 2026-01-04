-- WINDOW FUNCTIONS

-- Level 1
-- select * from dim_product;
select 
	*, 
    SUM(unit_price) OVER (ORDER BY launch_date) -- Running Sum/Running Total
    -- AVG(unit_price) OVER (ORDER BY launch_date) -- Running Sum/Running Total   
	-- avg(unit_price)
from 
	dim_product;
    



-- Level 2 -> FRAMES
select 
	*,
    sum(unit_price) OVER (ORDER BY launch_date rows between unbounded preceding and current row)
from 
	dim_product;



select 
	*,
    sum(unit_price) OVER (ORDER BY launch_date rows between unbounded preceding and unbounded following)
from 
	dim_product;






-- RANKING ->  RANK, nth RANK, Row Number
-- 1)
select 
	unit_price,
    row_number() over (ORDER BY unit_price) as "row_number",
    rank() over (order by unit_price) as "rank",
    dense_rank() over (order by unit_price) as "dense rank"
from 
	dim_product;


-- 2) ranks by category eg 1-100 books, then 1-100 clothing and so on
select 
	unit_price,
    category,
    row_number() over (partition by category order by unit_price) as "row_number",
    rank() over (partition by category order by unit_price) as "rank",
    dense_rank() over (partition by category order by unit_price) as "dense rank"
from 
	dim_product;









