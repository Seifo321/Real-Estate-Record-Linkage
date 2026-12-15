
  
    

  create  table "Zeustra"."public"."state__dbt_tmp"
  
  
    as
  
  (
    


with counts as (
    select state as abbreviation,
           (standardize_address(
               'us_lex', 'us_gaz', 'us_rules',
               address,
               concat(city, ', ', state, ' ', zip_code)
           )).state as name,
           count(*) as n
    from "Zeustra"."public"."dbusa"
    group by 1, 2
)
select distinct on (abbreviation)
       md5(abbreviation)::uuid as id,
       name,
       abbreviation
from counts
where name is not null
order by abbreviation, n desc
  );
  