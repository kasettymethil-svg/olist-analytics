L7 — Window Functions (Q30-Q35)

Q30 — Rank customers by spend
sqlWITH cust_spend AS (
    SELECT c.customer_id,
        SUM(t.price + t.freight_value) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items t ON o.order_id = t.order_id
    GROUP BY c.customer_id
)
SELECT *, DENSE_RANK() OVER (ORDER BY total_spend DESC) AS rnk
FROM cust_spend;


Q31 — Rank sellers by revenue
sqlWITH seller_revenue AS (
    SELECT seller_id, SUM(price + freight_value) AS rev
    FROM order_items
    GROUP BY 1
)
SELECT seller_id, rev,
    DENSE_RANK() OVER (ORDER BY rev DESC) AS seller_rank
FROM seller_revenue;


Q32 — Highest revenue product per seller
sqlWITH min_max AS (
    SELECT seller_id, product_id,
        SUM(price + freight_value) AS rev
    FROM order_items
    GROUP BY 1, 2
)
SELECT seller_id, product_id, rev,
    DENSE_RANK() OVER (PARTITION BY seller_id ORDER BY rev DESC) AS sel_rank
FROM min_max;


Q33 — Top product within each seller
sqlWITH max_rev_per_seller AS (
    SELECT seller_id, product_id,
        SUM(price + freight_value) AS rev
    FROM order_items
    GROUP BY 1, 2
)
SELECT * FROM (
    SELECT seller_id, product_id, rev,
        DENSE_RANK() OVER (PARTITION BY seller_id ORDER BY rev DESC) AS sel_rank
    FROM max_rev_per_seller
) ranked
WHERE sel_rank = 1;


Q34 — Each customer's first order
sqlWITH cust_order AS (
    SELECT customer_id, order_id, order_purchase_timestamp
    FROM orders
)
SELECT * FROM (
    SELECT customer_id, order_id, order_purchase_timestamp,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_purchase_timestamp) AS r
    FROM cust_order
) ranked
WHERE r = 1;


Q35 — Each customer's latest order
sqlWITH cust_order AS (
    SELECT customer_id, order_id, order_purchase_timestamp
    FROM orders
)
SELECT * FROM (
    SELECT customer_id, order_id, order_purchase_timestamp,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_purchase_timestamp DESC) AS r
    FROM cust_order
) ranked
WHERE r = 1;
