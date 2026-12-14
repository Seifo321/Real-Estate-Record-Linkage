{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_property_address_id FOREIGN KEY (address_id) REFERENCES {{ ref('address') }} (id)"
        ]
    )
}}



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
FROM {{ ref('stg_dbusa_address') }} std