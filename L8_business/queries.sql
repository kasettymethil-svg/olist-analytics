L8 — Business Questions (Q36-Q40)


Q36 — City with highest revenue
sqlWITH city_revenue AS (
    SELECT c.customer_city,
        SUM(t.price + t.freight_value) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY 1
),
ranked_city AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY revenue DESC) AS rnk
    FROM city_revenue
)
SELECT * FROM ranked_city WHERE rnk = 1;


Q37 — Revenue by state
sqlSELECT c.customer_state,
    SUM(t.price + t.freight_value) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY 1
ORDER BY 2 DESC;


Q38 — Top state by average order value
sqlWITH order_totals AS (
    SELECT c.customer_state,
        o.order_id,
        SUM(t.price) AS order_value
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY o.order_id, c.customer_state
)
SELECT customer_state, AVG(order_value) AS avg_order_value
FROM order_totals
GROUP BY customer_state
ORDER BY avg_order_value DESC
LIMIT 1;


Q39 — City with highest customer count
sqlSELECT customer_city, COUNT(*) AS customer_count
FROM customers
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;


Q40 — Average customer spend by state
sqlWITH customer_spend AS (
    SELECT c.customer_id, c.customer_state,
        SUM(t.price) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY c.customer_id, c.customer_state
)
SELECT customer_state,
    AVG(total_spend) AS avg_customer_spend
FROM customer_spend
GROUP BY customer_state
ORDER BY avg_customer_spend DESC;
