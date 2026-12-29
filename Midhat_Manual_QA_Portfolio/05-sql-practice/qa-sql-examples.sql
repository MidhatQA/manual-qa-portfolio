-- Fictional example schema. Adapt syntax to your database engine.
-- users(user_id, full_name, email, status)
-- orders(order_id, user_id, total_amount, status, created_at)
-- order_items(item_id, order_id, product_id, quantity, unit_price)

-- Find duplicate emails
SELECT email, COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- Check orders for one demo user
SELECT order_id, total_amount, status, created_at
FROM orders
WHERE user_id = 1001
ORDER BY created_at DESC;

-- Reconcile order total with item totals
SELECT oi.order_id, SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM order_items oi
GROUP BY oi.order_id;

-- Find orders whose stored total differs from calculated item total
SELECT o.order_id, o.total_amount, SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.quantity * oi.unit_price);
