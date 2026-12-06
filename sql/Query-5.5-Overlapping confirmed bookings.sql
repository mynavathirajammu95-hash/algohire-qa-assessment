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