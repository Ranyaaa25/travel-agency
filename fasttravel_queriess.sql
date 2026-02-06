-- ======================================
-- FASTTRAVEL DATABASE
-- QUERY FILE (ALTERNATIVE VERSION)
-- ======================================


-- ======================================
-- 1. SIMPLE DATA CHECK
-- ======================================
SELECT user_id, full_name, role
FROM users;

SELECT customer_id, loyalty_member, loyalty_points
FROM customers;


-- ======================================
-- 2. CUSTOMER BOOKINGS SUMMARY (JOIN)
-- ======================================
SELECT
    u.full_name AS customer_name,
    b.booking_id,
    b.booking_date,
    b.total_amount
FROM users u
INNER JOIN customers c ON u.user_id = c.user_id
INNER JOIN bookings b ON c.customer_id = b.customer_id
ORDER BY b.total_amount DESC;


-- ======================================
-- 3. BOOKINGS WITH SERVICE DETAILS
-- ======================================
SELECT
    b.booking_id,
    f.airline,
    f.destination,
    a.name AS accommodation_name,
    t.taxi_type,
    b.payment_status
FROM bookings b
LEFT JOIN flights f ON b.flight_id = f.flight_id
LEFT JOIN accommodations a ON b.accommodation_id = a.accommodation_id
LEFT JOIN taxi_services t ON b.taxi_id = t.taxi_id;


-- ======================================
-- 4. REVENUE ANALYSIS
-- ======================================
SELECT
    p.payment_method,
    SUM(p.amount) AS total_revenue,
    COUNT(p.payment_id) AS number_of_payments
FROM payments p
GROUP BY p.payment_method
ORDER BY total_revenue DESC;


-- ======================================
-- 5. CUSTOMER BOOKING COUNT
-- ======================================
SELECT
    u.full_name,
    COUNT(b.booking_id) AS total_bookings
FROM users u
JOIN customers c ON u.user_id = c.user_id
LEFT JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY u.full_name;


-- ======================================
-- 6. CASE STATEMENT (CUSTOMER TYPE)
-- ======================================
SELECT
    c.customer_id,
    u.full_name,
    c.loyalty_points,
    CASE
        WHEN c.loyalty_points >= 150 THEN 'Gold Customer'
        WHEN c.loyalty_points >= 50 THEN 'Silver Customer'
        ELSE 'Standard Customer'
    END AS customer_category
FROM customers c
JOIN users u ON c.user_id = u.user_id;


-- ======================================
-- 7. AGGREGATE STATISTICS
-- ======================================
SELECT
    MIN(total_amount) AS minimum_booking,
    MAX(total_amount) AS maximum_booking,
    AVG(total_amount) AS average_booking
FROM bookings;


-- ======================================
-- 8. TRANSACTION CONTROL (ACID DEMO)
-- ======================================
BEGIN;

INSERT INTO payments (payment_id, booking_id, payment_method, amount, payment_date)
VALUES (99, 1, 'Test Payment', 999, CURRENT_DATE);

-- Cancel operation to preserve consistency
ROLLBACK;


-- ======================================
-- 9. FINAL CHECK (DATA UNCHANGED)
-- ======================================
SELECT * FROM payments;
