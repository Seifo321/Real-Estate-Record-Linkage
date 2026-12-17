
  
    

  create  table "Zeustra"."public"."city__dbt_tmp"
  
  
    as
  
  (
    

with cities as (
    select
        coalesce(std.city, upper(trim(std.raw_city))) as name,
        s.id as state_id
    from "Zeustra"."public"."int_dbusa_address" std
    join "Zeustra"."public"."state" s
      on s.abbreviation = std.state_code
)

select distinct
    md5(concat(name, ', ', state_id))::uuid as id,
    name,
    state_id
from cities



-- NOTE---------------------------------------------------
-- CREATING CITY TABLE :

-- same city appears under multiple states:
-- so that: city on its own won't be unique
-- but pair(city, state) will refer to a specific city with unique id


-- select city , count(distinct state) state_num
-- from dbusa
-- group by 1
-- order by state_num desc
  );
  