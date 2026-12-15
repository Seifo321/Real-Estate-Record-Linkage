
  
    

  create  table "Zeustra"."public"."city_r__dbt_tmp"
  
  
    as
  
  (
    

select distinct
	   md5(concat(r.record->>'state', ', ', r.record->>'city'))::uuid as id,
       r.record->>'city'                    as name,
       s.id                                as state_id
from "Zeustra"."public"."reonomy" r
join "Zeustra"."public"."state_r" s
  on s.abbreviation = r.record->>'state'
where r.record->>'state' is not null
AND r.record->>'city' is not null
  );
  