
  
    

  create  table "Zeustra"."public"."county__dbt_tmp"
  
  
    as
  
  (
    

select distinct
		md5(concat(d.county_description, ', ', d.state))::uuid as id,
       d.county_description                              as name,
       s.id                                as state_id
from "Zeustra"."public"."dbusa" d
join "Zeustra"."public"."state" s
  on s.abbreviation = d.state
where d.county_description is not null
  );
  