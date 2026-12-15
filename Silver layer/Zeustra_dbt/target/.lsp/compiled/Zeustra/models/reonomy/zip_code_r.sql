

SELECT DISTINCT
    md5(concat(
        r.record->>'city', ', ',
        r.record->>'zip5'
    ))::uuid AS id,
    r.record->>'zip5' AS zip_code,
    c.id AS city_id,
    s.id AS state_id
FROM "Zeustra"."public"."reonomy" AS r
JOIN "Zeustra"."public"."state_r" AS s
  ON s.abbreviation = r.record->>'state'
JOIN "Zeustra"."public"."city_r" AS c
  ON c.state_id = s.id
 AND c.name = r.record->>'city'
WHERE r.record->>'zip5' IS NOT NULL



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