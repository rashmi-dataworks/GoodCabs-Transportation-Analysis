-- Business Request 4: Rank cities by total new passengers
-- ROW_NUMBER returns exactly one rank per city; city name breaks ties
-- consistently. The middle category is retained in the SQL output.

WITH city_new_passengers AS (
    SELECT
        c.city_id,
        c.city_name,
        SUM(ps.new_passengers) AS total_new_passengers,

        ROW_NUMBER() OVER (
            ORDER BY
                SUM(ps.new_passengers) DESC,
                c.city_name ASC
        ) AS city_rank

    FROM fact_passenger_summary AS ps
    INNER JOIN dim_city AS c
        ON ps.city_id = c.city_id
    GROUP BY
        c.city_id,
        c.city_name
)

SELECT
    city_name,
    total_new_passengers,
    city_rank,

    CASE
        WHEN city_rank <= 3 THEN 'Top 3'
        WHEN city_rank <= 7 THEN 'Middle'
        ELSE 'Bottom 3'
    END AS city_category

FROM city_new_passengers
ORDER BY city_rank;
