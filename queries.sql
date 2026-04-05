-- Sample Queries

-- Annual Revenue
SELECT YEAR(sale_date) AS year, SUM(revenue) AS total_revenue
FROM sales
GROUP BY YEAR(sale_date);

-- Top Products
SELECT p.product_name, SUM(s.revenue) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

-- Channel Analysis
SELECT channel, SUM(revenue) AS total_revenue
FROM sales
GROUP BY channel;
