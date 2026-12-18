
    
    

select
    dbusa_id as unique_field,
    count(*) as n_records

from "Zeustra"."raw_dbusa"."dbusa"
where dbusa_id is not null
group by dbusa_id
having count(*) > 1


