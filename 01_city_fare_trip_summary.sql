-- Business Request 1: City-level trip and fare summary
-- Metrics: total trips, average fare per km, average fare per trip,
--          and each city's contribution to total trips.

SELECT
    c.city_name,
    COUNT(t.trip_id) AS total_trips,

    ROUND(
        SUM(t.fare_amount) /
        NULLIF(SUM(t.distance_travelled_km), 0),
        2
    ) AS avg_fare_per_km,

    ROUND(
        SUM(t.fare_amount) /
        NULLIF(COUNT(t.trip_id), 0),
        2
    ) AS avg_fare_per_trip,

    ROUND(
        COUNT(t.trip_id) * 100.0 /
        NULLIF(SUM(COUNT(t.trip_id)) OVER (), 0),
        2
    ) AS trip_contribution_pct

FROM dim_city AS c
INNER JOIN fact_trips AS t
    ON c.city_id = t.city_id

GROUP BY
    c.city_id,
    c.city_name

ORDER BY total_trips DESC;
