{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state_r') }} (id)"
        ]
    )
}}

with cities as (
    select
        coalesce(rd.city, upper(trim(rd.raw_city))) as name,
        s.id as state_id
    from {{ ref('int_reonomy_address') }} rd
    join {{ ref('state_r') }} s
      on s.abbreviation = rd.state_code
    where rd.raw_city is not null
)

select distinct
    md5(concat(name, ', ', state_id))::uuid as id,
    name,
    state_id
from cities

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
