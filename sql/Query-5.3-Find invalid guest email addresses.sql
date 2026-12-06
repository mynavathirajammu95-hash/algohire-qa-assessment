-- Query 5.3: Find missing or invalid guest email addresses

SELECT
    id,
    firstname,
    lastname,
    email
FROM guests
WHERE email IS NULL
   OR email NOT LIKE '%_@_%._%'
ORDER BY id;