--Query 5.14: Duplicate guest email addresses (case-insensitive)

SELECT
    LOWER(email) AS normalized_email,
    COUNT(*) AS duplicate_count,
    STRING_AGG(id::TEXT, ', ') AS guest_ids
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;