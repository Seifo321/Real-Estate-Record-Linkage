
  
    

  create  table "Zeustra"."public"."zip_code_r__dbt_tmp"
  
  
    as
  
  (
    

with zip_codes as (
    select
        coalesce(rd.zip_code, upper(trim(rd.raw_zip_code))) as zip_code,
        c.id as city_id,
        s.id as state_id
    from "Zeustra"."public"."int_reonomy_address" rd
    join "Zeustra"."public"."state_r" s
      on s.abbreviation = rd.state_code
    join "Zeustra"."public"."city_r" c
      on c.name = coalesce(rd.city, upper(trim(rd.raw_city)))
      and c.state_id = s.id
    WHERE raw_zip_code IS NOT NULL
)
select distinct
    md5(concat(zip_code, ', ', city_id, ', ', state_id))::uuid as id,
    zip_code,
    city_id,
    state_id
from zip_codes



--  checking if zip_code belongs to different cities
--   select
-- 	   r.record->>'zip5' ,
-- 	   count(distinct r.record->>'city') city_nums
-- from reonomy r
-- group by 1
-- order by city_nums desc


-- checking whether each pair of zip_code and city appear in different states

--  select 
-- 	   r.record->>'zip5' ,
-- 	   r.record->>'city' city,
-- 	   count(distinct r.record->>'state') n
-- from reonomy r
-- group by 1,2
-- order by n desc
  );
  