
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select address
from "Zeustra"."raw_dbusa"."dbusa"
where address is null



  
  
      
    ) dbt_internal_test