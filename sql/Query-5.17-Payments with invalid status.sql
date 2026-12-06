-- Query 5.17: Payments with invalid status values

SELECT
    id AS payment_id,
    booking_id,
    status
FROM payments
WHERE LOWER(status) NOT IN ('captured', 'failed')
   OR status IS NULL
ORDER BY id;