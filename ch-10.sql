-- CTEs [Common Table Expressions]

WITH cte_table AS
(
select * from dim_product
WHERE unit_price > (select avg(unit_price) from dim_product)
),
cte_table_2 AS
(
select * from cte_table
-- where product_name = "Figure Method";
where product_name IN ("Figure Method", "Huge Change", "Film Finally")
)

select * from cte_table_2 
where product_name = "Figure Method";




