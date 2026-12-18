
  
    

  create  table "Zeustra"."public"."std__dbt_tmp"
  
  
    as
  
  (
    

with src as (
    select distinct address, city, state, zip_code, longitude::double precision,
    latitude::double precision
    from "Zeustra"."public"."dbusa" d
),

std as (
    select
        address,
        city,
        state,
        zip_code,
        longitude,
        latitude,
        standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            address,
            concat(city, ', ', state, ', ', zip_code)
        ) as s
    from src
)

select
  md5(concat(
    address, ', ', city, ', ', state, ' ', zip_code, ', ',
    longitude, ', ', latitude::double precision
    ))::uuid AS address_id,
    address,
    city,
    state,
    zip_code,
    longitude,
    latitude,
    concat_ws(', ',
        concat_ws(' ',
            (s).building, (s).house_num, (s).predir, (s).qual, (s).pretype,
            (s).name, (s).suftype, (s).sufdir, (s).ruralroute,
            (s).box, (s).unit, (s).extra
        ),
        (s).city,
        concat_ws(' ', (s).state, (s).postcode)
    ) as standardize_address
from std
  );
  