
  
    

  create  table "Zeustra"."public"."address__dbt_tmp"
  
  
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
FROM "Zeustra"."public"."std" AS sd
JOIN "Zeustra"."public"."state" AS s
	ON s.abbreviation = sd.state
JOIN "Zeustra"."public"."city" AS c
	ON c.state_id = s.id
	AND c.name = sd.city
JOIN "Zeustra"."public"."zip_code" AS z
	ON z.city_id = c.id
	AND z.zip_code = sd.zip_code
  );
  