\copy raw.customers FROM 'data/raw/olist_customers_dataset.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

SELECT customer_id,
		COUNT(customer_id)
FROM	raw.customers
GROUP BY customer_id
HAVING COUNT(customer_id)>1;



WITH repeat_customers AS (SELECT customer_unique_id,
		COUNT(*) AS order_count
FROM	raw.customers
GROUP BY customer_unique_id
HAVING COUNT(*)>1)
SELECT COUNT(*) AS repeat_customer_count,
SUM(order_count) AS total_orders_by_repeated_customers
FROM repeat_customers;


SELECT COUNT(*)-COUNT(customer_zip_code_prefix) AS null_values
FROM raw.customers;


SELECT COUNT(*) AS empty_zip
FROM   raw.customers
WHERE  TRIM(customer_zip_code_prefix) = '';
