 create database mini_project;
 
 use mini_project;
 
 -- Customers 
CREATE TABLE customers ( 
    customer_id INT PRIMARY KEY AUTO_INCREMENT, 
    name VARCHAR(100) NOT NULL, 
    email VARCHAR(100) NOT NULL UNIQUE, 
    phone VARCHAR(15), 
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP 
); 
 
-- Products 
CREATE TABLE products ( 
    product_id INT PRIMARY KEY AUTO_INCREMENT, 
    name VARCHAR(100) NOT NULL, 
    category VARCHAR(50) NOT NULL, 
    price DECIMAL(10,2) NOT NULL, 
    stock_quantity INT NOT NULL DEFAULT 0, 
    added_on DATETIME DEFAULT CURRENT_TIMESTAMP 
); 
 
-- Orders 
CREATE TABLE orders ( 
    order_id INT PRIMARY KEY AUTO_INCREMENT, 
    customer_id INT, 
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
    status VARCHAR(20) DEFAULT 'Pending', 
    total_amount DECIMAL(10,2), 
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) 
); 
 
-- Order Items 
CREATE TABLE order_items ( 
    order_item_id INT PRIMARY KEY AUTO_INCREMENT, 
    order_id INT, 
    product_id INT, 
    quantity INT NOT NULL CHECK (quantity > 0), 
    item_price DECIMAL(10,2) NOT NULL, 
    FOREIGN KEY (order_id) REFERENCES orders(order_id), 
    FOREIGN KEY (product_id) REFERENCES products(product_id) 
); 


-- Payments 
CREATE TABLE payments ( 
    payment_id INT PRIMARY KEY AUTO_INCREMENT, 
    order_id INT, 
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
    amount_paid DECIMAL(10,2) NOT NULL CHECK (amount_paid > 0), 
    method VARCHAR(20) NOT NULL, 
    FOREIGN KEY (order_id) REFERENCES orders(order_id) 
); 
 
 -- Product Reviews 
CREATE TABLE product_reviews ( 
review_id INT PRIMARY KEY AUTO_INCREMENT, 
product_id INT, 
customer_id INT, 
rating INT NOT NULL, 
review_text TEXT, 
review_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
FOREIGN KEY (product_id) REFERENCES products(product_id), 
FOREIGN KEY (customer_id) REFERENCES customers(customer_id) 
); 

select * from payments;
select * from product_reviews;
select * from customers;
select * from orders;
select * from order_items;
select * from products;

-- 1. Retrieve customer names and emails for email marketing 
-- This helps the marketing team extract basic customer contact details for campaigns.

select name, email from customers;

-- 2. View complete product catalog with all available details 
-- The product manager may want to review all product listings in one go.

select * from products;

-- 3. List all unique product categories 
-- Useful for analyzing the range of departments or for creating filters on the website.

select distinct(category) from products;

-- 4. Show all products priced above ₹1,000 
-- This helps identify high-value items for premium promotions or pricing strategy reviews.

select name, price from  products where price > 1000 ;

-- 5. Display products within a mid-range price bracket (₹2,000 to ₹5,000) 
-- A merchandising team might need this to create a mid-tier pricing campaign. 

select name, price from products where price  between 2000 and 5000 ;

-- 6. Fetch data for specific customer IDs (e.g., from loyalty program list) 
-- This is used when customer IDs are pre-selected from another system. 

select * from customers where customer_id in (1,2,3,4,5);
# OR
select * from customers where customer_id = 2;


-- 7. Identify customers whose names start with the letter ‘A’ 
-- Used for alphabetical segmentation in outreach or app display

select * from customers where name like 'A%';

-- 8. List electronics products priced under ₹3,000 
-- Used by merchandising or frontend teams to showcase budget electronics. 

SELECT *FROM products
WHERE category = 'Electronics'
AND price < 3000;

-- 9. Display product names and prices in descending order of price 
-- This helps teams easily view and compare top-priced items. 

select name,price from products order by price desc;

-- 10. Display product names and prices, sorted by price and then by name 
-- The merchandising or catalog team may want to list products from most expensive to cheapest. If 
-- multiple products have the same price, they should be sorted alphabetically for clarity on storefronts or 
-- printed catalogs. 

select name , price from products order by price asc, name asc;
------------------------------------------------------------------------------------------------
## Level 2: Filtering and Formatting
------------------------------------------------------------------------------------------------
-- 1. Retrieve orders where customer information is missing (possibly due to data migration or 
-- deletion) 
-- Used to identify orphaned orders or test data where customer_id is not linked. 
 
 select * from orders where customer_id= null;

-- 2. Display customer names and emails using column aliases for frontend readability 
-- Useful for feeding into frontend displays or report headings that require user-friendly labels. 

select name as customers_name, email as customers_email 
from customers;


-- 3. Calculate total value per item ordered by multiplying quantity and item price 
-- This can help generate per-line item bill details or invoice breakdowns. 


select quantity, item_price, quantity*item_price as total_value 
from order_items;
   

   
-- 4. Combine customer name and phone number in a single column 
-- Used to show brief customer summaries or contact lists. 

select name,phone, concat(name,"-",phone) as Name_number 
from customers;


-- 5. Extract only the date part from order timestamps for date-wise reporting 
-- Helps group or filter orders by date without considering time. 

select order_date , 
date(order_date) as date_wise from orders;


-- 6. List products that do not have any stock left 
-- This helps the inventory team identify out-of-stock items. 

SELECT *
FROM products
WHERE stock_quantity = 0;

select stock_quantity from products where stock_quantity = 0 ;

## Level 3: Aggregations 

-- 1. Count the total number of orders placed 
-- Used by business managers to track order volume over time. 


SELECT COUNT(*) AS total_orders
FROM orders;


-- 2. Calculate the total revenue collected from all orders 
-- This gives the overall sales value. 


select sum(total_amount) as total_revenue from orders;


SELECT SUM(total_amount) AS total_revenue
FROM orders
WHERE status <> 'Cancelled';

-- 3. Calculate the average order value 
-- Used for understanding customer spending patterns

select round(avg(total_amount),2) from orders;


-- 4. Count the number of customers who have placed at least one order 
--  This identifies active customers. 

select COUNT(distinct customer_id) as customer_count
from  orders
where customer_id IS NOT NULL;

-- 5. Find the number of orders placed by each customer 
-- Helpful for identifying top or repeat customers. 

select customer_id, count(order_id) as number_orders from orders group by 1;

-- 6. Find total sales amount made by each customer 

select customer_id, sum(total_amount) from orders group by customer_id;

-- 7. List the number of products sold per category 
-- This helps category managers assess performance by department.

select	p.category,	SUM(oi.quantity) as	units_sold
from order_items oi
join products p on oi.product_id	=p.product_id
group by p.category order by units_sold	desc;

-- 8. Find the average item price per category 
-- Useful to compare pricing across departments. 

select category, 
avg(price) as avg_price from products group by 1;

-- 9. Show number of orders placed per day 
-- Used to track daily business activity and demand trends. 

select  
date(order_date) as date, 
count(*) as number_of_order from orders group by date(order_date) order by date(order_date) desc;

SELECT DATE(order_date) AS order_day, COUNT(*) AS num_orders
FROM orders
GROUP BY DATE(order_date)
ORDER BY order_day;


-- 10. List total payments received per payment method 
-- Helps the finance team understand preferred transaction modes.

select method, sum(amount_paid) from payments group by method;
 --------------------------------------------------------------------------------------------
                     ## Level 4: Multi-Table Queries (JOINS) 
 --------------------------------------------------------------------------------------------
-- 1. Retrieve order details along with the customer name (INNER JOIN) 
-- Used for displaying which customer placed each order. 

select o.order_id,o.customer_id,c.name,o.order_date,o.status,o.total_amount
from orders o join customers c
on o.customer_id=c.customer_id order by o.order_id;

-- 2. Get list of products that have been sold (INNER JOIN with order_items) 
-- Used to find which products were actually included in orders. 

select DISTINCT (p.product_id),p.name,p.category
from products p inner join order_items oi
on p.product_id=oi.product_id;


-- 3. List all orders with their payment method (INNER JOIN) 

 select o.order_id,o.customer_id,o.order_date,o.status,o.total_amount,p.method
 from orders o join payments p 
 on o.order_id= p.order_id;

-- 4. Get list of customers and their orders (LEFT JOIN) 
-- Used to find all customers and see who has or hasn’t placed orders.

select c.customer_id,c.name,o.order_id,o.order_date,o.total_amount,o.status
 from customers c left join orders o
 on c.customer_id= o.customer_id;
 
-- 5. List all products along with order item quantity (LEFT JOIN) 
-- Useful for inventory teams to track what sold and what hasn’t. 

select p.name, sum(oi.quantity) as total_quantity 
from products p left join order_items oi
on p.product_id= oi.product_id 
group by p.name;

-- 6. List all payments including those with no matching orders (RIGHT JOIN) 
-- Rare but used when ensuring all payments are mapped correctly. 

select o.order_id ,p.payment_id, date(p.payment_date) as payment_date,p.amount_paid,p.method,o.status
from orders o right join payments p 
on o.order_id= p.order_id;

-- 7. Combine data from three tables: customer, order, and payment 
-- Used for detailed transaction reports. 

select c.customer_id,c.name,o.order_id,o.order_date,o.status,o.total_amount,p.payment_id,p.amount_paid,p.method
from customers c join orders o 
on c.customer_id = o.customer_id
join payments p
on o.order_id = p.order_id;


------------------------------------------------------------------------------------
## Level 5: Subqueries (Inner Queries)
------------------------------------------------------------------------------------

-- 1. List all products priced above the average product price 
-- Used by pricing analysts to identify premium-priced products. 

select name, category, price
from products
where  price > (select AVG(price) from products)
order by price DESC;

-- 2. Find customers who have placed at least one order 
-- Used to identify active customers for loyalty campaigns. 

SELECT *
FROM customers
WHERE customer_id IN (SELECT DISTINCT customer_id FROM orders);

-- 3. Show orders whose total amount is above the average for that customer 
-- Used to detect unusually high purchases per customer. 

select order_id, customer_id, total_amount
from  orders o
where total_amount > (select AVG(total_amount)
from orders o2
where o2.customer_id = o.customer_id
);

-- 4. Display customers who haven’t placed any orders 
-- Used for re-engagement campaigns targeting inactive users. 

select *from  customers
where customer_id not in 
(select distinct customer_id from orders where customer_id is not null);


-- 5. Show products that were never ordered 
-- Helps with inventory clearance decisions or product deactivation. 

select product_id, name, category from products 
where product_id not in 
(select distinct product_id from order_items where product_id is not null);


-- 6. Show highest value order per customer 
-- Used to identify the largest transaction made by each customer

select customer_id, max(total_amount) as highest_order_value 
from orders
group by customer_id;

-- 7. Highest Order Per Customer (Including Names) 
-- Used to identify the largest transaction made by each customer. Outputs name as well.

select c.customer_id, c.name, o.order_id, o.total_amount
from customers c join orders o 
on c.customer_id = o.customer_id
where o.total_amount = (
    select MAX(o2.total_amount)
    from orders o2
    where o2.customer_id = c.customer_id);

  -----------------------------------------------------------------------------------------------------
                          ##Level 6: Set Operations 
  ------------------------------------------------------------------------------------------------------                        
-- 1. List all customers who have either placed an order or written a product review 
-- Used to identify engaged customers from different activity areas. 

SELECT customer_id FROM orders
UNION
SELECT customer_id FROM product_reviews;


-- 2. List all customers who have placed an order as well as reviewed a product [intersect not 
-- supported] 
-- Used to identify highly engaged customers for rewards.

Select distinct o.customer_id 
From orders o 
Where exists (
Select 1 from product_reviews pr
Where pr.customer_id=o.customer_id);





