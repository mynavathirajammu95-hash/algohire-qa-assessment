--Query 5.13: Inconsistent booking status capitalization

SELECT
    id,
    status
FROM bookings
WHERE status <> LOWER(status)
ORDER BY id;