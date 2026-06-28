L9 — AE Style (Q41-Q45)


Q41 — Customer summary table
sqlSELECT c.customer_id,
    MIN(o.order_purchase_timestamp) AS first_order_date,
    MAX(o.order_purchase_timestamp) AS latest_order_date,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(t.price + t.freight_value) AS total_spend,
    SUM(t.price + t.freight_value) / COUNT(DISTINCT o.order_id) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_id;


Q42 — Seller summary table
sqlSELECT seller_id,
    COUNT(DISTINCT product_id) AS products_sold,
    COUNT(order_item_id) AS items_sold,
    SUM(price + freight_value) AS revenue
FROM order_items
GROUP BY 1;


Q43 — Monthly KPI table
sqlSELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    COUNT(DISTINCT o.order_id) AS orders,
    COUNT(DISTINCT o.customer_id) AS customers,
    SUM(t.price + t.freight_value) AS revenue,
    SUM(t.price + t.freight_value) / COUNT(DISTINCT o.order_id) AS avg_order_value
FROM orders o
JOIN order_items t ON o.order_id = t.order_id
GROUP BY 1
ORDER BY 1;


Q44 — Customer segmentation
sqlWITH class_rev AS (
    SELECT c.customer_id,
        SUM(t.price + t.freight_value) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY 1
),
avg_spend AS (
    SELECT *, AVG(total_spend) OVER() AS avg_rev
    FROM class_rev
)
SELECT *,
    CASE
        WHEN total_spend > avg_rev * 1.5 THEN 'High Value'
        WHEN total_spend >= avg_rev THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM avg_spend;


Q45 — Repeat vs new customers
sqlWITH repeat_order AS (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    GROUP BY 1
)
SELECT *,
    CASE
        WHEN order_count <= 1 THEN 'New'
        WHEN order_count > 1 THEN 'Repeat'
    END AS repetition
FROM repeat_order
ORDER BY 1;
