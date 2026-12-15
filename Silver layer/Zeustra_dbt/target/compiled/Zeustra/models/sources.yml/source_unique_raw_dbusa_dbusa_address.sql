
    
    

select
    address as unique_field,
    count(*) as n_records

from "Zeustra"."raw_dbusa"."dbusa"
where address is not null
group by address
having count(*) > 1


