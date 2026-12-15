
  
    

  create  table "Zeustra"."public"."dbusa_data__dbt_tmp"
  
  
    as
  
  (
    


SELECT
    id::TEXT as property_id,
    full_address,
    house_num,
    street,
    city,
    state,
    zip_code,
    longitude,
    latitude
from property
  );
  