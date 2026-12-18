
  
    

  create  table "Zeustra"."public"."property__dbt_tmp"
  
  
    as
  
  (
    



WITH src AS(
SELECT  DISTINCT
        a.id AS property_id,
        a.id AS address_id,
        lower(a.full_address) as full_address,
        lower(d.address) as street_address,
        lower(d.city) as city,
        lower(d.state) as state,
        lower(d.zip_code) as zip_code,
        d.longitude::double precision AS longitude,
        d.latitude::double precision AS latitude
FROM "Zeustra"."public"."dbusa" d
JOIN "Zeustra"."public"."address" a
   ON a.id =   md5(concat(
    d.address, ', ', d.city, ', ', d.state, ' ', d.zip_code, ', ',
    d.longitude, ', ', d.latitude
    ))::uuid
),

unique_props as(
SELECT
    property_id,
    address_id,
    full_address,
    street_address,
    city,
    state,
    zip_code,
    longitude,
    latitude,
    standardize_address(
	'us_lex', 'us_gaz', 'us_rules',
	street_address,
	concat_ws(', ', city, concat_ws(' ', state, zip_code ))
    ) s
FROM src
)

SELECT
    property_id as id,
    address_id,
    full_address,
    (s).house_num,
    lower(concat_ws(' ',
        (s).predir, (s).pretype, (s).name,
        (s).suftype, (s).sufdir)) as street,

    city,
    state,
    zip_code,
    longitude,
    latitude
from unique_props
  );
  