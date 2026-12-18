
  
    

  create  table "Zeustra"."public"."county_r__dbt_tmp"
  
  
    as
  
  (
    

select 	distinct
		md5(concat(r.record->>'fips_county', ', ', r.record->>'state'))::uuid as id,
		r.record->>'fips_county' as name,
		s.id AS state_id

from "Zeustra"."public"."reonomy" r
INNER JOIN "Zeustra"."public"."state_r" s
ON r.record->>'state' = s.abbreviation
where r.record->>'fips_county' is not null
  );
  