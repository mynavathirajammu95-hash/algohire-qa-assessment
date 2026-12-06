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