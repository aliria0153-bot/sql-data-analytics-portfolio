SELECT billing_country, SUM(total) AS total_revenue
FROM invoice
GROUP BY billing_country
ORDER BY total_revenue DESC;

SELECT EXTRACT(YEAR FROM invoice_date) AS invoice_year,
       SUM(total) AS revenue
FROM invoice
GROUP BY invoice_year
ORDER BY invoice_year;
