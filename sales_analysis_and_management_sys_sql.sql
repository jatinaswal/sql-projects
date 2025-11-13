
-- ==============Sales Analysis and Management System using SQL===============


CREATE DATABASE sales_analysis_db;
USE sales_analysis_db;

-- 1. Regions Table
CREATE TABLE regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(50)
);

-- 2. Salespersons Table
CREATE TABLE salespersons (
    salesperson_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    region_id INT,
    hire_date DATE,
    salary DECIMAL(10,2),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- 3. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2)
);

-- 4. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    city VARCHAR(50),
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- 5. Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_date DATE,
    product_id INT,
    salesperson_id INT,
    customer_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (salesperson_id) REFERENCES salespersons(salesperson_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
-- Insert data into regions
INSERT INTO regions (region_name) VALUES
('North'), ('South'), ('East'), ('West');

-- Insert data into salespersons
INSERT INTO salespersons (first_name, last_name, region_id, hire_date, salary) VALUES
('Karan', 'Mehta', 1, '2020-03-15', 55000.00),
('Riya', 'Sharma', 2, '2019-06-20', 60000.00),
('Arjun', 'Patel', 3, '2021-01-10', 52000.00),
('Sneha', 'Gupta', 4, '2020-08-05', 58000.00),
('Rahul', 'Verma', 1, '2022-02-18', 48000.00),
('Neha', 'Singh', 2, '2021-09-25', 51000.00),
('Amit', 'Yadav', 3, '2018-12-12', 63000.00),
('Priya', 'Desai', 4, '2019-05-08', 59000.00);

-- Insert data into products
INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 55000.00),
('Smartphone', 'Electronics', 25000.00),
('Tablet', 'Electronics', 18000.00),
('Headphones', 'Accessories', 3500.00),
('Smartwatch', 'Accessories', 12000.00),
('Printer', 'Office Supplies', 15000.00),
('Monitor', 'Electronics', 17000.00),
('Keyboard', 'Accessories', 1500.00),
('Mouse', 'Accessories', 800.00),
('Camera', 'Electronics', 40000.00);

-- Insert data into customers
INSERT INTO customers (first_name, last_name, city, region_id) VALUES
('Vikas', 'Rao', 'Delhi', 1),
('Anita', 'Pillai', 'Mumbai', 2),
('Rohit', 'Das', 'Kolkata', 3),
('Simran', 'Kaur', 'Chandigarh', 1),
('Deepak', 'Nair', 'Bangalore', 2),
('Pooja', 'Roy', 'Kolkata', 3),
('Aman', 'Tiwari', 'Lucknow', 1),
('Kavita', 'Patel', 'Ahmedabad', 4),
('Harsh', 'Chopra', 'Jaipur', 1),
('Meena', 'Iyer', 'Chennai', 2);

-- Insert data into sales (30 records)
INSERT INTO sales (sale_date, product_id, salesperson_id, customer_id, quantity, total_amount) VALUES
('2025-01-05', 1, 1, 1, 2, 110000.00),
('2025-01-08', 2, 2, 2, 3, 75000.00),
('2025-01-15', 3, 3, 3, 4, 72000.00),
('2025-01-20', 4, 4, 4, 5, 17500.00),
('2025-02-02', 5, 5, 5, 2, 24000.00),
('2025-02-10', 6, 6, 6, 1, 15000.00),
('2025-02-15', 7, 7, 7, 3, 51000.00),
('2025-02-25', 8, 8, 8, 6, 9000.00),
('2025-03-01', 9, 1, 9, 8, 6400.00),
('2025-03-05', 10, 2, 10, 1, 40000.00),
('2025-03-10', 1, 3, 1, 1, 55000.00),
('2025-03-15', 2, 4, 2, 2, 50000.00),
('2025-03-20', 3, 5, 3, 1, 18000.00),
('2025-03-25', 4, 6, 4, 4, 14000.00),
('2025-04-01', 5, 7, 5, 3, 36000.00),
('2025-04-05', 6, 8, 6, 2, 30000.00),
('2025-04-10', 7, 1, 7, 1, 17000.00),
('2025-04-15', 8, 2, 8, 5, 7500.00),
('2025-04-20', 9, 3, 9, 10, 8000.00),
('2025-04-25', 10, 4, 10, 1, 40000.00),
('2025-05-01', 1, 5, 2, 1, 55000.00),
('2025-05-05', 2, 6, 3, 2, 50000.00),
('2025-05-10', 3, 7, 4, 3, 54000.00),
('2025-05-15', 4, 8, 5, 6, 21000.00),
('2025-05-20', 5, 1, 6, 1, 12000.00),
('2025-05-25', 6, 2, 7, 2, 30000.00),
('2025-05-30', 7, 3, 8, 4, 68000.00),
('2025-06-05', 8, 4, 9, 5, 7500.00),
('2025-06-10', 9, 5, 10, 7, 5600.00),
('2025-06-15', 10, 6, 1, 2, 80000.00);

-- =============== Queries:- ===============

-- 1️. Total Sales Revenue
select 
	 SUM(total_amount) as total_revenue 
from sales;

-- 2️. Total Quantity Sold
select
     SUM(quantity) as total_units_sold 
from sales;

-- 3️. Total Number of Transactions
select
    count(*) as tal_sales_count
from sales;

-- 4️. Average Order Value
select 
     avg(total_amount) as avg_order_value 
from sales;

-- 5️. Highest Single Sale
select * from sales 
order by total_amount desc
limit 1;

-- 6. Total sales by region:-
select 
      region_name,
      sum(total_amount) as total_sales
from sales s
join salespersons sp
    on s.salesperson_id = sp.salesperson_id
join regions r
    on r.region_id = sp.region_id
group by r.region_name;

-- 7. Top 5 products by revenue:-
select
     p.product_name,
     sum(s.total_amount) as revenue
from products p
join sales s
     on p.product_id = s.product_id
group by p.product_name
order by revenue desc
limit 5;

-- 8. Best performing salesperson:-
select 
     sp.salesperson_id, 
     concat(sp.first_name,' ',sp.last_name) as salesperson_name, 
     sum(s.total_amount) as total_sales
from salespersons sp
join sales s
     on sp.salesperson_id = s.salesperson_id
group by sp.salesperson_id
order by total_sales desc
limit 1;

-- 9.  Total Sales by Salesperson:-
select 
     concat(sp.first_name,' ',sp.last_name) as salesperson_name, 
     sum(s.total_amount) as total_sales
from salespersons sp
join sales s
     on sp.salesperson_id = s.salesperson_id
group by concat(sp.first_name,' ',sp.last_name);

-- 10. Monthly sales trend
select
     DATE_FORMAT(sale_date, '%Y-%m') as month,
     SUM(total_amount) as total_sales
from sales
group by month
order by month;

-- 11. Number of Sales by Region:-
select 
     r.region_name, count(s.sale_id) as number_of_sales
from sales s
join salespersons sp 
    on s.salesperson_id = sp.salesperson_id
join regions r 
    on sp.region_id = r.region_id
GROUP BY r.region_name;

-- 12. Top 5 Best-Selling Products (by revenue):-
select 
     p.product_id, p.product_name, 
     sum(s.total_amount) as total_revenue
from products p
join sales s
     on p.product_id = s.product_id
group by p.product_id, p.product_name
order by total_revenue desc
limit 5;

-- 13. Product Category Performance:-
select 
	p.category, sum(s.total_amount) as total_sales
from sales s
join products p 
    on s.product_id = p.product_id
group by p.category
order by total_sales desc;

-- 14. Average Selling Price per Category:-
select 
    category as product_category, 
    avg(price) as avg_selling_price
from products
group by category;

-- 15.Top 5 Customers by Spending:-
select 
    concat(c.first_name,' ',c.last_name) as customer_name, 
    sum(s.total_amount) as total_spending
from customers c
join sales s
    on c.customer_id = s.customer_id
group by concat(c.first_name,' ',c.last_name)
order by total_spending desc
limit 5;

-- 16. Customers Who Made More Than 3 or 3 Purchases:-
select 
    c.customer_id, 
    concat(c.first_name,' ',c.last_name) as customer_name, 
	count(s.sale_id) as purchase_count
from customers c
join sales s
on c.customer_id = s.customer_id
group by c.customer_id, concat(c.first_name,' ',c.last_name)
having count(s.sale_id) >= 3;

-- 17. Best Month by Revenue
select date_format(sale_date, '%Y-%m') as month, sum(total_amount) as total_revenue
from sales
group by month
order by total_revenue desc
limit 1;



