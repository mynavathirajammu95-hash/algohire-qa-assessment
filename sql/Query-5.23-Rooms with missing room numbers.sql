-- Query 5.23: Rooms with missing room numbers

SELECT
    id AS room_id,
    room_number,
    room_type
FROM rooms
WHERE room_number IS NULL
   OR TRIM(room_number) = ''
ORDER BY id;