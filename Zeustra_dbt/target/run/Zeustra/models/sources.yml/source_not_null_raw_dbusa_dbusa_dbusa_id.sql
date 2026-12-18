
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select dbusa_id
from "Zeustra"."raw_dbusa"."dbusa"
where dbusa_id is null



  
  
      
    ) dbt_internal_test