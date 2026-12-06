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


