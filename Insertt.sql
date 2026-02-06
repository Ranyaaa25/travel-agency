-- ======================================
-- FASTTRAVEL DATABASE
-- INSERT DATA (ALTERNATIVE VERSION)
-- ======================================


-- ======================================
-- USERS
-- ======================================
INSERT INTO users (user_id, full_name, email, role) VALUES
(10, 'System Admin', 'sysadmin@fasttravel.com', 'ADMIN'),
(11, 'Travel Agent A', 'agent.a@fasttravel.com', 'AGENT'),
(12, 'Travel Agent B', 'agent.b@fasttravel.com', 'AGENT'),
(13, 'Alice Walker', 'alice.walker@email.com', 'CUSTOMER'),
(14, 'David Miller', 'david.miller@email.com', 'CUSTOMER'),
(15, 'Emma Wilson', 'emma.wilson@email.com', 'CUSTOMER')
ON CONFLICT DO NOTHING;


-- ======================================
-- TRAVEL AGENTS
-- ======================================
INSERT INTO travel_agents (agent_id, user_id) VALUES
(10, 11),
(11, 12)
ON CONFLICT DO NOTHING;


-- ======================================
-- CUSTOMERS
-- ======================================
INSERT INTO customers (customer_id, user_id, loyalty_member, loyalty_points) VALUES
(10, 13, true, 180),
(11, 14, false, 30),
(12, 15, true, 95)
ON CONFLICT DO NOTHING;


-- ======================================
-- FLIGHTS
-- ======================================
INSERT INTO flights (flight_id, airline, origin, destination, seat_class, price, capacity) VALUES
(10, 'British Airways', 'London', 'New York', 'Economy', 650, 280),
(11, 'Turkish Airlines', 'Istanbul', 'Rome', 'Business', 720, 190),
(12, 'Air France', 'Paris', 'Tokyo', 'First Class', 1200, 150)
ON CONFLICT DO NOTHING;


-- ======================================
-- ACCOMMODATIONS
-- ======================================
INSERT INTO accommodations (accommodation_id, name, location, room_type, price_per_night) VALUES
(10, 'Skyline Hotel', 'New York', 'Deluxe', 210),
(11, 'Central Suites', 'Rome', 'Standard', 120),
(12, 'Sunrise Resort', 'Tokyo', 'Suite', 300)
ON CONFLICT DO NOTHING;


-- ======================================
-- TAXI SERVICES
-- ======================================
INSERT INTO taxi_services (taxi_id, taxi_type, price, special_request) VALUES
(10, 'Private', 35, 'None'),
(11, 'Shared', 18, 'Extra Luggage'),
(12, 'Private', 40, 'Wheelchair Access')
ON CONFLICT DO NOTHING;


-- ======================================
-- BOOKINGS
-- ======================================
INSERT INTO bookings (
    booking_id,
    customer_id,
    flight_id,
    accommodation_id,
    taxi_id,
    booking_date,
    total_amount,
    payment_status
) VALUES
(10, 10, 10, 10, 10, CURRENT_DATE, 895, 'PAID'),
(11, 11, 11, 11, 11, CURRENT_DATE, 1120, 'PAID'),
(12, 12, 12, 12, 12, CURRENT_DATE, 1540, 'PAID')
ON CONFLICT DO NOTHING;


-- ======================================
-- PAYMENTS
-- ======================================
INSERT INTO payments (
    payment_id,
    booking_id,
    payment_method,
    amount,
    payment_date
) VALUES
(10, 10, 'Credit Card', 895, CURRENT_DATE),
(11, 11, 'Bank Transfer', 1120, CURRENT_DATE),
(12, 12, 'Credit Card', 1540, CURRENT_DATE)
ON CONFLICT DO NOTHING;


-- ======================================
-- FEEDBACK
-- ======================================
INSERT INTO feedback (feedback_id, booking_id, rating, comments) VALUES
(10, 10, 5, 'Outstanding travel experience'),
(11, 11, 4, 'Very smooth booking process'),
(12, 12, 5, 'Excellent service and support')
ON CONFLICT DO NOTHING;
