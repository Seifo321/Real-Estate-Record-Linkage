
  create view "Zeustra"."public"."stg_dbusa_tenants__dbt_tmp"
    
    
  as (
    

select
    dbusa_id
    company_name,
    lower(trim(company_name))                   as company_name_clean,
    company_name_2                              as alternative_name,
    address                                     as street_address,
    city,
    state                                       as state_code,
    zip_code,
    longitude::double precision                 as longitude,
    latitude::double precision                  as latitude,


    sales,
    sales_volume::numeric                       as sales_volume,
    sales_volume_description,
    url                                         as website,
    NULLIF(year_established, 'N/A')::integer AS year_founded,
    db_usa_last_update::timestamp               as last_modified_at
from "Zeustra"."public"."dbusa"
  );