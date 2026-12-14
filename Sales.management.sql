---------------- create a database-------------

create database SalesManagement

use SalesManagement

create schema Sales

------------------------- Creating the tables --------------------------
-------------- --------------- ----------------- -------------------

create table  Sales.customer
(
Customer_id int primary key,
CustomerName varchar(100),
city varchar(50),
Phone varchar(15)
)


create table Sales.product
(
Product_id int primary key,
Product_name varchar (100),
Category varchar(50),
Price decimal(10,2),
stock int
)

create table Sales.orders
(
Order_id int identity (1,1) primary key,
Customer_id int,
Product_id int,
Quantity int,
Order_date Date
)

------------------------- Inserting the data --------------------------
-------------- --------------- ----------------- ------------------

insert into Sales.customer values
(101, 'Rahul', 'Delhi', 8923600394),
(102, 'Priya', 'Noida', 9867808999),
(103, 'Amit', 'Bareilly', 9990008888),
(104, 'karan', 'lucknow', 8989999999),
(105, 'Sunny', 'Delhi', 9996744444)


insert into Sales.product values
(1001, 'Laptop', 'Electronics', 50000, 10),
(1002, 'Moblie', 'Electronics', 20000, 20),
(1003, 'keyboard', 'Accessories', 1000, 30),
(1004, 'Mouse', 'Accessories', 500, 40),
(1005, 'Monitor', 'Electronics', 12000, 15),
(1006, 'Table', 'Furniture', 7000,8),
(1007, 'Chair', 'Furniture', 3000,12),
(1008, 'Printer', 'Electronics', 12000,10);

insert into Sales.orders values
(101, 1001, 2, '2026-11-01'),
(102, 1002, 1, '2026-11-02'),
(103, 1003, 3, '2026-11-03'),
(104, 1004, 2, '2026-11-04'),
(105, 1005, 1, '2026-11-05')


------------------------ see the whole data --------------------------
-------------- --------------- ----------------- ----------------

-- how to see the whole data of tables

select * from Sales.customers
select * from Sales.product
select * from Sales.orders


------------------------- Clauses  --------------------------
-------------- --------------- --------------- ------------

---------    how to see the data by where clause 


select * from Sales.customer
where Customer_id= 105


------------   how to see the data by Group by clause

select  Category, Product_name,sum( Price) as Prices
from Sales.product
group by Category, Product_name

------------     how to see the data by order by clause 

------    Order clause 
------ ascending              ---- descending

select * from Sales.product
order by  price asc

select * from Sales.product
order by  price desc

-----------  how to see the data of Top rows

select top 3 CustomerName
from Sales.customer


-------- how to see the data with condition by Having clause 

select Product_name, Category, sum(Stock)
from Sales.product
group by Category, Product_name
having sum(Stock) >20

----------------------- Aggregate function --------------------------
-------------- --------------- --------------- -----------------

---- aggregate functions

--- sum
--- max
--- min
--- avg
--- count


---- now we see the data with some math point of view

select sum(Price) as Total_Price
from Sales.product

select max(Price) as Maximum_Price
from Sales.product

select min(Price) as Minimum_Price
from Sales.product

select avg(Price) as Average_Price
from Sales.product

select count(Price) as Counting_Price
from Sales.product



---------------- Now To check  the values at a one time

select sum(Price) as total_profit,
max(Price) as max_profit,
min(Price) as min_profit,
avg(Price) as avg_profit,
count(Price) as count_profit
from Sales.product

----------------------- Joins --------------------------------
-------------- --------------- --------------- ------------

----- Joins

-- inner join
-- left join
-- right join

select c.Customer_id, CustomerName,Phone,Quantity,Order_date
from Sales.customer c
inner join Sales.orders o
on c.Customer_id= o.Customer_id

-- Left Join --  
 --   This join is used to show the whole data from the left table and matching records from the right table--

select p.Product_id ,Product_name,Price,Quantity,Order_date
from Sales.orders o
left join Sales.product p
on o.Product_id = p.Product_id

select p.Product_id ,Product_name,Price,Quantity,Order_date
from Sales.orders o
right join Sales.product p
on o.Product_id = p.Product_id

----------------------- Changing Data Queries --------------------------
-------------- --------------- --------------- --------------------

--- changing in the data with different options by queries

--- update
--- alter
--- drop 
--- truncate
--- delete
--- rename -- table name ,column name


update Sales.product
set price =55000
where Product_id = 1001

alter table Sales.customer
add Country varchar(30)

drop table Sales.orders

truncate table Sales.product

delete from Sales.customer
where Customer_id = 101


----------------------- like keyword --------------------------
-------------- --------------- --------------- --------------

select * from Sales.customer
where CustomerName like '%a'

select * from Sales.customer
where CustomerName like 'r%'

select * from Sales.customer
where CustomerName like '_r%'

select * from Sales.customer
where CustomerName like '_a_%'


------------------------ IN operator -------------------------------

select * from Sales.product
where Category in ('electronics', 'furniture')

------------------------  Not in operator -------------------------------

select * from Sales.product
where Category  not in ('electronics', 'furniture')


---------------------------- Between operator ------------------------------------

select * from Sales.product
where price between 1000 and 200000

select * from Sales.product
where price not between 1000 and 200000


