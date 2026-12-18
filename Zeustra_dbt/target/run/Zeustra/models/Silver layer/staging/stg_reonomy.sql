
  
    

  create  table "Zeustra"."public"."stg_reonomy__dbt_tmp"
  
  
    as
  
  (
    





    select

        (record->>'property_id')::uuid AS property_id,

        record ->> 'apn' as apn,
        record ->> 'assemblage_id' as assemblage_id,

        -- address
        md5(concat(record ->> 'address_line1', ', ',
        record ->> 'city', ', ',
        record ->> 'state', ' ',
        record ->> 'zip5'))::uuid as address_id,


        record ->> 'address_line1' as street_address,
        record ->> 'city' as city,
        record ->> 'state' as state_code,
        record ->> 'zip5' as zip_code,
        record ->> 'municipality' as municipality,

        -- location
        (record -> 'location'->>'lat')::double precision AS latitude,
        (record -> 'location'->>'lat')::double precision AS longitude,

        -- property info
        record->>'block_id' AS block_id,
        record->>'census_tract' AS census_tract,
        record ->> 'asset_type' as asset_type,
        record ->> 'asset_category' as asset_category,
        record ->> 'std_land_use_code_description' as land_use_description,
        (record ->> 'year_built')::int as year_built,
        (record ->> 'year_renovated')::int as year_renovated,
        (record ->> 'lot_size_sqft')::numeric as lot_size_sqft,
        (record ->> 'lot_size_acres')::numeric as lot_size_acres,
        (record->>'sum_buildings_nbr')::integer AS number_of_buildings,
        (record ->> 'active')::boolean as is_active,




        (record->>'lot_size_depth_feet')::numeric AS depth,
        (record->>'existing_floor_area_ratio')::numeric
        AS existing_floor_area_ratio,
        (record->>'lot_size_frontage_feet')::numeric AS frontage,



        (record->>'master_update_time')::date AS last_modified_date,


        record->>'legal_description' AS legal_description,
        record->>'mcd_name' AS mcd_name,
        record->>'msa_name' AS msa_name,

        record->>'neighborhood_name' AS neighborhood_name,
        (record->>'floors')::integer AS number_of_floors,
        (record->>'total_units')::integer AS number_of_units,


        concat_ws(', ',
            record->>'reported_owner_address_line1',
            record->>'reported_owner_city',
            record->>'reported_owner_state',
            record->>'reported_owner_zip_code'
        ) AS reported_owner_address,



        (record->>'residential_units')::integer AS residential_units,
        (record->>'sum_building_sqft')::numeric AS total_buildings_sqft,

        record -> 'tenants' as tenants,
        record-> 'sales' as sales,
        record -> 'contacts' as contacts



    from "Zeustra"."public"."reonomy"
  );
  