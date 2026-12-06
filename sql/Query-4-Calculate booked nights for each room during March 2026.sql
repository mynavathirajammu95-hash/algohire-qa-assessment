-- Query 4: Calculate booked nights for each room during March 2026

SELECT
    r.id,
    r.room_number,
    r.room_type,
    COALESCE(
        SUM(
            CASE
                WHEN b.id IS NOT NULL THEN
                    GREATEST(
                        0,
                        LEAST(b.checkout, DATE '2026-04-01')
                        - GREATEST(b.checkin, DATE '2026-03-01')
                    )
                ELSE 0
            END
        ),
        0
    ) AS march_booked_nights
FROM rooms r
LEFT JOIN bookings b
    ON r.id = b.room_id
    AND LOWER(b.status) = 'confirmed'
    AND b.checkin < DATE '2026-04-01'
    AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;