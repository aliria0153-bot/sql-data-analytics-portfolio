SELECT t.name AS track,
       SUM(il.quantity) AS units_sold
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
GROUP BY t.track_id, t.name
ORDER BY units_sold DESC
LIMIT 10;
