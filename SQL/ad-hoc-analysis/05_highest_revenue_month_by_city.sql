-- Business Request 5: Identify the month with highest revenue for each city
-- RANK retains ties where a city has the same maximum monthly revenue.

WITH monthly_revenue AS (
    SELECT
        c.city_id,
        c.city_name,
        MONTH(t.date) AS month_number,
        MONTHNAME(t.date) AS month_name,
        SUM(t.fare_amount) AS monthly_revenue
    FROM fact_trips AS t
    INNER JOIN dim_city AS c
        ON t.city_id = c.city_id
    GROUP BY
        c.city_id,
        c.city_name,
        MONTH(t.date),
        MONTHNAME(t.date)
),

ranked_revenue AS (
    SELECT
        city_id,
        city_name,
        month_number,
        month_name,
        monthly_revenue,

        SUM(monthly_revenue) OVER (
            PARTITION BY city_id
        ) AS city_total_revenue,

        RANK() OVER (
            PARTITION BY city_id
            ORDER BY monthly_revenue DESC
        ) AS revenue_rank
    FROM monthly_revenue
)

SELECT
    city_name,
    month_number,
    month_name AS highest_revenue_month,
    ROUND(monthly_revenue, 2) AS highest_monthly_revenue,

    ROUND(
        monthly_revenue * 100.0 /
        NULLIF(city_total_revenue, 0),
        2
    ) AS percentage_contribution

FROM ranked_revenue
WHERE revenue_rank = 1
ORDER BY city_name, month_number;
