
  create view "Zeustra"."public"."stg_dbusa__dbt_tmp"
    
    
  as (
    

select
    address                                     as street_address,
    city,
    state                                       as state_code,
    zip_code,
    longitude::double precision                 as longitude,
    latitude::double precision                  as latitude,

    company_name,
    lower(trim(company_name))                   as company_name_clean,
    company_name_2                              as alternative_name,

    sales,
    sales_volume::numeric                       as sales_volume,
    sales_volume_description,
    url                                         as website,
    case when year_established ~ '^[0-9]{4}$'
         then year_established::integer end     as year_founded,
    db_usa_last_update::timestamp               as last_modified_at
from "Zeustra"."public"."dbusa"
  );