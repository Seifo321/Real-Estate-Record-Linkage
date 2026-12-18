
  
    

  create  table "Zeustra"."public"."property__dbt_tmp"
  
  
    as
  
  (
    



SELECT
        address_id AS id,
        address_id,
        full_address,
        UPPER(street_address) as street_address,
        UPPER(coalesce(std.city, trim(std.raw_city))) as city,
        UPPER(state_code) as state,
        UPPER(coalesce(std.zip_code, trim(std.raw_zip_code))) as zip_code,
        longitude::double precision AS longitude,
        latitude::double precision AS latitude
FROM "Zeustra"."public"."int_dbusa_address" std
  );
  