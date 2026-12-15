
  
    

  create  table "Zeustra"."public"."std__dbt_tmp"
  
  
    as
  
  (
    

with src as (
    select distinct on ( address, city, state, zip_code)
    address,
    city,
    state,
    zip_code,
    longitude::double precision,
    latitude::double precision
    from "Zeustra"."public"."dbusa"
    order by address, city, state, zip_code , db_usa_last_update desc
),


std_a as (
    select
        address as street_address,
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

SELECT
    md5(concat(
        street_address, ', ',
        (s).city, ', ',
        (s).state, ' ',
        (s).postcode ))::uuid AS address_id,
    street_address,
    (s).city,
    state as state_code,
    (s).state,
    (s).postcode as zip_code,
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
    ) AS standardize_address,
    (s).building ,
    (s).house_num,
    (s).predir,
    (s).qual,
    (s).pretype,
    (s).name,
    (s).suftype,
    (s).sufdir,
    (s).ruralroute,
    (s).box,
    (s).unit,
    (s).extra
FROM std_a
  );
  