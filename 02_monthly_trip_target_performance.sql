-- Business Request 2: Monthly city-level trip target performance
-- Assumes fact and date tables are in trips_db and targets are in targets_db.

WITH actual_monthly_trips AS (
    SELECT
        f.city_id,
        d.start_of_month,
        d.month_name,
        COUNT(f.trip_id) AS actual_trips
    FROM trips_db.fact_trips AS f
    INNER JOIN trips_db.dim_date AS d
        ON f.date = d.date
    GROUP BY
        f.city_id,
        d.start_of_month,
        d.month_name
)

SELECT
    c.city_name,
    a.month_name,
    a.actual_trips,
    t.total_target_trips AS target_trips,

    CASE
        WHEN a.actual_trips >= t.total_target_trips
            THEN 'Above or At Target'
        ELSE 'Below Target'
    END AS performance_status,

    ROUND(
        (a.actual_trips - t.total_target_trips) * 100.0 /
        NULLIF(t.total_target_trips, 0),
        2
    ) AS percentage_difference

FROM actual_monthly_trips AS a
INNER JOIN targets_db.monthly_target_trips AS t
    ON a.city_id = t.city_id
    AND a.start_of_month = t.month
INNER JOIN trips_db.dim_city AS c
    ON a.city_id = c.city_id

ORDER BY
    a.start_of_month,
    c.city_name;
