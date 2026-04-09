create database flipkart;
use flipkart;

CREATE TABLE products (
	productID INT PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stoct INT,
    createdAt DATE,
    IsAvailable BOOLEAN
    );
    
    INSERT INTO Products VALUES
(1, 'iPhone 15', 'Electronics', 80000, 10, '2024-01-10', TRUE),
(2, 'Samsung S24', 'Electronics', 75000, 15, '2024-02-15', TRUE),
(3, 'Dell Laptop', 'Electronics', 65000, 5, '2023-12-01', TRUE),
(4, 'HP Laptop', 'Electronics', 60000, 7, '2023-11-20', TRUE),
(5, 'Office Chair', 'Furniture', 7000, 20, '2024-03-05', TRUE),
(6, 'Study Table', 'Furniture', 12000, 8, '2024-03-12', TRUE),
(7, 'Water Bottle', 'Accessories', 500, 50, '2024-01-01', TRUE),
(8, 'Backpack', 'Accessories', 1500, 30, '2024-02-01', TRUE),
(9, 'Smart Watch', 'Electronics', 15000, 12, '2024-04-01', TRUE),
(10, 'Bluetooth Speaker', 'Electronics', 3000, 25, '2024-04-10', TRUE),
(11, 'Notebook', 'Stationery', 50, 100, '2024-01-05', TRUE),
(12, 'Pen Pack', 'Stationery', 100, 200, '2024-01-08', TRUE),
(13, 'Gaming Mouse', 'Electronics', 2000, 18, '2023-10-10', TRUE),
(14, 'Keyboard', 'Electronics', 2500, 22, '2023-09-15', TRUE),
(15, 'Monitor', 'Electronics', 18000, 6, '2023-08-20', TRUE),
(16, 'Sofa', 'Furniture', 35000, 3, '2023-07-01', TRUE),
(17, 'Dining Table', 'Furniture', 40000, 2, '2023-06-10', FALSE),
(18, 'Headphones', 'Electronics', 5000, 14, '2024-05-01', TRUE),
(19, 'Coffee Mug', 'Accessories', 300, 60, '2024-05-05', TRUE),
(20, 'Tablet', 'Electronics', 30000, 9, '2024-06-01', TRUE);

select * from Products;

select productname,price from products;

select * from products where category = 'Electronics';

select * from products where price < 20000;

select * from products where isavailable = 0;

select * from products where stoct < 50;

ALTER TABLE products CHANGE stoct stock INT;

select * from products where stock < 50;

select price as cost from products;

select productname as product_items, price, stock from products;

select * from products where stock between 10 and 40;

select * from products where productname like 'S%'; 

select * from products where productname like 'H%';    

select * from products where productname like '%i%'; 

select * from products where category like '%S';

select * from products where stock like '%0';


select * from products where category in  ('Accessories','Furniture');

select * from products where category not in  ('Accessories','Furniture');

select * from products order by stock asc;

select * from products order by stock desc;

select DISTINCT category from products;

select DISTINCT price from products;

select * from products limit 5;

select SUM(price) as TotalValue from products;

select avg(price) as avgprice from products;

select max(price) as maximum_price from products; 

select min(price) as minimum_price from products;

select count(price) as count_price from products;

select category,COUNT(category) as Electronic_fre from products where category = 'Electronics';



select productName, price +1000 as increasedprice
from products;

select productName, price -500 as Discountprice
from products;

select productName, price *2 as Doubleprice
from products;

select productName, price /2 as halfprice
from products;

select productName, price % 2 as stockremainder
from products;

select * from products
where category = 'Furniture';

select * from products
where category <> 'Electronics';

select * from products
where price > 20000;

select * from products
where price < 20000;

select * from products
where price > 10000 and stock > 5;

select * from products
where category = 'Furniture'
or category = 'stationary';

select * from products
where not category = 'Electronics';

select 10 | 6 as bitwiseAND;

select 10 & 6 as bitwiseOR;

select 10 ^ 6 as bitwiseXOR;

select ~10 as bitwiseNOT;

select 5 << 1 as leftshift;

select 20 >> 2 as rightshift;

set @total := 100;
select @total as assignedValue;

select * from products
where category is null;

select * from products
where category is not null;

select category, avg(price) as avg_price from products
group by category;

select category, sum(price) as total_price
from products
group by category;

select category, count(*) as productcount
from products
group by category;

select category, sum(price) as total_price
from products
group by category having total_price>50000;

select category,count(*) as productCount
from products
group by category having productCount>5;

select category, sum(stock) as total_stock from products
group by category having total_stock>100;






























                  
    