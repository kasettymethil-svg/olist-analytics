Q15 — Revenue per product
sqlSELECT product_id, SUM(price + freight_value) AS revenue
FROM order_items
GROUP BY 1
ORDER BY 2 DESC;

Q16 — Top 5 products by revenue
sqlWITH top_revenue AS (
    SELECT product_id, SUM(price + freight_value) AS revenue
    FROM order_items
    GROUP BY 1
)
SELECT * FROM (
    SELECT *, DENSE_RANK() OVER (ORDER BY revenue DESC) AS rnk
    FROM top_revenue
) ranked
WHERE rnk <= 5;

Q17 — Top 5 products by quantity sold
sqlWITH top_quantity AS (
    SELECT product_id, COUNT(*) AS quantity
    FROM order_items
    GROUP BY 1
)
SELECT * FROM (
    SELECT *, DENSE_RANK() OVER (ORDER BY quantity DESC) AS rnk
    FROM top_quantity
) ranked
WHERE rnk <= 5;

Q18 — Products sold by multiple sellers
sqlSELECT product_id, COUNT(DISTINCT seller_id) AS seller_count
FROM order_items
GROUP BY 2
HAVING COUNT(DISTINCT seller_id) > 1;

Q19 — Products sold only once
sqlSELECT product_id, COUNT(*) AS times_sold
FROM order_items
GROUP BY 1
HAVING COUNT(order_item_id) = 1;
