{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)"
        ]
    )
}}

select distinct
	   md5(concat(r.record->>'city', ', ', r.record->>'state'))::uuid as id,
       r.record->>'city'                    as name,
       s.id                                as state_id
from {{ source('public', 'reonomy'  ) }} r
join {{ ref('state_r') }} s
  on s.abbreviation = r.record->>'state'
where r.record->>'city' is not null



-- NOTE---------------------------------------------------
-- CREATING CITY TABLE :

-- same city appears under multiple states:
-- so that city on its own won't be unique 
-- but pair(city, state) will refer to a specific city with unique id

-- select record->>'city' , count(distinct record->>'state') n
-- from reonomy 
-- where record->>'city' is not null
-- group by 1
-- order by n desc
