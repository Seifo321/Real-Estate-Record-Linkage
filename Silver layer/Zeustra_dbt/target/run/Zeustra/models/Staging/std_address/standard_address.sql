
  
    

  create  table "Zeustra"."public"."standard_address__dbt_tmp"
  
  
    as
  
  (
    

with src as (
    select distinct on (street_address, city, state_code, zip_code)
        street_address as address,
        city,
        state_code     as state,
        zip_code,
        longitude,
        latitude
    from "Zeustra"."public"."stg_dbusa"
    order by street_address, city, state_code, zip_code, last_modified_at desc
),


std_a as (
    select
        src.address as street_address,
        src.city as raw_city,
        src.state as state_code,
        src.zip_code as raw_zip_code,
        src.longitude as longitude,
        src.latitude as latitude,
        s.*
    from src
    CROSS JOIN LATERAL
        standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            src.address,
            concat(src.city, ', ', src.state, ', ', src.zip_code)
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
  );
  