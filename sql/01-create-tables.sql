-- Create rooms table
CREATE TABLE rooms (
    id INT PRIMARY KEY,
    room_number TEXT,
    room_type TEXT,
    beds INT,
    price_per_night INT,
    accessible BOOLEAN
);

-- Create guests table
CREATE TABLE guests (
    id INT PRIMARY KEY,
    firstname TEXT,
    lastname TEXT,
    email TEXT,
    phone TEXT,
    created_at DATE
);

-- Create bookings table
CREATE TABLE bookings (
    id INT PRIMARY KEY,
    room_id INT,
    guest_id INT,
    checkin DATE,
    checkout DATE,
    totalprice INT,
    depositpaid BOOLEAN,
    status TEXT,
    created_at TIMESTAMP
);

-- Create payments table
CREATE TABLE payments (
    id INT PRIMARY KEY,
    booking_id INT,
    amount INT,
    kind TEXT,
    status TEXT,
    paid_at TIMESTAMP
);

-- Create messages table
CREATE TABLE messages (
    id INT PRIMARY KEY,
    guest_id INT,
    subject TEXT,
    created_at TIMESTAMP,
    is_read BOOLEAN
);