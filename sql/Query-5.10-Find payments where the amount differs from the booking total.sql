-- Query 5.10: Find payment amounts that differ from booking totals

SELECT
    p.id AS payment_id,
    p.booking_id,
    p.amount AS payment_amount,
    b.totalprice AS booking_total,
    p.status AS payment_status
FROM payments p
JOIN bookings b ON p.booking_id = b.id
WHERE p.amount <> b.totalprice
ORDER BY p.id;