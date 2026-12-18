
  
    

  create  table "Zeustra"."public"."company_r__dbt_tmp"
  
  
    as
  
  (
    

select distinct
       md5(lower(co.contact->'company'->>'name'))::uuid as id,
	   lower(co.contact->'company'->>'name') as name
from "Zeustra"."public"."stg_reonomy" r,
	jsonb_array_elements(contacts) co(contact)
WHERE co.contact->'company'->>'name' is not null

union

select distinct
       md5(lower(t.tenant->>'business_name'))::uuid as id,
	   lower(t.tenant->>'business_name') as name
from "Zeustra"."public"."stg_reonomy" r,
	jsonb_array_elements(tenants) t(tenant)
WHERE t.tenant->>'business_name' is not null
  );
  