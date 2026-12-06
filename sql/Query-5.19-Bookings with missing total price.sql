-- Query 5.19: Bookings with missing total price

SELECT
    id AS booking_id,
    room_id,
    guest_id,
    totalprice
FROM bookings
WHERE totalprice IS NULL
ORDER BY id;