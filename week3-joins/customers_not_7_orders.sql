SELECT customer_id, COUNT(*) AS num_orders
FROM invoice
GROUP BY customer_id
HAVING COUNT(*) <> 7;
