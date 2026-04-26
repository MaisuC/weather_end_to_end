{% snapshot snapshot_weather_daily_metrics %}

{{
    config(
      target_schema='snapshot',
      unique_key="city || '-' || cast(date as varchar)",
      strategy='timestamp',
      updated_at='date',
      invalidate_hard_deletes=True
    )
}}

select *
from {{ ref('weather_daily_metrics') }}

{% endsnapshot %}