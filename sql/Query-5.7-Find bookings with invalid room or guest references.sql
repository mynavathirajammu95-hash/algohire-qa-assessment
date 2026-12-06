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