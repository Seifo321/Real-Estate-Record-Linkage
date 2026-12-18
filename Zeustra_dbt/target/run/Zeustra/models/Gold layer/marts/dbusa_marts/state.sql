
  
    

  create  table "Zeustra"."public"."state__dbt_tmp"
  
  
    as
  
  (
    









select distinct on(state_code)
 	   md5(state_code)::uuid as id,
	   state_code as abbreviation,
	   state as name
from "Zeustra"."public"."int_dbusa_address"
  );
  