
  
    

  create  table "Zeustra"."public"."zip_code__dbt_tmp"
  
  
    as
  
  (
    


with zip_codes as (
    select
        coalesce(std.zip_code, upper(trim(std.raw_zip_code))) as zip_code,
        c.id as city_id,
        s.id as state_id
    from "Zeustra"."public"."int_dbusa_address" std
    join "Zeustra"."public"."state" s
      on s.abbreviation = std.state_code
    join "Zeustra"."public"."city" c
      on c.name = coalesce(std.city, upper(trim(std.raw_city)))
      and c.state_id = s.id
)

select distinct
    md5(concat(zip_code, ', ', city_id, ', ', state_id))::uuid as id,
    zip_code,
    city_id,
    state_id
from zip_codes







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
  );
  