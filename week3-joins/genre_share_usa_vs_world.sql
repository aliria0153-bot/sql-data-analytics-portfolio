SELECT SUM(il.quantity) AS usa_units
FROM invoice i
JOIN invoice_line il ON il.invoice_id = i.invoice_id
WHERE i.billing_country = 'USA';

SELECT SUM(il.quantity) AS rock_units
FROM invoice_line il
JOIN track t ON il.track_id = t.track_id
JOIN genre g ON t.genre_id = g.genre_id
WHERE g.name = 'Rock';
