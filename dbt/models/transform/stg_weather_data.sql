select
    city,
    cast(date as date) as date,
    cast(latitude as float) as latitude,
    cast(longitude as float) as longitude,
    cast(temp_max as float) as temp_max,
    cast(temp_min as float) as temp_min,
    cast((temp_max + temp_min) / 2.0 as float) as temp_avg,
    cast((temp_max - temp_min) as float) as temp_range,
    cast(precipitation as float) as precipitation,
    cast(weather_code as varchar) as weather_code
from {{ source('raw', 'weather_data_lab2') }}
where city is not null
  and date is not null