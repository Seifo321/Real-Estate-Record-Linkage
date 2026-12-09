{{ config(
    materialized='table',
    post_hook="ALTER TABLE {{ this }} ADD PRIMARY KEY (id)"
) }}

select distinct
       md5(lower(co.contact->'company'->>'name'))::uuid as id,
	   lower(co.contact->'company'->>'name') as name
from {{source('public','reonomy')}} r,
	jsonb_array_elements(r.record->'contacts') co(contact)
WHERE co.contact->'company'->>'name' is not null