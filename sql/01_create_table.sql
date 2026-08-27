-- 01_create_table.sql
-- Raw landing table for the UCI Online Retail II dataset.
--
-- Type choices:
--   customer_id is TEXT, not INT. It's an identifier, never used for
--   arithmetic, and Excel exports it as "13085.0".
--   unit_price is NUMERIC, not FLOAT. Floating-point money loses fractions
--   of a penny.

DROP TABLE IF EXISTS retail_raw CASCADE;

CREATE TABLE retail_raw (
  invoice_no   TEXT,
  stock_code   TEXT,
  description  TEXT,
  quantity     INT,
  invoice_date TIMESTAMP,
  unit_price   NUMERIC(10,2),
  customer_id  TEXT,
  country      TEXT
);


-- LOADING -- must be run from psql, not the VS Code extension.
-- \copy is a psql client command; the server has never heard of it.
--
--   SET datestyle TO 'ISO, DMY';
--   \copy retail_raw FROM 'C:\path\to\retail_2009.csv' WITH (FORMAT csv, HEADER true);
--   \copy retail_raw FROM 'C:\path\to\retail_2010.csv' WITH (FORMAT csv, HEADER true);
--
-- The datestyle line matters: dates in this file are day-first
-- (01/12/2009 is 1 December), and Postgres defaults to month-first.


-- Sanity check. Expect 1,067,371 rows, 5,942 customers, Dec 2009 - Dec 2011.
SELECT
  COUNT(*)                    AS total_rows,
  COUNT(DISTINCT customer_id) AS customers,
  MIN(invoice_date)           AS earliest,
  MAX(invoice_date)           AS latest
FROM retail_raw;


