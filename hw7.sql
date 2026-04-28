USE mydb;


-- 1. Extract year, month, day
SELECT 
    id,
    date,
    YEAR(date) AS year,
    MONTH(date) AS month,
    DAY(date) AS day
FROM orders;


-- 2. Add one day to date
SELECT 
    id,
    date,
    DATE_ADD(date, INTERVAL 1 DAY) AS next_day
FROM orders;


-- 3. Convert date to timestamp (seconds since epoch)
SELECT 
    id,
    date,
    UNIX_TIMESTAMP(date) AS timestamp_value
FROM orders;


-- 4. Count rows within date range
SELECT 
    COUNT(*) AS total_rows
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' 
               AND '1996-10-08 00:00:00';


-- 5. Create JSON object
SELECT 
    id,
    date,
    JSON_OBJECT(
        'id', id,
        'date', date
    ) AS json_data
FROM orders;
