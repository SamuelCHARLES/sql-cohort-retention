-- CREATE VIEW activity AS
-- SELECT a.customer_id,
--        a.cohort_month,
--        ((DATE_PART('year', b.activity_month) - DATE_PART('year', a.cohort_month)) * 12 + (DATE_PART('month', b.activity_month) - DATE_PART('month', a.cohort_month)))::int AS period_number
-- FROM cohorts a
-- JOIN clean_orders b ON a.customer_id = b.customer_id;

SELECT period_number,
       COUNT(DISTINCT customer_id) AS rows
FROM activity
GROUP BY period_number
ORDER BY period_number;

-- CREATE VIEW cohort_retention AS
-- SELECT
--   a.cohort_month,
--   a.period_number,
--   cs.cohort_size,
--   COUNT(DISTINCT a.customer_id) AS active_users,
--   ROUND(100.0 * COUNT(DISTINCT a.customer_id) / cs.cohort_size, 1) AS retention_pct
-- FROM activity a
-- JOIN (
--   SELECT cohort_month, COUNT(*) AS cohort_size
--   FROM cohorts
--   GROUP BY cohort_month
-- ) cs ON a.cohort_month = cs.cohort_month
-- GROUP BY a.cohort_month, a.period_number, cs.cohort_size;

SELECT *
FROM cohort_retention;


SELECT cohort_month,
       cohort_size,
       MAX(retention_pct) FILTER (
                                  WHERE period_number = 11) AS m11,
       MAX(retention_pct) FILTER (
                                  WHERE period_number = 12) AS m12
FROM cohort_retention
WHERE cohort_month >= DATE '2010-01-01'
GROUP BY cohort_month,
         cohort_size
ORDER BY cohort_month;


SELECT cohort_month,
       (cohort_month + (period_number * INTERVAL '1 month'))::date AS calendar_month,
       retention_pct
FROM cohort_retention
WHERE cohort_month IN (DATE '2010-02-01', DATE '2010-05-01', DATE '2010-08-01')
ORDER BY cohort_month,
         calendar_month;