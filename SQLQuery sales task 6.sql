CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    revenue DECIMAL(10, 2) NOT NULL
);

INSERT INTO sales (order_id, order_date,revenue
) VALUES
(101, '2023-01-05', 120.50),
(102, '2023-01-15', 250.00),
(103, '2023-02-10', 300.00),
(104, '2023-02-18', 180.00),
(105, '2023-03-12', 450.00),
(106, '2023-03-22', 500.00),
(107, '2023-04-02', 600.00),
(108, '2023-04-25', 700.00),
(109, '2023-05-14', 800.00),
(110, '2023-05-30', 650.00);
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM
    sales
WHERE
    order_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;
