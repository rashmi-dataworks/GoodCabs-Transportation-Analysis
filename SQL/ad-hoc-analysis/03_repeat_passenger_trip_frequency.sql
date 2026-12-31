-- Business Request 3: City-wise repeat passenger trip-frequency distribution
-- Each frequency bucket is expressed as a percentage of the city's
-- repeat passenger count across the analysed period.

WITH city_repeat_total AS (
    SELECT
        city_id,
        SUM(repeat_passenger_count) AS total_repeat_passengers
    FROM dim_repeat_trip_distribution
    GROUP BY city_id
)

SELECT
    c.city_name,
    crt.total_repeat_passengers,

    ROUND(
        SUM(CASE WHEN r.trip_count = '2-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `2_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '3-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `3_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '4-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `4_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '5-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `5_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '6-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `6_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '7-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `7_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '8-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `8_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '9-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `9_Trips_pct`,

    ROUND(
        SUM(CASE WHEN r.trip_count = '10-Trips'
                 THEN r.repeat_passenger_count ELSE 0 END) * 100.0 /
        NULLIF(crt.total_repeat_passengers, 0), 2
    ) AS `10_Trips_pct`

FROM dim_repeat_trip_distribution AS r
INNER JOIN dim_city AS c
    ON r.city_id = c.city_id
INNER JOIN city_repeat_total AS crt
    ON r.city_id = crt.city_id

GROUP BY
    c.city_id,
    c.city_name,
    crt.total_repeat_passengers

ORDER BY c.city_name;
