-- Query 5.25: Messages with missing guest references

SELECT
    id AS message_id,
    guest_id,
    subject
FROM messages
WHERE guest_id IS NULL
ORDER BY id;