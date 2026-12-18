{{ config(
    materialized='table',
    post_hook="ALTER TABLE {{ this }} ADD PRIMARY KEY (id)"
) }}

select distinct
       md5(lower(co.contact->'company'->>'name'))::uuid as id,
	   lower(co.contact->'company'->>'name') as name
from {{ ref('stg_reonomy') }} r,
	jsonb_array_elements(contacts) co(contact)
WHERE co.contact->'company'->>'name' is not null

union

select distinct
       md5(lower(t.tenant->>'business_name'))::uuid as id,
	   lower(t.tenant->>'business_name') as name
from {{ ref('stg_reonomy') }} r,
	jsonb_array_elements(tenants) t(tenant)
WHERE t.tenant->>'business_name' is not null
