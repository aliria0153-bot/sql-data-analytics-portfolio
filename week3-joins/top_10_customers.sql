SELECT c.first_name || ' ' || c.last_name AS customer,
       c.country,
       COUNT(i.invoice_id) AS num_orders,
       SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i ON i.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.country
ORDER BY total_spent DESC
LIMIT 10;
