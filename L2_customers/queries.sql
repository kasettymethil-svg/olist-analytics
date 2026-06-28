Q6 — Each customer: total orders and total spend
sqlSELECT c.customer_id,
    COUNT(DISTINCT o.order_id) AS total_count,
    SUM(t.price + t.freight_value) AS total_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_id
ORDER BY 3 DESC;

Q7 — Highest spending customer
sqlWITH max_spend AS (
    SELECT c.customer_id,
        COUNT(DISTINCT o.order_id) AS total_count,
        SUM(t.price + t.freight_value) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY c.customer_id
)
SELECT * FROM max_spend
WHERE total_spend = (SELECT MAX(total_spend) FROM max_spend);

Q8 — Customers with more than 1 order
sqlSELECT customer_id, COUNT(order_id) AS total_count
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

Q9 — Customers who never received a delivered order
sqlSELECT c.customer_id
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
    AND o.order_status = 'delivered'
);

Q10 — Rank customers by total spend
sqlWITH cust_spend AS (
    SELECT c.customer_id,
        SUM(t.price + t.freight_value) AS total_spend
    FROM customeors c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY c.customer_id
)
SELECT *, RANK() OVER (ORDER BY total_spend DESC) AS rnk
FROM cust_spend;
