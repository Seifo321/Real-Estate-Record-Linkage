
  
    

  create  table "Zeustra"."public"."stg_reonomy_address__dbt_tmp"
  
  
    as
  
  (
    








WITH src AS (
    SELECT DISTINCT
        record->>'address_line1' AS street_address,
        record->>'city' AS raw_city,
        record->>'state' AS state_code,
        record->>'zip5' AS raw_zip_code
    FROM "Zeustra"."public"."reonomy"
    -- where record->>'address_line1' is not null
    -- and record->>'city' is not null
    -- and record->>'state' is not null
    -- and record->>'zip5' is not null
),

std_a AS (
    SELECT
        src.street_address,
        src.raw_city,
        src.state_code,
        src.raw_zip_code,
        s.*
    FROM src
    CROSS JOIN LATERAL
        standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            street_address,
            concat(src.raw_city, ', ', src.state_code, ', ', src.raw_zip_code)
        ) AS s
)

SELECT

    concat(street_address, ', ', raw_city, ', ', state_code, ' ', raw_zip_code) as full_address,
    street_address,
    raw_city,
    city,
    state_code,
    state,
    postcode as zip_code,
    raw_zip_code,
    concat_ws(', ',
        concat_ws(' ', building, house_num, predir, qual, pretype,
                       name, suftype, sufdir, ruralroute, box, unit, extra),
        city,
        concat_ws(' ', state, postcode)
    ) as standardize_address,
    building, house_num, predir, qual, pretype, name,
    suftype, sufdir, ruralroute, box, unit, extra

FROM std_a
-- where street
  );
  