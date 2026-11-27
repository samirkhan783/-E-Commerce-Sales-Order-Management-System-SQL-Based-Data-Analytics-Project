SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;

SELECT * FROM shipping;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT COUNT(*) AS count_total
FROM orders;
SELECT COUNT(DISTINCT city) AS total_unique_cities
FROM customers;
 SELECT COUNT(DISTINCT customer_name ) AS total_unique_cities
FROM customers;
SELECT *
FROM customers
WHERE gender='Male'
SELECT *
FROM customers
WHERE state='Bihar';
SELECT *
FROM customers
WHERE price>5000
SELECT  COUNT(DISTINCT product_name) AS Unique_Product_Categorie
FROM products
SELECT category, COUNT(product_name) AS total_products
FROM products
GROUP BY category;
SELECT *
FROM orders
WHERE order_source='Mobile App'
SELECT *
FROM orders
WHERE order_status='Delivered'
SELECT *
FROM orders 
WHERE order_status='pending'
SELECT COUNT(*)AS total_pending
FROM orders
WHERE order_status='Pending'
 SELECT order_status,COUNT(*) AS total_status
 FROM orders
 GROUP BY order_status;
 SELECT*
 FROM products
 ORDER BY price ASC;
 SELECT *
 FROM products
 ORDER BY PRICE DESC
 SELECT *
 FROM products
 ORDER BY PRICE ASC
 LIMIT 1;
SELECT DISTINCT city
FROM customers;
 SELECT city,COUNT(city) AS total_city
 FROM customers
 GROUP BY city
 HAVING  COUNT(city)>1;
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT order_id, COUNT(*) AS total_payments
FROM payments
GROUP BY order_id
HAVING COUNT(*) > 1; 
SELECT category, price, COUNT(*) AS total_products
FROM products
GROUP BY category, price
HAVING COUNT(*) > 1;
SELECT city, COUNT(*) AS total
FROM customers
GROUP BY city;
SELECT category, COUNT(*) AS total
FROM products
GROUP BY category
SELECT category, COUNT(product_id) AS total_products
FROM products
GROUP BY category;
SELECT category, AVG(price) AS total_avg
FROM products
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
SELECT payment_method, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;
SELECT payment_method, COUNT(*) AS total_payments
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method;
SELECT payment_method, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method
HAVING COUNT(*) > 1;
SELECT product_id,SUM(quantity) AS total_sold_quantity
FROM order_items
GROUP BY product_id;
SELECT payment_status, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;
SELECT c.customer_name,o.order_date
FROM Customers AS c
INNER JOIN Orders AS o
ON c.customer_id=o.customer_id
SELECT product_name,quantity
FROM products AS p
INNER JOIN order_items AS oi
ON p.product_id=oi.product_id;
SELECT *
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id=o.customer_id
SELECT 
    c.customer_name,
    o.order_id,
    p.amount
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
INNER JOIN payments AS p
ON o.order_id = p.order_id;
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id=o.customer_id
WHERE order_status='Cancelled';
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity,
    p.price,
    (oi.quantity * p.price) AS total_amount
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products AS p
ON oi.product_id = p.product_id;
SELECT *
FROM orders AS o
INNER JOIN payments AS p
ON o.order_id = p.order_id
INNER JOIN shipping AS s
ON o.order_id = s.order_id
SELECT COUNT(o.order_id) AS total_order
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
SELECT 
    p.product_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM products AS p
INNER JOIN order_items AS o
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;
SELECT 
    o.order_id,
    o.order_status,
    p.payment_id,
    p.amount,
    p.payment_status,
    p.payment_method
FROM orders AS o
INNER JOIN payments AS p
ON o.order_id = p.order_id
WHERE o.order_status = 'Cancelled';
SELECT
    p.product_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM products AS p
INNER JOIN order_items AS o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 1;
SELECT
    o.order_id,
    SUM(oi.quantity * p.price) AS total_amount
FROM orders AS o
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products AS p
ON oi.product_id = p.product_id
GROUP BY o.order_id
ORDER BY total_amount DESC;
SELECT
    product_name,
    price,
    CASE
        WHEN price >= 10000 THEN 'Expensive'
        WHEN price >= 5000 THEN 'Medium'
        ELSE 'Cheap'
    END AS price_category
FROM products;
SELECT *
FROM orders
WHERE order_date >= '2025-07-01'
AND order_date < '2025-08-01';
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
WITH product_rank AS (
    SELECT
        product_name,
        category,
        price,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY price DESC
        ) AS product_rank
    FROM products
)
SELECT *
FROM product_rank
WHERE product_rank <= 3;
SELECT
    customer_id,
    order_id,
    order_date,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS order_rank
FROM orders;
WITH product_revenue AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(o.quantity * p.price) AS total_revenue
    FROM products AS p
    INNER JOIN order_items AS o
    ON p.product_id = o.product_id
    GROUP BY p.product_id, p.product_name
),
revenue_rank AS (
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM product_revenue
)
SELECT *
FROM revenue_rank
WHERE product_rank <= 5;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spending
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products AS p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_revenue
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products AS p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;
SELECT
    DATE_TRUNC('month', o.order_date) AS order_month,
    SUM(oi.quantity * p.price) AS total_revenue
FROM orders AS o
INNER JOIN order_items AS oi
ON o.order_id = oi.order_id
INNER JOIN products AS p
ON oi.product_id = p.product_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;
WITH order_revenue AS (
    SELECT
        o.order_id,
        o.order_date,
        SUM(oi.quantity * p.price) AS current_revenue
    FROM orders AS o
    INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
    INNER JOIN products AS p
    ON oi.product_id = p.product_id
    GROUP BY o.order_id, o.order_date
)
SELECT
    order_id,
    order_date,
    current_revenue,
    LAG(current_revenue) OVER (
        ORDER BY order_date, order_id
    ) AS previous_revenue
FROM order_revenue;
WITH sales AS (
    SELECT
        SUM(oi.quantity * p.price) AS total_revenue
    FROM order_items AS oi
    INNER JOIN products AS p
    ON oi.product_id = p.product_id
),
top_product AS (
    SELECT
        p.product_name,
        SUM(oi.quantity) AS total_quantity
    FROM products AS p
    INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
    ORDER BY total_quantity DESC
    LIMIT 1
)
SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT total_revenue FROM sales) AS total_revenue,
    (SELECT COUNT(*) FROM payments
     WHERE payment_status = 'Paid') AS paid_payments,
    (SELECT COUNT(*) FROM payments
     WHERE payment_status = 'Pending') AS pending_payments,
    (SELECT COUNT(*) FROM orders
     WHERE order_status = 'Cancelled') AS cancelled_orders,
    (SELECT product_name FROM top_product) AS top_selling_product;
