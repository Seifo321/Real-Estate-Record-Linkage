
  create view "Zeustra"."public"."tenant__dbt_tmp"
    
    
  as (
    






select  distinct on (r.property_id, lower(t.tenant->>'business_name'))
        r.property_id,
        lower(t.tenant->>'business_name') as company_name,
        lower(t.tenant->>'tradestyle_name') AS alternative_name,
        (t.tenant->>'sales_volume'):: numeric as sales_volume,
        t.tenant->>'website' AS website,
        (t.tenant->>'year_started')::integer AS year_founded,
        r.last_modified_date
from "Zeustra"."public"."stg_reonomy" r
CROSS JOIN LATERAL	jsonb_array_elements(tenants) t(tenant)
order by r.property_id, lower(t.tenant->>'business_name') ,
        t.tenant->>'year_started' is null
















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