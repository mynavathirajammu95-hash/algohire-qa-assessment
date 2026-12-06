-- Query 5.1: Find duplicate room numbers

SELECT
    room_number,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS room_ids
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1
ORDER BY room_number;