

-- models/city.sql
select distinct
       md5(city || '|' || state)::uuid as id,
       city                            as name,
       md5(state)::uuid                as state_id
from "Zeustra"."public"."dbusa"