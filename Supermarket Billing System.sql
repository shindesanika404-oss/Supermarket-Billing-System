create database supermarket_billing;
use supermarket_billing;
create table customers(
CustomerID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(50),
Phone varchar(50),
RegistrationDate date
);

insert into Customers values
(1, 'Sunil', 'Sharma', 'sunil.sharma@gmail.com', '9982087654', '2024-10-14'),
(2, 'Pramod', 'Gupta', 'pramod.gupta@gmail.com', '8192374650', '2024-11-10'),
(3, 'Riya', 'Singh', 'riya.singh@gmail.com', '9943278756', '2024-11-25'),
(4, 'Rohit', 'Verma', 'rohit.verma@gmail.com', '9001112233', '2024-12-5'),
(5, 'Sanya', 'Khan', 'sanya.khan@gmail.com', '9002223344', '2024-12-20');


delete from Customers;

update Customers
set RegistrationDate ='2024-12-26'
where CustomerID=6;

desc Customers;

select * from Customers;

-- Products table
create table Products(
ProductID int primary key,
ProductName varchar(50),
Category varchar(50),
Price decimal(10,2),
StockQuantity int
);

insert into Products values
(1, 'Wheat Flour', 'Groceries', '45', '120'),
(2, 'Basmati Rice', 'Groceries', '120', '80'),
(3, 'Toor Dal', 'Groceries', '95', '60'),
(4, 'Sugar', 'Groceries', '40', '150'),
(5, 'Eggs (6 Pack)', 'Dairy', '60', '110'),
(6, 'Milk (1L)', 'Dairy', '52', '200'),
(7, 'Butter', 'Dairy', '48', '90'),
(8, 'Bread', 'Bakery', '35', '75'),
(9, 'Patato (1Kg)', 'Vegetables', '25', '300'),
(10, 'Tomato (1Kg)', 'Vegetables', '30', '260'),
(11, 'Apple (1Kg)', 'Fruits', '120', '40'),
(12, 'Banana (1Dozen)', 'Fruits', '50', '65'),
(13, 'Chips(Potato Chips)', 'Snacks', '10', '500'),
(14, 'Biscuit', 'Snacks', '10', '420'),
(15, 'Soft Drink (500ml)', 'Beverages', '35', '180'),
(16, 'Mineral Water (1L)', 'Beverages', '20', '350'),
(17, 'Floor Cleaner (500ml)', 'Household', '90', '70'),
(18, 'Shampoo (200ml)', 'Household', '110', '55'),
(19, 'Soap (Bathing)', 'Household', '28', '220'),
(20, 'Detergent Powder', 'Household', '65', '95');

delete from Products;

select * from Products;

-- Category table
create table Categories(
CategoryID int primary key,
CategoryName varchar(50)
);

insert into Categories values
(1, 'Groceries'),
(2, 'Dairy'),
(3, 'Bakery'),
(4, 'Vegetables'),
(5, 'Friuts'),
(6, 'Snacks'),
(7, 'Beverages'),
(8, 'Household');

-- Sales table
create table Sales(
SaleID int primary key,
CustomerID int,
SaleDate date,
TotalAmount decimal(10,2)
);

insert into Sales values
(1, 1, '2025-06-02', 244),
(2, 2, '2025-06-03', 485),
(3, 3, '2025-07-11', 222),
(4, 4, '2025-07-30', 160),
(5, 5, '2025-08-20', 180),
(6, 3, '2025-08-27', 260),
(7, 1, '2025-09-13', 110),
(8, 5, '2025-09-16', 118),
(9, 2, '2025-10-01', 158), 
(10, 3, '2025-10-25', 112);

delete from Sales;

select * from Sales;

-- SaleItems Table
create table SaleItems(
SaleItemID int primary key,
SaleID int,
ProductID int,
Quantity int,
Price decimal(10,2)
);

insert into SaleItems values
(1, 1, 6, 2, 52),
(2, 1, 14, 5, 10),
(3, 1, 1, 2, 45),
(4, 2, 2, 2, 120),
(5, 2, 1, 1, 45),
(6, 2, 4, 5, 40),
(7, 3, 11, 1, 120),
(8, 3, 12, 1, 50),
(9, 3, 6, 1, 52),
(10, 4, 9, 1, 25),
(11, 4, 8, 2, 35),
(12, 4, 20, 1, 65),
(13, 5, 2, 1, 120),
(14, 5, 5, 1, 60),
(15, 6, 11, 1, 120),
(16, 6, 19, 5, 28),
(17, 7, 13, 4, 10),
(18, 7, 15, 2, 35),
(19, 8, 7, 1, 48),
(20, 8, 8, 2, 35),
(21, 9, 18, 1, 110),
(22, 9, 7, 1, 48),
(23, 10, 6, 1, 52),
(24, 10, 5, 1, 60);

Drop table SaleItems;
 
select * from SaleItems;

-- Discounts Table

create table Discounts(
DiscountID int primary key,
ProductID int,
DiscountPercentage decimal(10,2),
StartDate date, 
EndDate date
);

insert into Discounts values
(1, 6, 8.00, '2025-06-01', '2025-06-10'),
(2, 17, 12.00, '2025-06-05', '2025-06-12'),
(3, 20, 15.00, '2025-07-28', '2025-08-04'),
(4, 11, 5.00, '2025-08-18', '2025-08-29'),
(5, 13, 10.00, '2025-09-10', '2025-09-25');

-- Customer Purchase Analysis
-- Customer who have made the highest total purchases
select c.CustomerID, c.FirstName, c.LastName, 
   SUM(s.TotalAmount) as TotalPurchases
from Sales s join Customers c
on s.CustomerID = c.CustomerID
Group by c.CustomerID, c.FirstName, c.LastName
Order by TotalPurchases desc;

-- Customers who have not made any purchases in the last 3 months
select c.CustomerID, c.FirstName, c.LastName,
   Max(s.SaleDate) as last_sale_date
from Customers c join Sales s
on s.CustomerID = c.CustomerID
Group by c.CustomerID, c.FirstName, c.LastName
Having (Max(s.SaleDate) < date_sub(curdate(), interval 3 month));

-- Average transaction as per customer
select c.CustomerID, c.FirstName, c.Lastname,
   Avg(s.TotalAmount) as Average_Transaction_value
from Sales s join Customers c
on s.CustomerID = c.CustomerID
group by c.CustomerID, c.FirstName, c.Lastname;

-- Product and Category performance
-- identify top 10 best-selling products by quantity
select p.productID, p.ProductName, p.Category,
SUM(si.Qunatity) as Total_Quantity_Sold
from Products p join SaleItems si
on p.ProductID = si.ProductID
group by p.ProductID, p.ProductName, p.Category
order by Total_Quantity_Sold desc
Limit 10;

-- Products that are low in stock
select * from products
where StockQuantity < 50; -- (Threshold = 50)

-- identify which product category generate the most revenue
select p.Category,
   SUM(si.Quantity * si.Price) as Total_Revenue
from SaleItems si join Products p
on p.productID = p.ProductID
group by p.Category
Order by Total_Revenue desc;

-- Sales and Revenue Metrics
-- Identify total sales revenue generated in the last 6 months
select SUM(Case
               When saleDate > date_sub(curdate(), interval 6 month)
			   Then TotalAmount
		   END) as Total_Sales_Revenue
from Sales;

-- Identify the day of the week with the highest sales
select
   DAYNAME(SaleDate) as Day_Of_Week,
   SUM(TotalAmount) as Total_Sales
from Sales
Group by DAYNAME(SaleDate)
order by Total_Sales desc
limit 1;

-- Identify customers who spend above the average transaction amount consistently
select c.CustomerID, c.FirstName, c.Lastname,
   Avg(s.TotalAmount) as Average_Customers_Spend
from Customers c join Sales s
on s.CustomerID = c.CustomerID
group by c.CustomerID, c.FirstName, c.Lastname
Having Average_Customers_Spend >
       (select Avg(TotalAmount) from Sales);
       
-- Discount and promotion Analysis
-- Identify products that were on discount and their total sales during the discount period
select p.ProductID, p.ProductName,
   d.DiscountPercentage, d.StartDate, d.EndDate,
   SUM(si.Quantity) as Total_Quantity_Sold_During_Discount,
   SUM(si.Quantity * si.Price) as Total_Sales_During_Discount
from Discounts d join Products p
on d.ProductID = p.ProductID
join SaleItems si
on p.ProductID = si.ProductID
join Sales s
on s.SaleID = si.SaleID
Where s.SaleDate BETWEEN d.StartDate AND d.EndDate
Group by p.ProductID, p.ProductName,
d.DiscountPercentage, d.StartDate, d.EndDate;

-- Identify the average discount percentage offered across all products
select 
AVG(DiscountPercentage) as Average_Discount_Percentage
 from Discounts;
 
 -- identify products that received discounts but still performed poorly
select p.ProductID, p.ProductName,
    d.DiscountPercentage,
    SUM(si.Quantity) as Total_Sales_During_Discount
from Discounts d join Products p
on p.ProductID = d.ProductID
join SaleItems si
on si.ProductID = p.ProductID
join Sales s
on s.SaleID = si.SaleID
Where s.SaleDate BETWEEN d.StartDate AND d.EndDate
Group by p.ProductID, p.ProductName, d.DiscountPercentage 
Having Total_Sales_During_Discount < 10;

-- Operatinal and Inventory Insights
-- Identify monthly stock usage based on product sales
select p.ProductID, p.ProductName,
   s.SaleDate,
   SUM(si.Quantity) as Total_Quantity_Sold
from Products p join SaleItems si
on p.ProductID = si.ProductID
join Sales s
on s.SaleID = si.SaleID
Group by p.ProductID, p.ProductName, s.SaleDate
Order by s.SaleDate, Total_Quantity_Sold desc;

-- Identify products that have not been sold in the past 3 months
select p.ProductID, p.ProductName
from Products p join SaleItems si
on p.ProductID = si.ProductID
join Sales s
on s.SaleID = si.SaleID
Where s.SaleDate < date_sub(curdate(), interval 3 month); 

-- Identify the most common combination of items purchased together   
Select 
    p1.ProductName as Item1,
    p2.ProductName as Item2,
    COUNT(*) as TimesBoughtTogether
from SaleItems si1 join SaleItems si2
on si1.SaleID = si2.SaleID
AND si1.ProductID < si2.ProductID
join Products p1 on si1.ProductID = p1.ProductID
join Products p2 on si2.ProductID = p2.ProductID
Group by si1.ProductID, si2.ProductID
Order by TimesBoughtTogether desc
Limit 10;

-- Comparative and Predictive Analysis
-- Compare sales performance across different product categories
select p.Category,
   SUM(si.Quantity * si.price) as Sales
from Products p join SaleItems si
on si.ProductID = p.productID
Group by p.Category ;

-- Predict which product are likely to run out of stock in the next month based on recent sales trends
select p.ProductID, p.ProductName, p.StockQuantity,
   SUM(si.Quantity) as Total_Quantity_Sold,
   SUM(si.Quantity)/p.StockQuantity as Rest_of_Stock
from Products p join SaleItems si
on p.ProductID = si.ProductID
join Sales s
on s.SaleID = si.SaleID
Where s.SaleDate < date_add(curdate(), interval 30 day)
Group by p.ProductID, p.ProductName, p.StockQuantity;

-- Analyze whether customers tend to purchase more during weekends than weekdays
select 
case when dayofweek(SaleDate) in (1,7) then 'weekend'
else 'weekday' end as day_type,
count(*) as Total_Purchase_Product,
SUM(TotalAmount) as Total_Revenue
from Sales
Group by Day_type;


