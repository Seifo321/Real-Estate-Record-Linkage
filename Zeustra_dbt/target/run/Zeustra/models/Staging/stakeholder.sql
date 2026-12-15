
  
    

  create  table "Zeustra"."public"."stakeholder__dbt_tmp"
  
  
    as
  
  (
    


with stakeholder_cte as(
    select distinct on(MD5(CONCAT(c.id, '-', property_id)))MD5(CONCAT(c.id, '-', property_id))::uuid as id 
		,property_id
		,c.id as company_id,
		'tenant' as relationship
from "Zeustra"."public"."dbusa" as d
inner join "Zeustra"."public"."company_tenants_dbusa" as c
  on lower(trim(d.company_name)) = lower(trim(c.name))order by MD5(CONCAT(c.id, '-', property_id)), company_id
)
select * from stakeholder_cte
  );
  