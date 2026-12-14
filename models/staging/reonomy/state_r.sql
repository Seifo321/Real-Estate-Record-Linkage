{{
    config(
        materialized='table',
        post_hook="ALTER TABLE {{ this }} ADD PRIMARY KEY (id)"
    )
}}


with distinct_state as (
	select  distinct on (record->>'state')
			record->>'address_line1' address,
			record->>'city' city,
			record->>'state' state,
			record->>'zip5' zip_code
from {{ source('public', 'reonomy') }}
where record->>'state' is not null
and record->>'city' is not null
and record->>'address_line1' is not null
and record->>'zip5' is not null
order by record->>'state'
),
std_state as (
select state, standardize_address(
	'us_lex', 'us_gaz', 'us_rules',
	address,
	concat(city, ', ', state, ' ', zip_code)
) as s
from distinct_state
)
select md5(state)::uuid as id , state as abbreviation , (s).state as name
from std_state
