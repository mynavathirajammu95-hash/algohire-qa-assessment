-- Query 5.11: Failed payments for bookings marked as deposit paid

SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount,
    p.status AS payment_status,
    b.depositpaid
FROM payments p
JOIN bookings b ON p.booking_id = b.id
WHERE LOWER(p.status) = 'failed'
  AND b.depositpaid = TRUE
ORDER BY p.id;