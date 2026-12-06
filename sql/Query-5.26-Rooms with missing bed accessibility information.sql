-- Query 5.26: Rooms with missing accessibility information

SELECT
    id AS room_id,
    room_number,
    room_type,
    accessible
FROM rooms
WHERE accessible IS NULL
ORDER BY id;