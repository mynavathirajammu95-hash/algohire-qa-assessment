-- Query 5.4: Find guests with missing phone numbers

SELECT
    id,
    firstname,
    lastname,
    phone
FROM guests
WHERE phone IS NULL
   OR TRIM(phone) = ''
ORDER BY id;