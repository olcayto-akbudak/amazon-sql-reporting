
-- Category Performance Report
SELECT
    Category,
    SUM(TotalAmount) AS revenue,
    SUM(Quantity) AS total_quantity,
    COUNT(DISTINCT OrderID) AS orders
FROM amazon_sales
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY revenue DESC;
