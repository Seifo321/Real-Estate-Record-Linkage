
  
    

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
left join "Zeustra"."public"."state_r" s
	on s.abbreviation = rd.state_code
left join "Zeustra"."public"."city_r" c
	on c.name = coalesce(rd.city, upper(trim(rd.raw_city)))
	and c.state_id = s.id
left JOIN "Zeustra"."public"."zip_code_r" AS z
	ON z.city_id = c.id
	AND z.zip_code = coalesce(rd.zip_code, rd.raw_zip_code)
  );
  