
  
    

  create  table "Zeustra"."public"."city__dbt_tmp"
  
  
    as
  
  (
    

select distinct
		md5(concat(d.city, ', ', d.state))::uuid as id,
       d.city                              as name,
       s.id                                as state_id
from "Zeustra"."public"."dbusa" d
join "Zeustra"."public"."state" s
  on s.abbreviation = d.state
  );
  