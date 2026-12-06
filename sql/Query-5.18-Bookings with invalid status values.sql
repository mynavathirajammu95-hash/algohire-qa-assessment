-- Query 5.18: Bookings with invalid status values

SELECT
    id AS booking_id,
    status
FROM bookings
WHERE LOWER(status) NOT IN ('confirmed', 'cancelled')
   OR status IS NULL
ORDER BY id;