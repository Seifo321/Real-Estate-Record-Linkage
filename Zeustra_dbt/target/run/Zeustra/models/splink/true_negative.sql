
  
    

  create  table "Zeustra"."public"."true_negative__dbt_tmp"
  
  
    as
  
  (
    





select * from "Zeustra"."public"."match_v1"

where
match_probability < 0.96
and gamma_street =0
  );
  