-- Reorder quantity = forecast - (stock + WIP), only where positive
WITH forecast AS (
    SELECT sku,
        ROUND(0.7 * SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '60 days' THEN units ELSE 0 END)
            + 0.3 * (SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '180 days' THEN units ELSE 0 END) / 3.0)) AS forecast_60d
    FROM sales GROUP BY sku
)
SELECT f.sku, f.forecast_60d, i.stock, i.wip,
       GREATEST(0, f.forecast_60d - (i.stock + i.wip)) AS reorder_qty
FROM forecast f
JOIN inventory i ON i.sku = f.sku
WHERE f.forecast_60d > (i.stock + i.wip)
ORDER BY reorder_qty DESC;
