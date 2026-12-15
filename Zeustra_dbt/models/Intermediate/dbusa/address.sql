{{
    config(
        materialized='table',
        post_hook=[
            "ALTER TABLE {{ this }} ADD PRIMARY KEY (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_state_id FOREIGN KEY (state_id) REFERENCES {{ ref('state') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_city_id FOREIGN KEY (city_id) REFERENCES {{ ref('city') }} (id)",
            "ALTER TABLE {{ this }} ADD CONSTRAINT fk_address_zip_code_id FOREIGN KEY (zip_code_id) REFERENCES {{ ref('zip_code') }} (id)",
        ]
    )
}}






SELECT
	std.address_id AS id,
	std.street_address AS street_address,
	s.id AS state_id,
	c.id AS city_id,
	z.id AS zip_code_id,
	std.full_address,
	std.standardize_address,
	std.latitude,
	std.longitude
from {{ ref('stg_dbusa_address') }} std
join {{ ref('state') }} s
	on s.abbreviation = std.state_code
join {{ ref('city') }} c
	on c.name = coalesce(std.city, upper(trim(std.raw_city)))
	and c.state_id = s.id
JOIN {{ ref('zip_code') }} AS z
	ON z.city_id = c.id
	AND z.zip_code = coalesce(std.zip_code, std.raw_zip_code)