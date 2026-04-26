select
    city,
    date,
    latitude,
    longitude,
    temp_max,
    temp_min,
    temp_avg,
    temp_range,
    precipitation,
    weather_code,
    avg(temp_avg) over (
        partition by city
        order by date
        rows between 6 preceding and current row
    ) as temp_avg_7day_ma,
    avg(temp_max) over (
        partition by city
        order by date
        rows between 6 preceding and current row
    ) as temp_max_7day_ma,
    avg(temp_min) over (
        partition by city
        order by date
        rows between 6 preceding and current row
    ) as temp_min_7day_ma,
    lag(temp_avg) over (
        partition by city
        order by date
    ) as prev_temp_avg,
    temp_avg - lag(temp_avg) over (
        partition by city
        order by date
    ) as temp_avg_change,
    lag(precipitation) over (
        partition by city
        order by date
    ) as prev_precipitation,
    precipitation - lag(precipitation) over (
        partition by city
        order by date
    ) as precipitation_change
from {{ ref('stg_weather_data') }}