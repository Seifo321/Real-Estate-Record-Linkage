{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state') }} (id)"
        ]
    )
}}

select distinct
		md5(concat(d.city, ', ', d.state))::uuid as id,
       d.city as name,
       s.id  as state_id
from {{ source('public', 'dbusa') }} d
join {{ ref('state') }} s
  on s.abbreviation = d.state




-- NOTE---------------------------------------------------
-- CREATING CITY TABLE :

-- same city appears under multiple states:
-- so that: city on its own won't be unique
-- but pair(city, state) will refer to a specific city with unique id


-- select city , count(distinct state) state_num
-- from dbusa
-- group by 1
-- order by state_num desc

