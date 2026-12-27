create database SUPERSTORE;
USE SUPERSTORE;
select * from 	SUPERSTORE
LIMIT 10;
-- SELECT COUNT(*)
-- FROM SUPERSTORE

SELECT
    MIN(`Row ID`) AS first_id,
    MAX(`Row ID`) AS last_id,
    COUNT(DISTINCT `Row ID`) AS unique_ids
FROM SUPERSTORE;

SET SESSION cte_max_recursion_depth = 10000;

WITH RECURSIVE all_ids AS (
    SELECT 1 AS id
    UNION ALL
    SELECT id + 1
    FROM all_ids
    WHERE id < 9994
)
SELECT all_ids.id AS missing_row_id
FROM all_ids
LEFT JOIN SUPERSTORE AS s
    ON all_ids.id = s.`Row ID`
WHERE s.`Row ID` IS NULL;

INSERT INTO SUPERSTORE
SELECT t.*
FROM SUPERSTORE.superstore_temp t
LEFT JOIN SUPERSTORE b
    ON t.`Row ID` = b.`Row ID`
WHERE b.`Row ID` IS NULL;

SELECT COUNT(*)
FROM SUPERSTORE;


SELECT COUNT(*) FROM SUPERSTORE;

SELECT COUNT(*) FROM superstore_temp;
DESCRIBE SUPERSTORE;

SELECT COUNT(*) as total_records
from SUPERSTORE;

-- SELECT 
-- SUM(Sales) as Total_sales,
-- SUM(Profit) as Total_profit
-- from SUPERSTORE;

-- Which product category generates the highest sales and profit?

SELECT Category,
SUM(Sales) as totalsales,
SUM(Profit) as totalprofit
from SUPERSTORE
GROUP BY Category
ORDER BY totalsales DESC;

-- Which region generates the highest sales?-- 

SELECT Region,
SUM(Sales) as totalSales,
Sum(Profit) as totalprofit
from SUPERSTORE 
GROUP BY Region
ORDER BY totalSales DESC;

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS Order_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM SUPERSTORE
GROUP BY Order_Year
ORDER BY Total_Sales DESC;

-- Which product categories generate more than 500,000 in sales?

SELECT Category,
SUM(Sales) as totalsale,
SUM(Profit) as totalprofit
from SUPERSTORE 
GROUP BY Category
having SUM(Sales)> 50000
order by totalsale DESC;

-- Which sub-categories contribute the highest profit?-- 

SELECT 
`Sub-Category`,
SUM(Sales) as totalsales,
SUM(Profit) as totalprofit
from SUPERSTORE
group by `Sub-Category`
order by totalprofit DESC;

SELECT DISTINCT `Sub-Category`
FROM SUPERSTORE
LIMIT 15;

-- How much sales and profit did the West region generate for each category?
SELECT Category,
SUM(Sales) as totalsale,
SUM(Profit) as totalprofit
from SUPERSTORE
where Region = 'West'
GROUP BY Category
order by totalsale desc;

-- In the West region, which categories generated more than 100,000 in sales?
SELECT Category,
SUM(Sales) as totalsale,
SUM(Profit) as totalprofit
from SUPERSTORE
WHERE Region = 'West'
group by Category
having totalsale > 100000
order by totalsale desc;

-- Who are the 10 highest-value customers based on total sales?

select `Customer Name`,
sum(Sales) as totalsale
from SUPERSTORE
GROUP BY  `Customer Name`
ORDER BY totalsale DESC
LIMIT 10;

-- Can we classify each order as High, Medium or Low value?
SELECT
    `Order ID`,
    Sales,
    CASE
        WHEN Sales >= 1000 THEN 'High Value'
        WHEN Sales >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Sales_Category
FROM SUPERSTORE
LIMIT 20;
