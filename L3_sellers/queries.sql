Q11 — Each seller: items sold and revenue
sqlSELECT seller_id,
    COUNT(order_item_id) AS items_sold,
    SUM(price + freight_value) AS revenue
FROM order_items
GROUP BY 1;

Q12 — Top 3 sellers by revenue
sqlWITH top_rev AS (
    SELECT seller_id,
        SUM(price + freight_value) AS revenue
    FROM order_items
    GROUP BY 1
)
SELECT * FROM (
    SELECT *, DENSE_RANK() OVER (ORDER BY revenue DESC) AS rnk
    FROM top_rev
) ranked
WHERE rnk <= 3;

Q13 — Top 3 sellers by items sold
sqlWITH seller_items AS (
    SELECT seller_id,
        COUNT(order_item_id) AS total_items
    FROM order_items
    GROUP BY seller_id
)
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER (ORDER BY total_items DESC) AS rn
    FROM seller_items
) x
WHERE rn <= 3;

Q14 — Seller with largest product variety
sqlSELECT seller_id, COUNT(DISTINCT product_id) AS product_variety
FROM order_items
GROUP BY 1
ORDER BY 2 DESC;
