Q1 — How many orders in each status?
sqlSELECT COUNT(*), order_status 
FROM orders 
GROUP BY order_status;

Q2 — How many unique customers placed orders?
sqlSELECT COUNT(DISTINCT customer_id) 
FROM orders;

Q3 — Total revenue generated?
sqlSELECT SUM(price + freight_value) AS revenue 
FROM order_items;

Q4 — Average order value?
sqlWITH revenue AS (
    SELECT order_id, SUM(price + freight_value) AS rev 
    FROM order_items 
    GROUP BY 1
)
SELECT ROUND(AVG(rev), 3) FROM revenue;

Q5 — Which month had highest revenue?
sqlWITH month_revenue AS (
    SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS m,
        SUM(t.price + t.freight_value) AS rev
    FROM orders o
    JOIN order_items t ON t.order_id = o.order_id
    GROUP BY 1
)
SELECT * FROM month_revenue 
WHERE rev = (SELECT MAX(rev) FROM month_revenue);
