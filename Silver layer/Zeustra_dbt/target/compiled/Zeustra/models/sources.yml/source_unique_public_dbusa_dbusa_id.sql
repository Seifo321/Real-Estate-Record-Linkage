
    
    

select
    dbusa_id as unique_field,
    count(*) as n_records

from "Zeustra"."public"."dbusa"
where dbusa_id is not null
group by dbusa_id
having count(*) > 1


