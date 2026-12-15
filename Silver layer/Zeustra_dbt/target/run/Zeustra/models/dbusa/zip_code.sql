
  
    

  create  table "Zeustra"."public"."zip_code__dbt_tmp"
  
  
    as
  
  (
    


select distinct
       md5(concat(d.zip_code, ', ', d.city, ', ', d.state))::uuid as id,
       d.zip_code,
       c.id as city_id,
       s.id as state_id
from "Zeustra"."public"."dbusa" d
inner join "Zeustra"."public"."state" s on d.state = s.abbreviation
inner join "Zeustra"."public"."city" c  on c.state_id = s.id and c.name = d.city
  );
  