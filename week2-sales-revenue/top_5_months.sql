SELECT EXTRACT (YEAR FROM invoice_date) AS invoice_year,
       EXTRACT (MONTH FROM invoice_date) AS invoice_month,
       SUM (total) AS revenue
FROM invoice
GROUP BY invoice_year, invoice_month
ORDER BY revenue DESC
LIMIT 5;
