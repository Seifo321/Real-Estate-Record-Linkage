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
    property_id as id,
    a.id AS address_id,

    r.street_address,
    concat_ws(', ',
        r.street_address,
        r.city,
        concat_ws(' ',r.state_code, r.zip_code)
    ) AS full_address,
    latitude,
    longitude,

    apn as assessor_parcel_number_raw,
    block_id,
    census_tract,
    depth,
    existing_floor_area_ratio,
    frontage,
    lot_size_acres AS land_area_acres,
    lot_size_sqft AS land_area_sqft,
    number_of_buildings,
    neighborhood_name,
    number_of_floors,
    number_of_units,
    asset_type as property_type,
    md5(asset_type)AS property_type_id,

	asset_category AS property_subtype,
    md5(asset_category) AS property_subtype_id,

    residential_units,
    total_buildings_sqft,
    round(total_buildings_sqft)
        AS total_buildings_sqft_rounded,
    year_built,
    year_renovated,
    legal_description,
    mcd_name,
    msa_name,



    last_modified_date,

    (latest_sale.sale->>'sale_date')::date AS last_sale_date,
    (latest_sale.sale->>'sale_amount')::numeric AS last_sale_price,
    (latest_sale.sale->>'price_per_building_area')::numeric
        AS last_sale_price_per_sqft,
    round((latest_sale.sale->>'sale_amount')::numeric)
        AS last_sale_price_rounded,
    latest_sale.sale->>'transaction_type' AS last_transaction_type,



    reported_owner_address

FROM {{ ref('stg_reonomy') }} AS r

LEFT JOIN LATERAL (
    SELECT sale.value AS sale
    FROM jsonb_array_elements(
        CASE
            WHEN jsonb_typeof(sales) = 'array'
                THEN sales
            ELSE '[]'::jsonb
        END
    ) AS sale(value)
    ORDER BY (sale.value->>'sale_date')::date DESC NULLS LAST
    LIMIT 1
) AS latest_sale ON true
left join {{ ref('address_r') }} a
    on a.id = r.address_id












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
