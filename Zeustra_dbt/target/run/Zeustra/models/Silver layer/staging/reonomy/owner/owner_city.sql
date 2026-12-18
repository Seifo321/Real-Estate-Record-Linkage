
  
    

  create  table "Zeustra"."public"."owner_city__dbt_tmp"
  
  
    as
  
  (
    

select distinct
	   md5(concat(addr.address->>'city', ', ', addr.address->>'state_code'))::uuid as id,
       addr.address->>'city'                   as name,
       s.id                               as state_id
from "Zeustra"."public"."reonomy"  r
CROSS JOIN LATERAL jsonb_array_elements(r.record->'contacts') AS co(contact)
CROSS JOIN LATERAL jsonb_array_elements(co.contact->'company'->'addresses') AS addr(address)
join ("Zeustra"."public"."state_r") s
  on s.abbreviation = addr.address->>'state_code'
where addr.address->>'city' is not null
  );
  