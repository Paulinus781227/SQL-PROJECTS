-- Create DB
CREATE DATABASE 

-- Activate DB
USE PaulyOperationDB

SELECT * FROM [dbo].[employees_data]
SELECT * FROM [dbo].[Operation_data (1)]
SELECT * FROM [dbo].[Products_data]
SELECT * FROM [dbo].[supplier_data]

-- Q1 Average lead time
SELECT AVG(Lead_Time) as 'AVG Lead Time'
FROM [Operation_data (1)]

--Average production time
SELECT AVG(Production_Time) as 'Avg Production Time'
FROM [Operation_data (1)]

-- Q3 Number of employees
SELECT DISTINCT COUNT(Employee_ID) as 'Total Employees'
FROM employees_data

-- Q4 Number of suppliers
SELECT DISTINCT COUNT(Supplier_ID) as 'Total Supplier'
FROM supplier_data

-- Q5 Total quantity in stock
SELECT SUM(Quantity_in_Stock) as 'Total Qty in stock'
FROM [Operation_data (1)]

-- Q6 Total downtime duration
SELECT SUM(Downtime_Duration) as 'Total Downtime'
FROM [Operation_data (1)]

-- Q7 Total quantity in stock
SELECT SUM(Quantity_in_Stock) as 'Total Qty in stock'
FROM [Operation_data (1)]

-- Q8 Total production quantity
SELECT SUM(Production_Quantity) as 'Total Prod Qty'
FROM [Operation_data (1)]

-- Q9 Number of operations in each unique maintenance type
SELECT COUNT(Operations_ID) as 'Total Operations',Maintenance_Type
FROM [Operation_data (1)]
Group by Maintenance_Type

SELECT * FROM [dbo].[Operation_data (1)]
-- Q10 Number of operations in each downtime reason
SELECT COUNT(Operations_ID) as 'Total Operations', Downtime_Reason
FROM [Operation_data (1)]
Group by Downtime_Reason

-- Q11 Product by qty in stock (to get the inventory level of each product)
SELECT SUM(Quantity_in_Stock) as 'Total Product', Product_ID
FROM [Operation_data (1)]
Group by Product_ID
Order by SUM(Quantity_in_Stock) DESC

-- Q12 Average employees performance (employees rating) by month
SELECT AVG(Employee_Rating) as AVGRating, Datename(Month, Production_Date) as PerMonth
FROM [Operation_data (1)]
Group by Datename(Month, Production_Date) 
Order by AVG(Employee_Rating) DESC

-- Q13 Average downtime (Downtime duration) by month
SELECT AVG(Downtime_Duration) as AvgDowntime, Datename(Month, Production_Date) as Permonth
FROM [Operation_data (1)]
Group by Datename(Month, Production_Date)
Order by AVG(Downtime_Duration) DESC

SELECT * FROM [dbo].[employees_data]
SELECT * FROM [dbo].[Operation_data (1)]
SELECT * FROM [dbo].[Products_data]
SELECT * FROM [dbo].[supplier_data]

-- Q14 Average lead time by month
SELECT AVG(Lead_Time) as AvgLeadtime, Datename(Month, Production_Date) as Permonth
FROM [Operation_data (1)]
Group by Datename(Month, Production_Date) 
Order by AVG(Lead_Time) DESC

-- Q15 Total production quantity by month
SELECT SUM(Production_Quantity) as TotalQty, Datename(Month, Production_Date) as Permonth
FROM [Operation_data (1)]
Group by  Datename(Month, Production_Date)
Order by  SUM(Production_Quantity) DESC

-- Q16 Quality metrics by each products
SELECT COUNT(Quality_Metrics) as QlityMetrics, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID = P.Product_ID
Group by P.Product_ID, Product_Name
Order by COUNT(Quality_Metrics) DESC

-- Q17 Quantity in stock by product
SELECT SUM(Quantity_in_Stock) as QtyStock, Product_ID
FROM [Operation_data (1)]
Group by  Product_ID
Order by SUM(Quantity_in_Stock) DESC

-- Q18 Top in stock product and least in stock product
SELECT Sum(Quantity_in_Stock) as Qtystock, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID = P.Product_ID
Group by P.Product_ID, Product_Name
Order by Sum(Quantity_in_Stock)DESC 

-- Q19 Product with the top average production time
SELECT AVG(Production_Time) as ProdTime, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID = P.Product_ID
Group by P.Product_ID, Product_Name
Order by AVG(Production_Time)DESC

-- Q20 Product with the least average production time
SELECT AVG(Production_Time) as ProdTime, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID = P.Product_ID
Group by P.Product_ID, Product_Name
Order by AVG(Production_Time)

-- Q21 Most produced product and the least produced product
SELECT SUM(Production_Quantity) as ProdQty, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID = P.Product_ID
Group by P.Product_ID, Product_Name
Order by SUM(Production_Quantity)DESC

-- Q22 Show each quality metrics by month
SELECT Count(Quality_Metrics) as QualityMetrics, Datename(Month, Production_Date) as Months 
FROM [Operation_data (1)]
Group by Datename(Month, Production_Date)
Order by Count(Quality_Metrics)DESC

-- Q23 Most produced and sold employee (pro qty and qty sold)
SELECT SUM(Production_Quantity) as ProdQty, Employee_Name
FROM [Operation_data (1)] O
INNER JOIN employees_data E
ON O.Employee_ID = E.Employee_ID
Group  by Employee_Name
Order by SUM(Production_Quantity)DESC

-- Q23 Most produced and sold employee (pro qty and qty sold)
SELECT SUM(Quantity_Sold) as QtySold, Employee_Name
FROM [Operation_data (1)] O
INNER JOIN employees_data E
ON O.Employee_ID = E.Employee_ID
Group  by Employee_Name
Order by SUM(Quantity_Sold)DESC

-- Q24 Number of employees by each rating
SELECT Sum(Employee_ID) as Totalemployee, Employee_Rating
FROM [Operation_data (1)]
Group by  Employee_Rating
Order by  Sum(Employee_ID)DESC

-- Q25 Most performing employee (sum of rating)
SELECT SUM(Employee_Rating) as TotalRating, E.Employee_ID, Employee_Name
FROM [Operation_data (1)] O
INNER JOIN employees_data E
ON O.Employee_ID = E.Employee_ID
Group by  E.Employee_ID, Employee_Name
Order by  SUM(Employee_Rating)DESC

SELECT * FROM [dbo].[employees_data]
SELECT * FROM [dbo].[Operation_data (1)]
SELECT * FROM [dbo].[Products_data]
SELECT * FROM [dbo].[supplier_data]

-- Q26 Least performing employee 
SELECT SUM(Employee_Rating) as TotalRating, E.Employee_ID, Employee_Name
FROM [Operation_data (1)] O
INNER JOIN employees_data E
ON O.Employee_ID = E.Employee_ID
Group by  E.Employee_ID, Employee_Name
Order by  SUM(Employee_Rating)

-- Q27 Most Active employee
SELECT SUM(Production_Time) as TotalTime, E.Employee_ID, Employee_Name
FROM [Operation_data (1)] O
INNER JOIN employees_data E
ON O.Employee_ID = E.Employee_ID
Group by  E.Employee_ID, Employee_Name
Order by SUM(Production_Time)DESC

-- Q28 Avg lead time by suppliers
SELECT AVG(Lead_Time) as AVGLeadTime, S.Supplier_ID, Supplier_Name
FROM [Operation_data (1)] O
INNER JOIN supplier_data S
ON O.Supplier_ID = S.Supplier_ID
Group by S.Supplier_ID, Supplier_Name
Order by AVG(Lead_Time)

-- Q29 Avg lead time by product name
SELECT AVG(Lead_Time) as AVGLeadTime, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID  = P.Product_ID
Group by  P.Product_ID, Product_Name
Order by AVG(Lead_Time)

-- Q30 Downtime events by month
SELECT SUM(Downtime_Events) as DowntimeEvents, Datename(Month, Production_Date) as Months
FROM [Operation_data (1)]
Group by Datename(Month, Production_Date)
Order by SUM(Downtime_Events)DESC

-- Q31 Downtime events by product
SELECT SUM(Downtime_Events) as DowntimeEvents, P.Product_ID, Product_Name
FROM [Operation_data (1)] O
INNER JOIN Products_data P
ON O.Product_ID =P.Product_ID
Group by P.Product_ID, Product_Name
Order by SUM(Downtime_Events)DESC

