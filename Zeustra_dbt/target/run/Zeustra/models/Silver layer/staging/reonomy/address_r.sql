
  
    

  create  table "Zeustra"."public"."address_r__dbt_tmp"
  
  
    as
  
  (
    






SELECT
	rd.address_id AS id,
	rd.street_address AS street_address,
	s.id AS state_id,
	c.id AS city_id,
	z.id AS zip_code_id,
	rd.full_address,
	rd.standardize_address
from "Zeustra"."public"."int_reonomy_address" rd
join "Zeustra"."public"."state" s
	on s.abbreviation = rd.state_code
join "Zeustra"."public"."city" c
	on c.name = coalesce(rd.city, upper(trim(rd.raw_city)))
	and c.state_id = s.id
JOIN "Zeustra"."public"."zip_code" AS z
	ON z.city_id = c.id
	AND z.zip_code = coalesce(rd.zip_code, rd.raw_zip_code)
  );
  