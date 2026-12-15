
    
    

select
    property_id as unique_field,
    count(*) as n_records

from "Zeustra"."raw_dbusa"."dbusa"
where property_id is not null
group by property_id
having count(*) > 1


