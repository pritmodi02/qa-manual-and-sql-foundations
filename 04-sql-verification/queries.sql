-- =====================================================================
-- SQL Verification Queries for E-Commerce QA Testing
-- Author: Prit Modi
-- Repository: qa-manual-and-sql-foundations
-- =====================================================================

-- 1. Verify User Registration (UI -> Database)
-- Expected: 1 row returned with matching email and active status
SELECT id, name, email, status, created_at
FROM users
WHERE email = 'testuser@example.com';

-- 2. Verify Product Deletion (Hard Delete)
-- Expected: 0 rows returned after DELETE API call
SELECT *
FROM products
WHERE id = 42;

-- 3. Verify Orders Placed by Each User (INNER JOIN)
-- Expected: Only users who have placed at least one order appear
SELECT u.id AS user_id, u.email, o.id AS order_id, o.total_amount, o.status
FROM users u
INNER JOIN orders o ON u.id = o.user_id
ORDER BY o.created_at DESC;

-- 4. Find Registered Users Who Have Never Placed an Order (LEFT JOIN)
-- Expected: Identifies drop-off / inactive accounts where order_id IS NULL
SELECT u.id AS user_id, u.email, o.id AS order_id
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- 5. Detect Duplicate User Emails (Data Integrity Check)
-- Expected: 0 rows returned (emails must be unique)
SELECT email, COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;
