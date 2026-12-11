-- 60-day demand forecast per SKU (sample schema, no company data)
-- forecast = 70% last-60-day demand + 30% last-180-day demand scaled to 60 days
WITH demand AS (
    SELECT sku,
        SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '60 days' THEN units ELSE 0 END) AS last_60d,
        SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '180 days' THEN units ELSE 0 END) AS last_180d
    FROM sales
    GROUP BY sku
)
SELECT sku, last_60d, last_180d,
       ROUND(0.7 * last_60d + 0.3 * (last_180d / 3.0)) AS forecast_60d
FROM demand
ORDER BY forecast_60d DESC;
