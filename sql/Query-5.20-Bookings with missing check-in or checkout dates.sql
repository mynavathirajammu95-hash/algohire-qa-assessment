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