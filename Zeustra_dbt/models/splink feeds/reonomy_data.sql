{{
    config(
        materialized='table',
        post_hook= "ALTER TABLE {{ this }} ADD PRIMARY KEY (property_id)"
    )
}}
with distinct_add as (
select distinct
    lower(r.record->>'address_line1') as street_address,
    lower(r.record->>'city') as city,
    lower(r.record->>'state') as state,
    lower(r.record->>'zip5') as zip_code
	
from reonomy r
),
std_r as(
select *,
concat_ws(', ',
    street_address,
    city,
    state,
    zip_code
    ) AS full_address,
 standardize_address(
            'us_lex', 'us_gaz', 'us_rules',
            street_address,
            concat(city, ', ', state, ', ', zip_code)
        ) AS s
from distinct_add
)

SELECT
    r.record->>'property_id' as property_id,
   	full_address,
    (std.s).house_num,
    lower(concat_ws(' ',
        (std.s).predir, (std.s).pretype, (std.s).name,
        (std.s).suftype, (std.s).sufdir)) as street,
    city,
    state,
    zip_code,
    (r.record->'location'->>'lon')::double precision as longitude,
    (r.record->'location'->>'lat')::double precision as latitude
FROM std_r std
inner join reonomy r
on md5(std.full_address)::uuid = md5(concat_ws(', ',
    lower(r.record->>'address_line1'),
    lower(r.record->>'city'),
    lower(r.record->>'state'),
    lower(r.record->>'zip5')))::uuid