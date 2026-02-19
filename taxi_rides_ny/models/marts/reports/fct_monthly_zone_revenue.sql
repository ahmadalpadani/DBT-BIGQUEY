with zone as (
    select * from {{ ref('dim_zone') }}
),

trip_unioned as (
    select * from {{ ref('int_trip_unioned') }}
),

revenue as (
    select
        DATE_TRUNC(DATE(t.pickup_datetime), MONTH) as revenue_month,
        z.location_id,
        z.zone,
        sum(t.total_amount) as total_revenue
    from trip_unioned t
    join zone z
        on z.location_id = t.pickup_location_id
    group by
        revenue_month,
        z.location_id,
        z.zone
)

select *
from revenue
order by revenue_month asc
