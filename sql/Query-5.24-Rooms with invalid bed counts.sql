-- Query 5.24: Rooms with invalid bed counts

SELECT
    id AS room_id,
    room_number,
    room_type,
    beds
FROM rooms
WHERE beds IS NULL
   OR beds <= 0
ORDER BY id;