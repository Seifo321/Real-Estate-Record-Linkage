
  
    

  create  table "Zeustra"."public"."address__dbt_tmp"
  
  
    as
  
  (
    






SELECT
	std.address_id AS id,
	std.street_address AS street_address,
	s.id AS state_id,
	c.id AS city_id,
	z.id AS zip_code_id,
	std.full_address,
	std.standardize_address,
	std.latitude,
	std.longitude
from "Zeustra"."public"."int_dbusa_address" std
join "Zeustra"."public"."state" s
	on s.abbreviation = std.state_code
join "Zeustra"."public"."city" c
	on c.name = coalesce(std.city, upper(trim(std.raw_city)))
	and c.state_id = s.id
JOIN "Zeustra"."public"."zip_code" AS z
	ON z.city_id = c.id
	AND z.zip_code = coalesce(std.zip_code, std.raw_zip_code)
  );
  