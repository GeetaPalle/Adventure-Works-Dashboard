use adventure_works;
-- create  table  "sales"
create table  sales as
select * from factinternetsalesnew
union all
select * from factinternetsales;
select * from sales;
-- Lookup the productname from the Product sheet to Sales sheet.
SELECT 
    s.*,                              -- Select all columns from the sales table
    p.EnglishProductName AS ProductName  -- Add the product name from the product table
FROM 
    sales s             -- From the Sales table (aliased as s)
JOIN 
    products p                      -- Join with the Product table (aliased as p)
    ON s.ProductKey = p.ProductKey;   -- Match records using the ProductKey
    --  Lookup the Customerfullname from the Customer and Unit Price from Product sheet to Sales sheet.
    SELECT 
    s.*,                                             -- All columns from sales
    CONCAT(c.firstname, " " , c.middlename , " " , c.lastname) AS CustomerFullName,  -- Combine first and last name
    p.UnitPrice                                      -- Get the unit price of the product
FROM 
    Sales s                            -- Sales data
JOIN 
    Customer c ON s.CustomerKey = c.CustomerKey   -- Join on customer key
JOIN 
    Products p ON s.ProductKey = p.ProductKey; -- Join on product key
    -- Date Field
    select distinct date(orderdatekey) as date,
 year(orderdatekey) as year,
month(orderdatekey) as month_no,
monthname(orderdatekey) as "month name",
quarter(orderdatekey) as Quarter,
concat(year(orderdatekey)," - " ,monthname(orderdatekey)) as "year-month",
dayofweek(orderdatekey) as "weekday no",
dayname(orderdatekey) as "weekday name",
case
when quarter(orderdatekey)=1 then "fisical quarter 4"
when quarter(orderdatekey)=2 then "fisical quarter 1"
when quarter(orderdatekey)=3 then "fisical quarter 2"
when quarter(orderdatekey)=4 then "fisical quarter 3"
end as "fisical Quarter",

# fisical month
case 
when month(orderdatekey)= 1 then "fisical month 4"
when month(orderdatekey)= 2 then "fisical month 5"
when month(orderdatekey)= 3 then "fisical month 6"
when month(orderdatekey)= 4 then "fisical month 7"
when month(orderdatekey)= 5 then "fisical month 8"
when month(orderdatekey)= 6 then "fisical month 9"
when month(orderdatekey)= 7 then "fisical month 10"
when month(orderdatekey)= 8 then "fisical month 11"
when month(orderdatekey)= 9 then "fisical month 12"
when month(orderdatekey)= 10 then "fisical month 1"
when month(orderdatekey)= 11 then "fisical month 2"
when month(orderdatekey)= 12 then "fisical month 3"
end as "fisical month"
 from sales;
 -- #		sum of sales
 
 select round(sum((unitprice * orderquantity)-discountamount),2)as "sales amount" from sales;
 
 -- 5.Calculate the Productioncost uning the columns(unit cost ,order quantity)
SELECT 
  ProductKey,
    OrderQuantity,
    ProductStandardCost,
    (ProductStandardCost * OrderQuantity) AS ProductionCost
FROM 
  Sales;
  select * from sales;
  -- 6.Calculate the profit.
SELECT 
    ProductKey,
    OrderQuantity,
    SalesAmount,
    ProductStandardCost,
    (ProductStandardCost * OrderQuantity) AS ProductionCost,
    (SalesAmount - (ProductStandardCost * OrderQuantity)) AS Profit
FROM sales;
-- 7.Create a Pivot table for month and sales (provide the Year as filter to select a particular Year)

SELECT 
    MONTH(OrderDateKey) AS SalesMonth,
    SUM(SalesAmount) AS TotalSales
FROM 
    Sales
WHERE 
    YEAR(OrderDateKey) = 2013
GROUP BY 
    MONTH(OrderDateKey)
ORDER BY 
    SalesMonth;
    --  show yearwise Sales
    SELECT 
    YEAR(OrderDateKey) AS SalesYear,
    SUM(SalesAmount) AS TotalSales
FROM 
    Sales
GROUP BY 
    YEAR(OrderDateKey)
ORDER BY 
    SalesYear;
    -- monthwise sales
    SELECT 
    MONTH(OrderDateKey) AS SalesMonth,
    SUM(SalesAmount) AS TotalSales
FROM 
    Sales
GROUP BY 
    MONTH(OrderDateKey)
ORDER BY 
    SalesMonth;
    -- quarterwise sales
    SELECT 
    quarter(OrderDateKey) AS Salesquarter,
    SUM(SalesAmount) AS TotalSales
FROM 
    Sales
GROUP BY 
    quarter(OrderDateKey)
ORDER BY 
    SalesQuarter;
    -- top 10 customers
    SELECT 
    CONCAT(c.FirstName, ' ', c.MiddleName,' ',c.LastName) AS CustomerFullName,
    SUM(s.SalesAmount) AS TotalSales
FROM 
    Sales s
JOIN 
    Customer c ON s.Customerkey= c.Customerkey
GROUP BY 
    CustomerFullName
ORDER BY 
    TotalSales DESC
LIMIT 10;

    


    










