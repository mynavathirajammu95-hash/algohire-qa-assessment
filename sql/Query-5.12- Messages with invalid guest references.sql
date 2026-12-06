--Query 5.12: Messages with invalid guest references

SELECT
    m.id AS message_id,
    m.guest_id,
    m.subject
FROM messages m
LEFT JOIN guests g ON m.guest_id = g.id
WHERE g.id IS NULL
ORDER BY m.id;