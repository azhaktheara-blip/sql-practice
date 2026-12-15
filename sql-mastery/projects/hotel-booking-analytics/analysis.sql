SET search_path TO hotel_analytics, public;

-- Booking channel performance. Cancellation denominator = all bookings.
SELECT c.channel_name,
       COUNT(*) AS bookings,
       COUNT(*) FILTER (WHERE b.status = 'cancelled') AS cancellations,
       ROUND(COUNT(*) FILTER (WHERE b.status = 'cancelled')::numeric / COUNT(*), 3) AS cancellation_rate
FROM bookings AS b
JOIN channels AS c USING (channel_id)
GROUP BY c.channel_name
ORDER BY bookings DESC, c.channel_name;

-- Property room metrics for January 2026. Check-out is exclusive.
-- Teaching assumption: settled booking revenue is allocated evenly across occupied nights.
WITH daily_rooms AS (
    SELECT b.property_id,
           g.day::date AS stay_date,
           b.booking_id,
           (p.amount / (b.check_out - b.check_in))::numeric AS nightly_revenue
    FROM bookings AS b
    JOIN properties AS prop USING (property_id)
    JOIN payments AS p USING (booking_id)
    CROSS JOIN LATERAL generate_series(
        b.check_in::timestamp,
        (b.check_out - 1)::timestamp,
        interval '1 day'
    ) AS g(day)
    WHERE b.status = 'checked_out'
      AND p.payment_status = 'settled'
      AND g.day >= DATE '2026-01-01'
      AND g.day < DATE '2026-02-01'
), occupied AS (
    SELECT property_id, COUNT(*) AS occupied_room_nights,
           SUM(nightly_revenue) AS room_revenue
    FROM daily_rooms
    GROUP BY property_id
), available AS (
    SELECT p.property_id, p.property_name,
           p.total_rooms * 31 AS available_room_nights
    FROM properties AS p
)
SELECT a.property_name,
       COALESCE(o.occupied_room_nights, 0) AS occupied_room_nights,
       a.available_room_nights,
       ROUND(COALESCE(o.occupied_room_nights, 0)::numeric / a.available_room_nights, 3) AS occupancy_rate,
       ROUND(COALESCE(o.room_revenue, 0) / NULLIF(o.occupied_room_nights, 0), 2) AS adr,
       ROUND(COALESCE(o.room_revenue, 0) / a.available_room_nights, 2) AS revpar
FROM available AS a
LEFT JOIN occupied AS o USING (property_id)
ORDER BY a.property_name;
