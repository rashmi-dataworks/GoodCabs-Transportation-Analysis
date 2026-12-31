-- Business Request 6: Analyse monthly and overall repeat passenger rate by city
-- The city-level rate is calculated from summed monthly passenger records.

SELECT
    c.city_name,
    MONTH(ps.month) AS month_number,
    MONTHNAME(ps.month) AS month_name,
    ps.total_passengers,
    ps.repeat_passengers,

    ROUND(
        ps.repeat_passengers * 100.0 /
        NULLIF(ps.total_passengers, 0),
        2
    ) AS monthly_repeat_passenger_rate,

    ROUND(
        SUM(ps.repeat_passengers) OVER (
            PARTITION BY ps.city_id
        ) * 100.0 /
        NULLIF(
            SUM(ps.total_passengers) OVER (
                PARTITION BY ps.city_id
            ),
            0
        ),
        2
    ) AS city_repeat_passenger_rate

FROM fact_passenger_summary AS ps
INNER JOIN dim_city AS c
    ON ps.city_id = c.city_id

ORDER BY
    c.city_name,
    month_number;
