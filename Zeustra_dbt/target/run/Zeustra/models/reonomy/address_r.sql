
  
    

  create  table "Zeustra"."public"."address_r__dbt_tmp"
  
  
    as
  
  (
    

SELECT
    sd.address_id AS id,
    sd.address AS street_address,
    s.id AS state_id,
    c.id AS city_id,
    z.id AS zip_code_id,
    concat(sd.address, ', ', sd.city, ', ', sd.state, ' ', sd.zip_code) AS full_address,
    sd.standardize_address,
    sd.latitude,
    sd.longitude
FROM "Zeustra"."public"."std_r" AS sd
LEFT JOIN "Zeustra"."public"."state_r" AS s
  ON s.abbreviation = sd.state
LEFT JOIN "Zeustra"."public"."city_r" AS c
  ON c.state_id = s.id
 AND c.name = sd.city
LEFT JOIN "Zeustra"."public"."zip_code_r" AS z
  ON z.city_id = c.id
 AND z.zip_code = sd.zip_code
  );
  