-- Query 1: Confirmed booking count and total value for each room
SELECT
    r.id,
    r.room_number,
    r.room_type,
    COUNT(b.id) FILTER (WHERE LOWER(b.status) = 'confirmed') AS confirmed_booking_count,
    COALESCE(
        SUM(b.totalprice) FILTER (WHERE LOWER(b.status) = 'confirmed'),
        0
    ) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b ON r.id = b.room_id
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- Query 2: Guests with more than one booking
SELECT
    g.id,
    g.firstname,
    g.lastname,
    COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON g.id = b.guest_id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;

-- Query 3: Rooms available from March 12 to March 14, 2026
SELECT
    r.id,
    r.room_number,
    r.room_type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;

-- Query 4: Calculate booked nights for each room during March 2026
SELECT
    r.id,
    r.room_number,
    r.room_type,
    COALESCE(
        SUM(
            CASE
                WHEN b.id IS NOT NULL THEN
                    GREATEST(
                        0,
                        LEAST(b.checkout, DATE '2026-04-01')
                        - GREATEST(b.checkin, DATE '2026-03-01')
                    )
                ELSE 0
            END
        ),
        0
    ) AS march_booked_nights
FROM rooms r
LEFT JOIN bookings b
    ON r.id = b.room_id
    AND LOWER(b.status) = 'confirmed'
    AND b.checkin < DATE '2026-04-01'
    AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;

-- Query 5.1: Find duplicate room numbers
SELECT
    room_number,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS room_ids
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1
ORDER BY room_number;

-- Query 5.2: Find missing or invalid room prices
SELECT
    id,
    room_number,
    room_type,
    price_per_night
FROM rooms
WHERE price_per_night IS NULL
   OR price_per_night <= 0
ORDER BY id;

-- Query 5.3: Find missing or invalid guest email addresses
SELECT
    id,
    firstname,
    lastname,
    email
FROM guests
WHERE email IS NULL
   OR email NOT LIKE '%_@_%._%'
ORDER BY id;

-- Query 5.4: Find guests with missing phone numbers
SELECT
    id,
    firstname,
    lastname,
    phone
FROM guests
WHERE phone IS NULL
   OR TRIM(phone) = ''
ORDER BY id;

-- Query 5.5: Find overlapping confirmed bookings
SELECT
    b1.room_id,
    b1.id AS booking_id_1,
    b2.id AS booking_id_2,
    b1.checkin AS booking_1_checkin,
    b1.checkout AS booking_1_checkout,
    b2.checkin AS booking_2_checkin,
    b2.checkout AS booking_2_checkout
FROM bookings b1
JOIN bookings b2
    ON b1.room_id = b2.room_id
    AND b1.id < b2.id
WHERE LOWER(b1.status) = 'confirmed'
  AND LOWER(b2.status) = 'confirmed'
  AND b1.checkin < b2.checkout
  AND b2.checkin < b1.checkout
ORDER BY b1.room_id;

-- Query 5.6: Find invalid booking date ranges
SELECT
    id,
    room_id,
    guest_id,
    checkin,
    checkout,
    status
FROM bookings
WHERE checkout <= checkin
ORDER BY id;

-- Query 5.7: Find bookings with missing room or guest records
SELECT
    b.id AS booking_id,
    b.room_id,
    b.guest_id,
    CASE
        WHEN r.id IS NULL THEN 'Invalid room ID'
        ELSE 'Valid room ID'
    END AS room_check,
    CASE
        WHEN g.id IS NULL THEN 'Invalid guest ID'
        ELSE 'Valid guest ID'
    END AS guest_check
FROM bookings b
LEFT JOIN rooms r ON b.room_id = r.id
LEFT JOIN guests g ON b.guest_id = g.id
WHERE r.id IS NULL
   OR g.id IS NULL
ORDER BY b.id;

-- Query 5.8: Find duplicate payments
SELECT
    booking_id,
    amount,
    kind,
    status,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS payment_ids
FROM payments
GROUP BY booking_id, amount, kind, status
HAVING COUNT(*) > 1
ORDER BY booking_id;

-- Query 5.9: Find payments without a valid booking
SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount,
    p.status
FROM payments p
LEFT JOIN bookings b ON p.booking_id = b.id
WHERE b.id IS NULL
ORDER BY p.id;

-- Query 5.10: Find payment amounts that differ from booking totals
SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount AS payment_amount,
    b.totalprice AS booking_total,
    p.status AS payment_status
FROM payments p
JOIN bookings b ON p.booking_id = b.id
WHERE p.amount <> b.totalprice
ORDER BY p.id;

-- Query 5.11: Failed payments for bookings marked as deposit paid
SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount,
    p.status AS payment_status,
    b.depositpaid
FROM payments p
JOIN bookings b ON p.booking_id = b.id
WHERE LOWER(p.status) = 'failed'
  AND b.depositpaid = TRUE
ORDER BY p.id;

-- Query 5.12: Messages with invalid guest references
SELECT
    m.id AS message_id,
    m.guest_id,
    m.subject
FROM messages m
LEFT JOIN guests g ON m.guest_id = g.id
WHERE g.id IS NULL
  AND m.guest_id IS NOT NULL
ORDER BY m.id;

--Query 5.13: Inconsistent booking status capitalization
SELECT
    id,
    status
FROM bookings
WHERE status <> LOWER(status)
ORDER BY id;

--Query 5.14: Duplicate guest email addresses (case-insensitive)
SELECT
    LOWER(email) AS normalized_email,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS guest_ids
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;

-- Query 5.15: Payments with invalid amounts
SELECT
    id AS payment_id,
    booking_id,
    amount,
    status
FROM payments
WHERE amount IS NULL
   OR amount <= 0
ORDER BY id;

-- Query 5.16: Bookings with invalid total prices
SELECT
    id AS booking_id,
    room_id,
    totalprice,
    status
FROM bookings
WHERE totalprice IS NULL
   OR totalprice <= 0
ORDER BY id;

-- Query 5.17: Payments with invalid status values
SELECT
    id AS payment_id,
    booking_id,
    status
FROM payments
WHERE LOWER(status) NOT IN ('captured', 'failed')
   OR status IS NULL
ORDER BY id;

-- Query 5.18: Bookings with invalid status values
SELECT
    id AS booking_id,
    status
FROM bookings
WHERE LOWER(status) NOT IN ('confirmed', 'cancelled')
   OR status IS NULL
ORDER BY id;

-- Query 5.19: Bookings with missing total price
SELECT
    id AS booking_id,
    room_id,
    guest_id,
    totalprice
FROM bookings
WHERE totalprice IS NULL
ORDER BY id;

-- Query 5.20: Bookings with missing check-in or checkout dates
SELECT
    id AS booking_id,
    room_id,
    checkin,
    checkout
FROM bookings
WHERE checkin IS NULL
   OR checkout IS NULL
ORDER BY id;

-- Query 5.21: Payments with missing booking references
SELECT
    id AS payment_id,
    booking_id,
    amount,
    status
FROM payments
WHERE booking_id IS NULL
ORDER BY id;

-- Query 5.22: Guests with missing first or last names
SELECT
    id AS guest_id,
    firstname,
    lastname
FROM guests
WHERE firstname IS NULL
   OR TRIM(firstname) = ''
   OR lastname IS NULL
   OR TRIM(lastname) = ''
ORDER BY id;

-- Query 5.23: Rooms with missing room numbers
SELECT
    id AS room_id,
    room_number,
    room_type
FROM rooms
WHERE room_number IS NULL
   OR TRIM(room_number) = ''
ORDER BY id;

-- Query 5.24: Rooms with invalid bed counts
SELECT
    id AS room_id,
    room_number,
    room_type,
    beds
FROM rooms
WHERE beds IS NULL
   OR beds <= 0
ORDER BY id;

-- Query 5.25: Messages with missing guest references
SELECT
    id AS message_id,
    guest_id,
    subject
FROM messages
WHERE guest_id IS NULL
ORDER BY id;

-- Query 5.26: Rooms with missing accessibility information
SELECT
    id AS room_id,
    room_number,
    room_type,
    accessible
FROM rooms
WHERE accessible IS NULL
ORDER BY id;

-- Query 5.27: Duplicate payment timestamps for the same booking
SELECT
    booking_id,
    paid_at,
    COUNT(*) AS payment_count,
    STRING_AGG(id::TEXT, ', ') AS payment_ids
FROM payments
GROUP BY booking_id, paid_at
HAVING COUNT(*) > 1
ORDER BY booking_id;

