
-- Select the SALES database
USE SALES;

-- Retrieve all records from the customers table
SELECT *
FROM customers;

-- Count the total number of records in the customers table
SELECT COUNT(*)
FROM customers;

-- Retrieve all transactions for a specific market code
SELECT *
FROM transactions
WHERE market_code = 'Mark001';

-- Retrieve distinct product codes for a specific market
SELECT DISTINCT product_code
FROM transactions
WHERE market_code = 'Mark001';

-- Retrieve all transactions where the currency is USD
SELECT *
FROM transactions
WHERE currency = 'USD';

-- Join transactions with date table and retrieve all records for the year 2020
SELECT transactions.*, date.*
FROM transactions
INNER JOIN date ON transactions.order_date = date.date
WHERE date.year = 2020;

-- Sum of sales_amount for 2020 where currency is INR or USD
SELECT SUM(transactions.sales_amount)
FROM transactions
INNER JOIN date ON transactions.order_date = date.date
WHERE date.year = 2020
  AND (transactions.currency = 'INR' OR transactions.currency = 'USD');

-- Sum of sales_amount for January 2020 where currency is INR or USD
SELECT SUM(transactions.sales_amount)
FROM transactions
INNER JOIN date ON transactions.order_date = date.date
WHERE date.year = 2020
  AND date.month_name = 'January'
  AND (transactions.currency = 'INR' OR transactions.currency = 'USD');

-- Sum of sales_amount for 2020 for a specific market
SELECT SUM(transactions.sales_amount)
FROM transactions
INNER JOIN date ON transactions.order_date = date.date
WHERE date.year = 2020
  AND transactions.market_code = 'Mark001';

