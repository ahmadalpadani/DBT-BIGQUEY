with trip_unioned as (
    select * 
    from {{ ref("int_trip_unioned") }}
),

deduplicated as (

    select *
    from (
        select *,
            row_number() over (
                partition by
                    vendor_id,
                    pickup_location_id,
                    dropoff_location_id,
                    pickup_datetime,
                    dropoff_datetime
                order by pickup_datetime
            ) as rn
        from trip_unioned
    )
    where rn = 1

),

trips as (

    select
        {{ dbt_utils.generate_surrogate_key([
            'vendor_id',
            'pickup_location_id',
            'dropoff_location_id',
            'pickup_datetime',
            'dropoff_datetime'
        ]) }} as trip_id,

        trip_type,
        trip_distance,
        passenger_count,
        total_amount,
        payment_type

    from deduplicated
)

select *
from trips
