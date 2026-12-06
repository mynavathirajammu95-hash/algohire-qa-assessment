-- Query 5.21: Payments with missing booking references

SELECT
    id AS payment_id,
    booking_id,
    amount,
    status
FROM payments
WHERE booking_id IS NULL
ORDER BY id;