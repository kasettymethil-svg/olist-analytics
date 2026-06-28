L5 — Time Series Analytics (Q20-Q24)

Q20 — Monthly revenue trend
sqlSELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    SUM(t.price + t.freight_value) AS revenue
FROM orders o
JOIN order_items t ON o.order_id = t.order_id
GROUP BY 1
ORDER BY 1;

Q21 — Monthly order count trend
sqlSELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    COUNT(DISTINCT o.order_id) AS order_count
FROM orders o
JOIN order_items t ON o.order_id = t.order_id
GROUP BY 1
ORDER BY 1;


Q22 — Month over Month revenue growth
sqlWITH revenue_trend AS (
    SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
        SUM(t.price + t.freight_value) AS revenue
    FROM orders o
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY 1
)
SELECT month, revenue,
    LAG(revenue, 1) OVER (ORDER BY month) AS prev_month_revenue,
    revenue - LAG(revenue) OVER (ORDER BY month) AS mom_change
FROM revenue_trend;


Q23 — Running revenue total by month
sqlWITH month_revenue AS (
    SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
        SUM(t.price + t.freight_value) AS revenue
    FROM orders o
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY 1
)
SELECT month, revenue,
    SUM(revenue) OVER (ORDER BY month) AS running_total
FROM month_revenue;


Q24 — 3-Month moving average revenue
sqlWITH month_avg AS (
    SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
        SUM(t.price + t.freight_value) AS revenue
    FROM orders o
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY 1
)
SELECT month, revenue,
    AVG(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_3m
FROM month_avg;
