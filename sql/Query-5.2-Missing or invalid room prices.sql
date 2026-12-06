-- Query 5.2: Find missing or invalid room prices

SELECT
    id,
    room_number,
    room_type,
    price_per_night
FROM rooms
WHERE price_per_night IS NULL
   OR price_per_night <= 0
ORDER BY id;