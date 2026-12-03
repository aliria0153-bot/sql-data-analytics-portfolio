SELECT c.first_name || ' ' || c.last_name AS customer,
       c.country,
       COUNT(i.invoice_id) AS num_orders,
       SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i ON i.customer_id = c.customer_id
WHERE c.customer_id = 59
GROUP BY c.customer_id, c.first_name, c.last_name, c.country;
