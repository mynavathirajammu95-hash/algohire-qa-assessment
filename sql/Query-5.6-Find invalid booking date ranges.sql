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