
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;

---
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    location VARCHAR(100),
    acquisition_date DATE
);




CREATE TABLE sales (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    product_category VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    customer_id VARCHAR(20),
    revenue NUMERIC(12,2),
    profit NUMERIC(12,2),
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);




select * from customers ;
select * from sales;
SELECT * FROM sales LIMIT 5;



----
select * from customers;
---
select * from sales;
---Join Between sales & customer

SELECT 
    s.order_id,
    s.order_date,
    s.product_category,
    s.region,
    s.quantity,
    s.revenue,
    s.profit,
    c.customer_name,
    c.segment,
    c.location
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id;
	
-----KPI – Total Revenue

SELECT 
    SUM(revenue) AS total_revenue 
FROM sales;


-----KPI – Total Profit

SELECT 
    SUM(profit) AS total_profit 
FROM sales;

---KPI – Profit Margin %
SELECT 
    (SUM(profit) / NULLIF(SUM(revenue), 0)) * 100 
    AS profit_margin_percentage
FROM sales;


---Average Order Value (FIXED)

SELECT 
    SUM(revenue) / COUNT(DISTINCT "order_id") 
    AS average_order_value
FROM sales;

-- customer Count
SELECT 
    COUNT(DISTINCT customer_id) AS customer_count
FROM customers;

--Time based 
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(revenue) AS monthly_revenue
FROM sales
GROUP BY year, month
ORDER BY year, month;


----yearly revenue

SELECT 
    DATE_TRUNC('year', order_date) AS year,
    SUM(revenue) AS yearly_revenue
FROM sales
GROUP BY year
ORDER BY year;


----Revenue by region


SELECT 
    region,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- Profit by Region
SELECT 
    region,
    SUM(profit) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_profit DESC;





