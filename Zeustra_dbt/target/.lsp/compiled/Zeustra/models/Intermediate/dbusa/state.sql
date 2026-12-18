









select distinct on(state_code)
 	   md5(state)::uuid as id,
	   state_code as abbreviation,
	   state as name
from "Zeustra"."public"."stg_dbusa_address"
