-- CREATE VIEW cohorts AS
-- SELECT customer_id, MIN(activity_month) AS cohort_month
-- FROM clean_orders
-- GROUP BY customer_id;

SELECT COUNT(DISTINCT customer_id)
FROM retail_raw
WHERE customer_id NOT IN
        (SELECT customer_id
         FROM cohorts);


SELECT customer_id,
       COUNT(*) AS total_rows,
       COUNT(*) FILTER (
                        WHERE invoice_no LIKE 'C%') AS cancellations,
       COUNT(*) FILTER (
                        WHERE quantity <= 0) AS non_positive_qty,
       COUNT(*) FILTER (
                        WHERE unit_price <= 0) AS non_positive_price
FROM retail_raw
WHERE customer_id NOT IN
        (SELECT customer_id
         FROM cohorts)
GROUP BY customer_id
ORDER BY total_rows DESC;


SELECT COUNT(*)
FROM cohorts;