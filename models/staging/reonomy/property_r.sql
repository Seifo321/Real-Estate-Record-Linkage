{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_property_address_id FOREIGN KEY (address_id) REFERENCES {{ ref('address_r') }} (id)"
        ]
    )
}}


SELECT
    (r.record->>'property_id')::uuid AS id,
    a.id AS address_id,
    r.record->>'address_line1' AS street_address,


    concat_ws(', ',
        r.record->>'address_line1',
        r.record->>'city',
        r.record->>'state',
        r.record->>'zip5'
    ) AS full_address,
    r.record->>'apn' AS assessor_parcel_number_raw,
    r.record->>'block_id' AS block_id,
    r.record->>'census_tract' AS census_tract,
    (r.record->>'lot_size_depth_feet')::numeric AS depth,
    (r.record->>'existing_floor_area_ratio')::numeric
        AS existing_floor_area_ratio,
    (r.record->>'lot_size_frontage_feet')::numeric AS frontage,


    (r.record->>'lot_size_acres')::numeric AS land_area_acres,
    (r.record->>'lot_size_sqft')::numeric AS land_area_sqft,
    round((r.record->>'lot_size_sqft')::numeric)
        AS land_area_sqft_rounded,

    (r.record->>'master_update_time')::date AS last_modified_date,
    (latest_sale.sale->>'sale_date')::date AS last_sale_date,
    (latest_sale.sale->>'sale_amount')::numeric AS last_sale_price,
    (latest_sale.sale->>'price_per_building_area')::numeric
        AS last_sale_price_per_sqft,
    round((latest_sale.sale->>'sale_amount')::numeric)
        AS last_sale_price_rounded,
    latest_sale.sale->>'transaction_type' AS last_transaction_type,

    (r.record -> 'location'->>'lat')::double precision AS latitude,
    (r.record -> 'location'->>'lat')::double precision AS longitude,
    r.record->>'legal_description' AS legal_description,
    r.record->>'mcd_name' AS mcd_name,
    r.record->>'msa_name' AS msa_name,

    r.record->>'neighborhood_name' AS neighborhood_name,
    (r.record->>'sum_buildings_nbr')::integer AS number_of_buildings,
    (r.record->>'floors')::integer AS number_of_floors,
    (r.record->>'total_units')::integer AS number_of_units,


    concat_ws(', ',
        r.record->>'reported_owner_address_line1',
        r.record->>'reported_owner_city',
        r.record->>'reported_owner_state',
        r.record->>'reported_owner_zip_code'
    ) AS owner_address,


    r.record->>'asset_type' AS property_type,
    md5(r.record->>'asset_type')AS property_type_id,

	r.record->>'asset_category' AS property_subtype,
    md5(r.record->>'asset_category') AS property_subtype_id,

    (r.record->>'residential_units')::integer AS residential_units,
    (r.record->>'sum_building_sqft')::numeric AS total_buildings_sqft,
    round((r.record->>'sum_building_sqft')::numeric)
        AS total_buildings_sqft_rounded,
    (r.record->>'year_built')::integer AS year_built,
    (r.record->>'year_renovated')::integer AS year_renovated,
    NULL::text AS name,
    NULL::text AS original_data_source_id,
    NULL::text AS property_feature,
    NULL::text AS property_feature_id

FROM {{ source('public', 'reonomy') }} AS r

LEFT JOIN LATERAL (
    SELECT sale.value AS sale
    FROM jsonb_array_elements(
        CASE
            WHEN jsonb_typeof(r.record->'sales') = 'array'
                THEN r.record->'sales'
            ELSE '[]'::jsonb
        END
    ) AS sale(value)
    ORDER BY (sale.value->>'sale_date')::date DESC NULLS LAST
    LIMIT 1
) AS latest_sale ON true
inner join {{ ref('address_r') }} a
    on a.id = md5(concat(
        r.record->>'address_line1', ', ',
        r.record->>'city', ', ',
        r.record->>'state', ' ',
        r.record->>'zip5', ', ',
		(r.record -> 'location'->>'lon')::double precision, ', ',
		(r.record -> 'location'->>'lat')::double precision
    ))::uuid











-- each address have more than one property_id
-- select
-- 		 concat(r.record->>'address_line1', ', ',
-- 		 r.record->>'city' , ', ',
-- 		 r.record->>'state' , ' ',
-- 		 r.record->>'zip5') as address,
-- 		 count(distinct r.record->>'property_id') num_prop
-- 		 -- ,r.record->'location'->>'lon' lon
-- from {{ source('public', 'reonomy') }} r
-- group by 1
-- order by num_prop desc
