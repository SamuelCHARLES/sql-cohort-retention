SELECT COUNT(*) FILTER (
                        WHERE customer_id IS NULL) AS no_customer_id,
       COUNT(*) FILTER (
                        WHERE invoice_no LIKE 'C%') AS cancellations,
       COUNT(*) FILTER (
                        WHERE quantity <= 0) AS non_positive_qty,
       COUNT(*) FILTER (
                        WHERE unit_price <= 0) AS non_positive_price,
       COUNT(*) AS total
FROM retail_raw;


SELECT COUNT(*) FILTER (
                        WHERE customer_id IS NULL) AS no_customer_id,
       COUNT(*) FILTER (
                        WHERE invoice_no LIKE 'C%'
                            OR quantity <= 0) AS cancellations,
       COUNT(*) FILTER (
                        WHERE unit_price <= 0) AS non_positive_price,
       COUNT(*) AS total
FROM retail_raw;


SELECT COUNT(*) AS excluded_rows
FROM retail_raw
WHERE customer_id IS NULL
    OR invoice_no LIKE 'C%'
    OR quantity <= 0
    OR unit_price <= 0;


SELECT stock_code,
       description,
       COUNT(*) AS row_count
FROM retail_raw
WHERE unit_price <= 0
GROUP BY stock_code,
         description
ORDER BY row_count DESC
LIMIT 30;


SELECT description,
       COUNT(*) AS row_count
FROM retail_raw
WHERE customer_id IS NULL
    OR invoice_no LIKE 'C%'
    OR quantity <= 0
    OR unit_price <= 0
GROUP BY description
ORDER BY row_count DESC
LIMIT 30;


SELECT description,
       COUNT(*) AS row_count
FROM retail_raw
WHERE unit_price <= 0
GROUP BY description
ORDER BY row_count DESC
LIMIT 30;

-- CREATE VIEW clean_orders AS
-- SELECT customer_id,
--       DATE_TRUNC('month', invoice_date)::date AS activity_month
-- FROM retail_raw
-- WHERE customer_id IS NOT NULL
--     AND invoice_no NOT LIKE 'C%'
--     AND quantity > 0
--     AND unit_price > 0;

SELECT COUNT(*)
FROM clean_orders;


SELECT customer_id,
       activity_month
FROM clean_orders;