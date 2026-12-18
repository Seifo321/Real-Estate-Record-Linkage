
  
    

  create  table "Zeustra"."public"."state_r__dbt_tmp"
  
  
    as
  
  (
    





select distinct on(state_code)
 	   md5(state_code)::uuid as id,
	   state_code as abbreviation,
	   state as name
from "Zeustra"."public"."int_reonomy_address"
where state_code is not null
order by state_code, state NULLS LAST
  );
  