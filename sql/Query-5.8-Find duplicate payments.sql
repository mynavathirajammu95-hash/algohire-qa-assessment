-- Query 5.8: Find duplicate payments

SELECT
    booking_id,
    amount,
    kind,
    status,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS payment_ids
FROM payments
GROUP BY booking_id, amount, kind, status
HAVING COUNT(*) > 1
ORDER BY booking_id;