-- Query 5.15: Payments with invalid amounts

SELECT
    id AS payment_id,
    booking_id,
    amount,
    status
FROM payments
WHERE amount IS NULL
   OR amount <= 0
ORDER BY id;