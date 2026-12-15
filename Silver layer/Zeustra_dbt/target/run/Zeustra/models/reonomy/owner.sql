
  
    

  create  table "Zeustra"."public"."owner__dbt_tmp"
  
  
    as
  
  (
    

select distinct
       md5(lower(co.contact->'company'->>'name'))::uuid as id,
	   lower(co.contact->'company'->>'name') as name
from "Zeustra"."public"."reonomy" r,
	jsonb_array_elements(r.record->'contacts') co(contact)
WHERE co.contact->'company'->>'name' is not null
  );
  