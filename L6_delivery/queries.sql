L6 — Delivery Analytics (Q25-Q29)

Q25 — Average delivery time
sqlSELECT AVG(order_delivered_customer_date::date - order_purchase_timestamp::date) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


Q26 — Orders delivered late
sqlSELECT order_id,
    (order_delivered_customer_date::date - order_estimated_delivery_date::date) AS days_late
FROM orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;


Q27 — Average delay by customer
sqlSELECT customer_id,
    AVG(order_delivered_customer_date::date - order_estimated_delivery_date::date) AS avg_delay
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
AND order_delivered_customer_date > order_estimated_delivery_date
GROUP BY 1;


Q28 — Month with highest average delivery time
sqlSELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,
    AVG(order_delivered_customer_date::date - order_purchase_timestamp::date) AS avg_delivery
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;


Q29 — Orders delivered faster than average
sqlWITH avg_days AS (
    SELECT order_id,
        order_delivered_customer_date::date - order_purchase_timestamp::date AS days
    FROM orders
    WHERE order_delivered_customer_date IS NOT NULL
)
SELECT * FROM (
    SELECT order_id, days,
        AVG(days) OVER() AS avg_time
    FROM avg_days
) t
WHERE days < avg_time;
