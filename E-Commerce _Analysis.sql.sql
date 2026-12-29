create database superstore;
use superstore;
select *from cleaned_superstore;

-- 1. Find NULL values
SELECT *FROM cleaned_superstore
WHERE Sales IS NULL;

-- 2. Find distinct categories
SELECT DISTINCT Category
FROM cleaned_superstore;

-- 3. Total sales
Select sum(Sales) as Total_sales
from cleaned_superstore;

-- 4. Total profit
SELECT SUM(profit) AS Total_profit
FROM cleaned_superstore;

-- 5. Average Sales
SELECT AVG(Sales) AS Average_Sales
FROM cleaned_superstore;

-- 6. Maximum Sales
SELECT MAX(Sales) AS Highest_Sales
FROM cleaned_superstore;

-- 7. Minimum Sales
SELECT MIN(Sales) AS Lowest_Sales
FROM cleaned_superstore;

-- 8. Total Quantity
SELECT SUM(Quantity) AS Total_Quantity
FROM cleaned_superstore;

-- 9. Average Quantity
SELECT AVG(Quantity) AS Average_Quantity
FROM cleaned_superstore;

-- 10. Standard Deviation
SELECT STDDEV(Sales) AS Sales_Deviation
FROM cleaned_superstore;

-- 11. Category-wise sales
Select Category,sum(Sales) as Total_sales
from cleaned_superstore
Group by Category
Order by Total_sales DESC;

-- 12. Category-wise profit
SELECT Category,SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 13. Category-wise Average Sales
SELECT Category, AVG(Sales) AS Average_Sales
FROM cleaned_superstore
GROUP BY Category;

-- 14. Category-wise Quantity
SELECT Category, SUM(Quantity) AS Total_Quantity
FROM cleaned_superstore
GROUP BY Category;

-- 15. Region-wise profit
Select Region,sum(Profit) as Total_profit
from cleaned_superstore
group by Region;

-- 16. Region-wise Sales
SELECT Region, SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY Region;

-- 17. Categories with sales above 10000
SELECT Category, SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY Category
HAVING SUM(Sales) > 10000;

-- 18. Regions with average sales above 500
SELECT Region, AVG(Sales) AS Average_Sales
FROM cleaned_superstore
GROUP BY Region
HAVING AVG(Sales) > 5000;

-- 19. Regions with positive total profit
SELECT Region, SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Region
HAVING SUM(Profit) > 0;

-- 20. Highest sales first
SELECT *FROM cleaned_superstore
ORDER BY Sales DESC;

-- 21. Lowest sales first
SELECT *FROM cleaned_superstore
ORDER BY Sales ASC;

-- 22. Top 10 cities by sales
Select City,sum(Sales) as Total_sales
from cleaned_superstore
group by City
Order by Total_sales DESC
limit 10;

-- 23. Bottom 5 cities by sales
SELECT City, SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY City
ORDER BY Total_Sales ASC
LIMIT 5;

-- 24. Top 5 profitable cities
SELECT City, SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY City
ORDER BY Total_Profit DESC
LIMIT 5;

-- 25. Loss making sub-category
SELECT`Sub-Category`,SUM(Profit) AS Total_profit
FROM cleaned_superstore
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY Total_profit ASC;




