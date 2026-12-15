{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (property_id)"
        ]
    )
}}





    select

        record ->> 'property_id' as property_id,
        record ->> 'apn' as apn,
        record ->> 'assemblage_id' as assemblage_id,

        -- address
        record ->> 'address_line1' as street_address,
        record ->> 'city' as city,
        record ->> 'state' as state,
        record ->> 'zip5' as zip_code,
        record ->> 'fips_county' as county_name,
        record ->> 'municipality' as municipality,

        -- location
        (record -> 'location' ->> 'lon')::double precision as longitude,
        (record -> 'location' ->> 'lat')::double precision as latitude,

        -- property info
        record ->> 'asset_type' as asset_type,
        record ->> 'asset_category' as asset_category,
        record ->> 'std_land_use_code_description' as land_use_description,
        (record ->> 'year_built')::int as year_built,
        (record ->> 'year_renovated')::int as year_renovated,
        (record ->> 'lot_size_sqft')::numeric as lot_size_sqft,
        (record ->> 'lot_size_acres')::numeric as lot_size_acres,
        (record ->> 'sum_buildings_nbr')::int  as buildings_count,
        (record ->> 'active')::boolean as is_active,


        record -> 'tenants' as tenants,
        record-> 'sales' as sales,
        record -> 'contacts' as contacts


    from {{ source('public', 'reonomy') }}