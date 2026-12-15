
  
    

  create  table "Zeustra"."public"."false_negative__dbt_tmp"
  
  
    as
  
  (
    





select * from "Zeustra"."public"."match_v1"

where match_probability < 0.96
and gamma_latitude_longitude = 2



-- selecting pairs where they share exact street and zip_code but prop < 0.8
  );
  