{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (address_id)"
        ]
    )
}}

with src as (
    select distinct on (street_address, city, state_code, zip_code)
        street_address,
        city as raw_city,
        state_code,
        zip_code as raw_zip_code,
        longitude,
        latitude
    from {{ ref('stg_dbusa') }}
    order by street_address, city, state_code, zip_code,
        longitude is null ,
        (street_address = '1141 Keller Pkwy Ste D'
        and zip_code::text = '76248'
        and longitude::float8 = -97.225278) desc
),


std_a as (
    select
        src.street_address,
        src.raw_city,
        src.state_code,
        src.raw_zip_code,
        src.longitude as longitude,
        src.latitude as latitude,
        s.*
    from src
    CROSS JOIN LATERAL
        standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            src.street_address,
            concat(src.raw_city, ', ', src.state_code, ', ', src.raw_zip_code)
        ) as s
)

select
    md5(concat(street_address, ', ', raw_city, ', ', state_code, ' ', raw_zip_code))::uuid as address_id,
    concat(street_address, ', ', raw_city, ', ', state_code, ' ', raw_zip_code) as full_address,
    street_address,
    city,
    raw_city,
    state_code,
    state,
    postcode as zip_code,
    raw_zip_code,
    longitude,
    latitude,
    concat_ws(', ',
        concat_ws(' ', building, house_num, predir, qual, pretype,
                       name, suftype, sufdir, ruralroute, box, unit, extra),
        city,
        concat_ws(' ', state, postcode)
    ) as standardize_address,
    building, house_num, predir, qual, pretype, name,
    suftype, sufdir, ruralroute, box, unit, extra
from std_a