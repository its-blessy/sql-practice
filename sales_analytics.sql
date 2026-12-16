-- ============================================================================
-- File: sales_analytics.sql
-- Description: E-commerce order schema, sample data, view, and sales reports
-- Dialect: Standard SQL (Compatible with MySQL, PostgreSQL, SQLite)
-- ============================================================================

-- 1. Create Customers and Orders tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    order_status VARCHAR(20) DEFAULT 'Completed',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert sample records
INSERT INTO customers (customer_id, full_name, city) VALUES
(1, 'Arun Kumar', 'Chennai'),
(2, 'Priya Nair', 'Bengaluru'),
(3, 'Karthik Raja', 'Coimbatore');

INSERT INTO orders (order_id, customer_id, product_name, amount, order_status) VALUES
(501, 1, 'Mechanical Keyboard', 4500.00, 'Completed'),
(502, 1, 'USB-C Hub', 1800.00, 'Completed'),
(503, 2, '27-inch Monitor', 18500.00, 'Completed'),
(504, 3, 'Wireless Mouse', 1200.00, 'Cancelled'),
(505, 2, 'Laptop Stand', 2200.00, 'Completed');

-- 3. Create a reusable View for completed sales
CREATE VIEW completed_sales AS
SELECT 
    o.order_id,
    c.full_name,
    c.city,
    o.product_name,
    o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Completed';

-- 4. Analytical Query: Total spend and customer tier
SELECT 
    full_name,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_spent,
    CASE 
        WHEN SUM(amount) >= 10000 THEN 'Gold'
        ELSE 'Standard'
    END AS customer_tier
FROM completed_sales
GROUP BY full_name
ORDER BY total_spent DESC;
