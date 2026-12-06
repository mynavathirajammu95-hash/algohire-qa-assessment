-- Query 5.22: Guests with missing first or last names

SELECT
    id AS guest_id,
    firstname,
    lastname
FROM guests
WHERE firstname IS NULL
   OR TRIM(firstname) = ''
   OR lastname IS NULL
   OR TRIM(lastname) = ''
ORDER BY id;