-- Query 5.27: Duplicate payment timestamps for the same booking

SELECT
    booking_id,
    paid_at,
    COUNT(*) AS payment_count,
    STRING_AGG(id::TEXT, ', ') AS payment_ids
FROM payments
GROUP BY booking_id, paid_at
HAVING COUNT(*) > 1
ORDER BY booking_id;