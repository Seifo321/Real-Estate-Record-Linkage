{{
    config(
        materialized='table',
        post_hook="ALTER TABLE {{ this }} ADD PRIMARY KEY (id)"
    )
}}








with distinct_state as (select distinct on (state)
	   address,
	   city,
	   state,
	   zip_code
from {{ source('public', 'dbusa') }}
order by state
),
std_state as (
select *, standardize_address(
	'us_lex', 'us_gaz', 'us_rules',
	address,
	concat(city, ', ', state, ' ', zip_code)
) as s
from distinct_state
)
select md5(state)::uuid as id , state as abbreviation , (s).state as name
from std_state

