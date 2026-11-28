DROP TABLE IF EXISTS Pizza_Sales;

CREATE TABLE Pizza_Sales
(pizza_id INTEGER PRIMARY KEY,
order_id INTEGER,
pizza_name_id TEXT, 
quantity INTEGER,
order_date DATE,
order_time TIME,
unit_price NUMERIC(10,2),
total_price NUMERIC(10,2),
pizza_size VARCHAR(10),
pizza_category VARCHAR(50),
pizza_ingredients TEXT,
pizza_name TEXT);

SELECT * FROM Pizza_Sales;

-- KPI:
-- 1. Total Revenue

SELECT SUM(Total_price) AS Total_Revenue FROM Pizza_Sales;

-- Total_Orders

SELECT COUNT(DISTINCT Order_id) AS Total_Orders FROM Pizza_Sales; 

-- Average Order Value

SELECT CAST(CAST(SUM(Total_price) AS DECIMAL(10,2))/
CAST(COUNT(DISTINCT Order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))AS Avg_Order_Value
FROM Pizza_Sales;

 -- Total Pizzas Sold

SELECT SUM(Quantity) AS Total_Pizza_Sold FROM Pizza_Sales;

-- Average Pizza Per Order

SELECT SUM(Quantity)/ COUNT(DISTINCT Order_id) AS Avg_Pizza_Per_Order FROM Pizza_Sales;
  


SELECT * FROM Pizza_Sales;
-- Analysis
-- 1.Monthly Trend for Total Revenue

SELECT TO_CHAR(Order_date, 'MONTH') AS Month, SUM(total_price) AS Total_Revenue
FROM Pizza_Sales
GROUP BY TO_CHAR(Order_date, 'MONTH')


-- 2.Daily Trend for Total Orders

SELECT TO_CHAR(Order_date, 'DAY') AS Day, COUNT(DISTINCT Order_id) AS Total_Orders
FROM Pizza_Sales
GROUP BY TO_CHAR(Order_date, 'DAY')


-- 3. Percentage of Sales by Pizza Category


SELECT Pizza_category, SUM(total_price) AS Total_Revenue,
CAST(SUM(Total_price)*100/(SELECT SUM(Total_price) FROM Pizza_Sales) AS DECIMAL(10,2)) AS PERCENTAGE
FROM Pizza_Sales
GROUP BY Pizza_Category;

-- 4. Percentage of Sales by Pizza Size

SELECT Pizza_size, SUM(total_price) AS Total_Revenue,
CAST(SUM(Total_price)*100/(SELECT SUM(Total_price) FROM Pizza_Sales) AS DECIMAL(10,2)) AS PERCENTAGE
FROM Pizza_Sales
GROUP BY Pizza_size;

-- 5. Total Pizza sold by Pizza Size and Category

SELECT Pizza_size, SUM(Quantity) AS Total_Pizza_Sold
FROM Pizza_Sales
GROUP BY Pizza_size;

SELECT Pizza_category, SUM(Quantity) AS Total_Pizza_Sold
FROM Pizza_Sales
GROUP BY Pizza_category;

-- 6.Revenue by Pizza name

SELECT Pizza_name, SUM(Total_price) AS Total_Revenue
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;



SELECT * FROM Pizza_Sales;
-- Top & Bottom Analysis
-- 1. Top Pizza by Revenue

SELECT Pizza_name, SUM(Total_price) AS Total_Revenue
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;

-- 2. Bottom Pizza by Revenue
SELECT Pizza_name, SUM(Total_price) AS Total_Revenue
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Revenue 
LIMIT 5;


-- 3. Top Pizzas by Orders

SELECT Pizza_name, COUNT(DISTINCT Order_id) AS Total_Orders
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Orders DESC
LIMIT 5;


-- 4. Bottom Pizzas by Orders

SELECT Pizza_name, COUNT(DISTINCT Order_id) AS Total_Orders
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Orders
LIMIT 5;


-- 5. Top Pizza by Quantity Sold

SELECT Pizza_name, SUM(Quantity) AS Total_Quantity_Sold
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Quantity_Sold DESC
LIMIT 5;


-- 6. Bottom Pizza by Quantity Sold

SELECT Pizza_name, SUM(Quantity) AS Total_Quantity_Sold
FROM Pizza_Sales
GROUP BY Pizza_name
ORDER BY Total_Quantity_Sold 
LIMIT 5;












   