-- 1. Revenue per Order
SELECT 
    o.order_id,
    o.order_date,
    SUM(p.price * oi.quantity) AS order_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, o.order_date
ORDER BY o.order_date;


-- 2. Revenue per Customer
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(p.price * oi.quantity) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_revenue DESC;


-- 3. Customer Revenue Ranking
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(p.price * oi.quantity) AS total_revenue,
    RANK() OVER (ORDER BY SUM(p.price * oi.quantity) DESC) AS revenue_rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name;


-- 4. Top Products by Revenue
SELECT 
    p.product_name,
    SUM(p.price * oi.quantity) AS product_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY product_revenue DESC;


-- 5. Customers with No Purchases
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COALESCE(SUM(p.price * oi.quantity), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_revenue DESC;