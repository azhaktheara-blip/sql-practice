-- Run from the repository root. All input records are simulated.
CREATE SCHEMA IF NOT EXISTS hotel_analytics;
SET search_path TO hotel_analytics, public;

DROP TABLE IF EXISTS payments, bookings, guests, channels, rooms, room_types, properties CASCADE;

CREATE TABLE properties (
    property_id INTEGER PRIMARY KEY,
    property_name TEXT NOT NULL,
    city TEXT NOT NULL,
    total_rooms INTEGER NOT NULL CHECK (total_rooms > 0)
);
CREATE TABLE room_types (
    room_type_id INTEGER PRIMARY KEY,
    type_name TEXT NOT NULL UNIQUE,
    base_rate NUMERIC(10,2) NOT NULL CHECK (base_rate >= 0)
);
CREATE TABLE rooms (
    room_id INTEGER PRIMARY KEY,
    property_id INTEGER NOT NULL REFERENCES properties,
    room_type_id INTEGER NOT NULL REFERENCES room_types,
    room_number TEXT NOT NULL,
    UNIQUE (property_id, room_number)
);
CREATE TABLE channels (
    channel_id INTEGER PRIMARY KEY,
    channel_name TEXT NOT NULL UNIQUE
);
CREATE TABLE guests (
    guest_id INTEGER PRIMARY KEY,
    guest_name TEXT NOT NULL,
    segment TEXT NOT NULL,
    country CHAR(2) NOT NULL
);
CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    guest_id INTEGER NOT NULL REFERENCES guests,
    channel_id INTEGER NOT NULL REFERENCES channels,
    property_id INTEGER NOT NULL REFERENCES properties,
    room_id INTEGER NOT NULL REFERENCES rooms,
    booking_date DATE NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('checked_out', 'cancelled', 'no_show')),
    CHECK (check_out > check_in)
);
CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL UNIQUE REFERENCES bookings,
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_date DATE NOT NULL,
    payment_status TEXT NOT NULL CHECK (payment_status IN ('settled', 'refunded', 'pending'))
);

\copy properties FROM 'sql-mastery/datasets/hotel/properties.csv' WITH (FORMAT csv, HEADER true)
\copy room_types FROM 'sql-mastery/datasets/hotel/room_types.csv' WITH (FORMAT csv, HEADER true)
\copy rooms FROM 'sql-mastery/datasets/hotel/rooms.csv' WITH (FORMAT csv, HEADER true)
\copy channels FROM 'sql-mastery/datasets/hotel/channels.csv' WITH (FORMAT csv, HEADER true)
\copy guests FROM 'sql-mastery/datasets/hotel/guests.csv' WITH (FORMAT csv, HEADER true)
\copy bookings FROM 'sql-mastery/datasets/hotel/bookings.csv' WITH (FORMAT csv, HEADER true)
\copy payments FROM 'sql-mastery/datasets/hotel/payments.csv' WITH (FORMAT csv, HEADER true)
