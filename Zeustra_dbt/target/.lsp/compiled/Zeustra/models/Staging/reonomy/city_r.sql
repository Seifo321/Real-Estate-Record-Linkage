

select distinct
	   md5(concat(city, ', ', r.record->>'state'))::uuid as id,
       rd.record->>'city'                    as name,
       s.id                                as state_id
FROM "Zeustra"."public"."int_reonomy_address" AS rd
join "Zeustra"."public"."state_r" s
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