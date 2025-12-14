
-- Customer Behavior Report
WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT OrderID) AS order_count
    FROM amazon_sales
    WHERE OrderStatus = 'Completed'
    GROUP BY CustomerID
)
SELECT
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) * 1.0
        / COUNT(DISTINCT CustomerID) AS repeat_rate
FROM customer_orders;
