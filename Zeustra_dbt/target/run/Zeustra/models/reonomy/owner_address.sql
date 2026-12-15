
  
    

  create  table "Zeustra"."public"."owner_address__dbt_tmp"
  
  
    as
  
  (
    

SELECT
    sd.address_id AS id,
    sd.address AS street_address,
    concat(sd.address, ', ', sd.city, ', ', sd.state, ' ', sd.zip_code) AS full_address,
    s.id AS state_id,
    c.id AS city_id,
    z.id AS zip_code_id
FROM "Zeustra"."public"."owner_std" AS sd
LEFT JOIN "Zeustra"."public"."state_r" AS s
  ON s.abbreviation = sd.state
LEFT JOIN "Zeustra"."public"."owner_city" AS c
  ON c.state_id = s.id
 AND c.name = sd.city
LEFT JOIN "Zeustra"."public"."owner_zip_code" AS z
  ON z.city_id = c.id
 AND z.zip_code = sd.zip_code
  );
  