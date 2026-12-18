
  
    

  create  table "Zeustra"."public"."company_r__dbt_tmp"
  
  
    as
  
  (
    






select distinct
       md5(lower(t.tenant->>'business_name'))::uuid as id,
	   lower(t.tenant->>'business_name') as name
from reonomy r,
	jsonb_array_elements(r.record->'tenants') t(tenant)
WHERE t.tenant->>'business_name' is not null

UNION
select distinct
       md5(lower(co.contact->'company'->>'name'))::uuid as id,
	   lower(co.contact->'company'->>'name') as name
from reonomy r,
	jsonb_array_elements(r.record->'contacts') co(contact)
WHERE co.contact->'company'->>'name' is not null















--  there are 17561 distinct companies
--  select
--      count(distinct c.contact->'company'->>'name')as names

-- FROM reonomy r,
--     jsonb_array_elements(r.record->'contacts') c(contact)

-- 77 of them are written in uppercase 
-- select
--      lower(c.contact->'company'->>'name'),count(distinct c.contact->'company'->>'name')as names
-- FROM reonomy r,
--     jsonb_array_elements(r.record->'contacts') c(contact)
-- 	group by 1
-- order by names desc

-- inspecting the names of companies
-- select
--      lower(c.contact->'company'->>'name'),c.contact->'company'->>'name'

-- FROM reonomy r,
--     jsonb_array_elements(r.record->'contacts') c(contact)
	

-- where lower(c.contact->'company'->>'name') = 'baa realty, inc.'
  );
  