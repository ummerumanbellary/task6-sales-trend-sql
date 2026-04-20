
###Create the Table

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE,
    amount NUMERIC(10, 2),
    product_id INT
);


INSERT INTO orders (order_date, amount, product_id) VALUES
('2024-01-05', 1500.00, 101),
('2024-01-15', 2300.00, 102),
('2024-01-28', 1800.00, 101),
('2024-02-03', 3200.00, 103),
('2024-02-18', 2700.00, 102),
('2024-03-07', 4100.00, 101),
('2024-03-22', 1900.00, 103),
('2024-03-30', 2500.00, 102),
('2024-04-10', 3300.00, 101),
('2024-04-25', 2100.00, 103),
('2024-05-08', 5200.00, 102),
('2024-05-20', 1700.00, 101),
('2024-06-14', 4800.00, 103),
('2024-06-28', 3600.00, 102);   


SELECT * FROM orders 

##Monthly Revenue and Order Volume

SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY year, month
ORDER BY year, month;


## Top 3 Months by Sales
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;

##Filter a Specific Time Period 
SELECT
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-03-31'
GROUP BY month
ORDER BY month;

##