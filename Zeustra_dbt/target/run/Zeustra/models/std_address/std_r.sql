
  
    

  create  table "Zeustra"."public"."std_r__dbt_tmp"
  
  
    as
  
  (
    

WITH src AS (
    SELECT DISTINCT
        record->>'address_line1' AS address,
        record->>'city' AS city,
        record->>'state' AS state,
        record->>'zip5' AS zip_code,
        (record -> 'location'->>'lon')::double precision AS longitude,
        (record -> 'location'->>'lat')::double precision AS latitude
    FROM "Zeustra"."public"."reonomy"
),

std AS (
    SELECT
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
        ) AS s
    FROM src
)

SELECT
    md5(concat(
        address, ', ', city, ', ', state, ' ', zip_code, ', ',
        longitude, ', ', latitude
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
    ) AS standardize_address
FROM std
  );
  