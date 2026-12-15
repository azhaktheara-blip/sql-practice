SET search_path TO cohort_lab, public;

-- Monthly activity cohort retention. Month 0 is the assignment/cohort month.
WITH cohort_sizes AS (
    SELECT date_trunc('month', assigned_at)::date AS cohort_month,
           COUNT(*) AS cohort_users
    FROM experiment_assignments
    GROUP BY 1
), active_users AS (
    SELECT DISTINCT date_trunc('month', a.assigned_at)::date AS cohort_month,
           date_trunc('month', e.event_at)::date AS activity_month,
           a.user_id
    FROM experiment_assignments AS a
    JOIN experiment_events AS e
      ON e.experiment_id = a.experiment_id AND e.user_id = a.user_id
), retained AS (
    SELECT cohort_month, activity_month, COUNT(*) AS active_users
    FROM active_users
    GROUP BY cohort_month, activity_month
)
SELECT r.cohort_month, r.activity_month,
       ((EXTRACT(YEAR FROM r.activity_month) - EXTRACT(YEAR FROM r.cohort_month)) * 12
        + EXTRACT(MONTH FROM r.activity_month) - EXTRACT(MONTH FROM r.cohort_month))::integer AS month_number,
       r.active_users, s.cohort_users,
       ROUND(r.active_users::numeric / s.cohort_users, 3) AS retention_rate
FROM retained AS r
JOIN cohort_sizes AS s USING (cohort_month)
ORDER BY r.cohort_month, r.activity_month;

-- Intention-to-treat conversion: assigned users stay in the denominator.
WITH user_conversions AS (
    SELECT a.experiment_id, a.variant, a.user_id,
           BOOL_OR(e.event_name = 'purchase') AS converted
    FROM experiment_assignments AS a
    LEFT JOIN experiment_events AS e
      ON e.experiment_id = a.experiment_id AND e.user_id = a.user_id
    GROUP BY a.experiment_id, a.variant, a.user_id
)
SELECT variant, COUNT(*) AS assigned_users,
       COUNT(*) FILTER (WHERE converted) AS converted_users,
       ROUND(COUNT(*) FILTER (WHERE converted)::numeric / COUNT(*), 3) AS conversion_rate
FROM user_conversions
GROUP BY variant
ORDER BY variant;
