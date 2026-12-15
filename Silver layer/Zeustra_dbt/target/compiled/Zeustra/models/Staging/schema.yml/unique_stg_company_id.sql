
    
    

select
    id as unique_field,
    count(*) as n_records

from "Zeustra"."public"."stg_company"
where id is not null
group by id
having count(*) > 1


