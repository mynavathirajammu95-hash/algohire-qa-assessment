-- Query 5.9: Find payments without a valid booking

SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount,
    p.status
FROM payments p
LEFT JOIN bookings b ON p.booking_id = b.id
WHERE b.id IS NULL
ORDER BY p.id;