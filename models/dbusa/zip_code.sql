{{config(
    materialized='table',
    post_hook=["ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
"ALTER TABLE {{ this }} ADD CONSTRAINT fk_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state') }} (id)",
"ALTER TABLE {{ this }} ADD CONSTRAINT fk_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('city') }} (id)",
]
)}}


select distinct
       md5(concat(d.zip_code, ', ', d.city, ', ', d.state))::uuid as id,
       d.zip_code,
       c.id as city_id,
       s.id as state_id

from {{ source('public', 'dbusa') }} d
inner join {{ ref('state') }} s
on d.state = s.abbreviation

inner join {{ ref('city') }} c
on c.state_id = s.id
and c.name = d.city





--  checking if zip_code belongs to different cities

-- select   zip_code, count(distinct city) as city_nums
-- from dbusa
-- group by 1
-- order by city_nums desc

-- select  distinct zip_code,  city , county_description , state
-- from dbusa
-- where zip_code = '07751'

-- checking whether each pair of zip_code and city appear in different states
-- select   zip_code, city, count(distinct state) as  state_nums
-- from dbusa
-- group by 1, 2
-- order by state_nums desc

--------------------------------------------------------------------------------------



--  query shows how zip_code table should be look like
-- select 
-- 		distinct
-- 		d.city, d.state, s.id,c.name, c.id, zip_code
-- from dbusa d
-- join state s
--   on s.abbreviation = d.state
-- join city c
-- on c.state_id = s.id
-- and c.name = d.city
-- order by d.city
