
-- Yearly Sales and YoY Growth
WITH yearly_sales AS (
    SELECT
        YEAR(OrderDate) AS year,
        SUM(TotalAmount) AS revenue
    FROM amazon_sales
    WHERE OrderStatus = 'Completed'
    GROUP BY YEAR(OrderDate)
)
SELECT
    year,
    revenue,
    revenue - LAG(revenue) OVER (ORDER BY year) AS yoy_diff,
    (revenue - LAG(revenue) OVER (ORDER BY year))
        / NULLIF(LAG(revenue) OVER (ORDER BY year), 0) * 100 AS yoy_growth_pct
FROM yearly_sales;
