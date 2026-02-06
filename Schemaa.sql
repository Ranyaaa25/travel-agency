-- ======================================
-- FASTTRAVEL DATABASE
-- SCHEMA (ALTERNATIVE VERSION)
-- ======================================
-- Purpose:
-- Clean re-runnable schema
-- Matches ER diagram
-- Different structure & constraint names
-- ======================================


-- ======================================
-- DROP TABLES
-- ======================================
DROP TABLE IF EXISTS feedback CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS bookings CASCADE;
DROP TABLE IF EXISTS taxi_services CASCADE;
DROP TABLE IF EXISTS accommodations CASCADE;
DROP TABLE IF EXISTS flights CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS travel_agents CASCADE;
DROP TABLE IF EXISTS users CASCADE;


-- ======================================
-- USERS
-- ======================================
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email VARCHAR(120) UNIQUE NOT NULL,
    full_name VARCHAR(120) NOT NULL,
    role VARCHAR(15) NOT NULL,
    CONSTRAINT chk_user_role
        CHECK (role IN ('ADMIN', 'AGENT', 'CUSTOMER'))
);


-- ======================================
-- CUSTOMERS
-- ======================================
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    loyalty_points INTEGER DEFAULT 0,
    loyalty_member BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_customer_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


-- ======================================
-- TRAVEL AGENTS
-- ======================================
CREATE TABLE travel_agents (
    agent_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    CONSTRAINT fk_agent_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


-- ======================================
-- FLIGHTS
-- ======================================
CREATE TABLE flights (
    flight_id INTEGER PRIMARY KEY,
    airline VARCHAR(100) NOT NULL,
    origin VARCHAR(80) NOT NULL,
    destination VARCHAR(80) NOT NULL,
    seat_class VARCHAR(40) NOT NULL,
    capacity INTEGER NOT NULL,
    price NUMERIC(10,2) NOT NULL
);


-- ======================================
-- ACCOMMODATIONS
-- ======================================
CREATE TABLE accommodations (
    accommodation_id INTEGER PRIMARY KEY,
    location VARCHAR(100) NOT NULL,
    name VARCHAR(120) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night NUMERIC(10,2) NOT NULL
);


-- ======================================
-- TAXI SERVICES
-- ======================================
CREATE TABLE taxi_services (
    taxi_id INTEGER PRIMARY KEY,
    taxi_type VARCHAR(50) NOT NULL,
    special_request VARCHAR(100),
    price NUMERIC(8,2) NOT NULL
);


-- ======================================
-- BOOKINGS
-- ======================================
CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,
    accommodation_id INTEGER NOT NULL,
    taxi_id INTEGER NOT NULL,
    booking_date DATE NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_booking_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_booking_flight
        FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),

    CONSTRAINT fk_booking_accommodation
        FOREIGN KEY (accommodation_id)
        REFERENCES accommodations(accommodation_id),

    CONSTRAINT fk_booking_taxi
        FOREIGN KEY (taxi_id)
        REFERENCES taxi_services(taxi_id)
);


-- ======================================
-- PAYMENTS
-- ======================================
CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    amount NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
        ON DELETE CASCADE
);


-- ======================================
-- FEEDBACK
-- ======================================
CREATE TABLE feedback (
    feedback_id INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL UNIQUE,
    rating INTEGER NOT NULL,
    comments TEXT,

    CONSTRAINT chk_rating_valid
        CHECK (rating >= 1 AND rating <= 5),

    CONSTRAINT fk_feedback_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
        ON DELETE CASCADE
);
