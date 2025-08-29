CREATE DATABASE retail_sales_db

USE retail_sales_db;

SELECT * FROM retail_sales

describe retail_sales

Alter table retail_sales
change column OrderID orderid text;


# FOR KPI

SELECT SUM(Sales) AS Total_Sales
FROM retail_sales;

SELECT SUM(Profit) AS Total_Profit
FROM retail_sales;

SELECT COUNT(DISTINCT OrderID) AS Total_Orders
FROM retail_sales;


SELECT AVG(Discount) AS Avg_Discount
FROM retail_sales;


SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    AVG(Discount) AS Avg_Discount
FROM retail_sales;

# FOR CHARTS
 
SELECT 
    Category,
    SUM(Sales) AS Total_Sales
FROM retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

select Product,
sum(Sales) as Total_Sales
from retail_sales
group by product
order by Total_Sales desc
limit 10;

select date(OrderDate) as Order_Date,
sum(Sales) as Total_Sales
from retail_sales
group by date(OrderDate)
order by Order_Date;


select region,
sum(profit) as Total_Profit
from retail_sales
group by region
order by Total_Profit desc;

select paymentmode,
sum(Sales) as Total_Sales
from retail_sales
group by paymentmode
order by Total_Sales desc;

SELECT 
    Product,
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM retail_sales
GROUP BY Product, Category
ORDER BY Total_Sales DESC;

# FOR FILTERS 

SELECT *
FROM retail_sales
WHERE OrderDate BETWEEN '2023-01-01' AND '2023-12-31';

SELECT *
FROM retail_sales
WHERE Region = 'South';

SELECT *
FROM retail_sales
WHERE Category = 'Electronics';

SELECT *
FROM retail_sales
WHERE OrderDate BETWEEN '2023-01-01' AND '2023-12-31'
  AND Region = 'South'
  AND Category = 'Electronics';

























