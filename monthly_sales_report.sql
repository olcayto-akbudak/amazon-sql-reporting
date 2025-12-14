
-- Monthly Sales Performance Report
WITH monthly_sales AS (
    SELECT
        YEAR(OrderDate) AS year,
        MONTH(OrderDate) AS month,
        SUM(TotalAmount) AS total_revenue,
        COUNT(DISTINCT OrderID) AS total_orders,
        COUNT(DISTINCT CustomerID) AS active_customers
    FROM amazon_sales
    WHERE OrderStatus = 'Completed'
    GROUP BY YEAR(OrderDate), MONTH(OrderDate)
)
SELECT
    year,
    month,
    total_revenue,
    total_orders,
    active_customers,
    total_revenue / NULLIF(total_orders, 0) AS avg_order_value
FROM monthly_sales
ORDER BY year, month;
